## Benchmark
Store bandwidth to L2: a 16-bit LFSR picks pseudo-random elements of a 1 MB array and stores to each, so the stores miss L1D and must be absorbed by L2 ("L2 resident linked list traversal -- B/W limited (stores)"); the store-only sibling of ML2, with no load and no dependence of the address on memory.

## Expected (written before measuring)
- Layout and code (gcc -O3 static build of the same source with the same flags on the M1, temp folder deleted): `arr` is 65,536 x 16-byte structs = 1 MB in .bss at 0x4b1ad0..0x5b1ad0; only `.p4` (offset 12) is written. The loop body is 8 instructions: `sbfx x1,x0,#0,#1`, `subs w2,w2,#1`, `and w1,w1,w4` (0xB400), `eor w0,w1,w0,lsr #1`, `ubfiz x1,x0,#4,#31`, `add x1,x3,x1`, `str w0,[x1,#12]`, `b.ne`. gcc turned the double-incremented `count` into a down-counter starting at 32768. Scalar, not unrolled, the store is present. argc/zero is unused; loop() always returns 0 (t is never changed).
- Loop iterations per ROI: **32,768** ("per iteration" = one execution of the do-while body = one store). `count` is incremented twice per pass (`count++` and `++count < ITERS`), so the loop runs ITERS/2 times, not 65,536. The LFSR (taps 16 14 13 11, maximal length, period 65,535) never repeats within 32,768 steps, so every store goes to a different struct; nothing in the loop reads memory, so the walk does not depend on the array's contents (no "linked list": the dependent line `lfsr = lfsr + arr[lfsr].p1` is commented out).
- Per iteration: 8 instructions, 1 branch, about 0 mispredicts (only the loop exit, 1-3 per ROI). About 262,150 instructions and 32,775 branches per ROI, plus about 63-64 extra instructions cold: arr is never touched before the ROI, so the first store to each of its untouched 16 KB pages (0x4b4000..0x5b0000 is 63 whole pages; the first page shares with .data and is real, the last shares with other .bss) takes a write page fault inside a cold ROI, one extra counted instruction each (as MCS saw). Warm takes those faults in the uncounted pass.
- Zero page (step 3d): does not apply. The ROI never reads arr; the stores give every page its own physical page. The kernel's fault handler zeroes each new page, which probably leaves the cold pages' lines in L2 (and some in L1D), so cold and warm should look similar apart from the fault cost.
- Lines: 32,768 random structs out of 65,536 touch nearly all of the ~8,193 128-byte lines (a line has 8 structs; P(untouched) about 1/256), each about 4 times, in an order with no spatial locality. 1 MB is 8x the L1D and fits easily in the 12 MB L2. The L1D holds at most 1,024 of these lines, so I expect roughly 85-90% of stores to miss L1D: about 28-29K store misses per ROI (about 0.88 per iteration), each needing an RFO fill from L2 and, once L1D is full of dirty lines, a dirty writeback: about 256 bytes of L1-L2 traffic per miss. 64 pages fit the ~160-entry L1 dTLB, so no TLB cost in steady state.
- L1D load misses for the whole ROI: about 0-10 cold and warm. The loop has no loads, and l1d_load_misses counts loads only, so the store misses will not appear in it; only cycles can show them.
- Cycles: the only latency chain is the LFSR through w0, `sbfx` -> `and` -> `eor` = 3 cycles (4 if the shifted-operand eor takes 2), so about 3 cycles per iteration (98K per ROI, IPC about 2.7) if the stores cost nothing. Store throughput (1 store per iteration, 2 per cycle) is not a limit. With ~0.88 store misses per iteration the store queue (~54-60 entries) fills and the loop is limited by how fast L1D can take lines from L2 and write victims back: if a few misses overlap, about 6-8 cycles per iteration; if they are nearly serialized (MCS suggests store misses overlap poorly), up to about 15. My central guess: **about 8 cycles per iteration**, about 260K per ROI, IPC about 1.0. Cold adds the 63-64 page faults (user-side pipeline refill and TLB walk, about 100 cycles each from MC: about 7K cycles).
- Limit: L1D store-miss bandwidth to L2 (fills plus dirty writebacks), not the 3-cycle LFSR chain, branches, loads or port throughput.

## Changes
none. ML2_BW_st built and ran on ARM64 unchanged, and gcc kept one scalar store per iteration.

## Compiled loop
loop (0x400c00-0x400c1c): `sbfx`, `subs` (down-counter from 32,768), `and` (0xB400), `eor w0,w1,w0,lsr #1` (the LFSR step), `ubfiz x1,x0,#4,#31` + `add` (address of arr[lfsr]), `str w0,[x1,#12]` (.p4), `b.ne`: 8 instructions, 1 branch, 1 store per iteration; scalar, not unrolled, all 32,768 stores present.
The counted `bl loop` comes right after the two `__ioctl` calls (reset, start) and right before `m1_roi_end`, so it is inside the ROI. loop() writes arr but writes the same values every pass and never reads it, so warm and cold do the same work (warm only finds the pages mapped and the lines in the caches). It does what desc.txt describes except that there is no "linked list": each address comes from the LFSR alone, so the stores are independent of memory and of each other.

## Counters that matter
- **cycles** is the main one: the test worked (the loop is store-bandwidth limited) when cycles per iteration are clearly above those of the same loop with an L1D-resident footprint. Measured: 4.50 warm with the 1 MB footprint, 4.50 with a 64 KB footprint (throwaway variant below), so the bandwidth limit never shows.
- **l1d_store_misses** shows that the stores do miss: 29,641 cold, 29,664 warm per ROI, 90.5% of the 32,768 stores (the same rate as the loads of the ML2 family on this array). **l1d_writebacks** (dirty 64-byte halves, results/COUNTERS.md): 28,330 cold, 29,520 warm, about one per store miss, since each line holds one stored struct per visit. So about 29.7K line fills and 29.5K dirty-half writebacks per ROI really reach L2, and the loop still runs at the speed of its 64 KB variant: the traffic is fully absorbed.
- **l1d_load_misses** is structurally blind here (3 per ROI, from the code around the call): the loop has no loads. instructions (8 per iteration, plus exactly one per page fault cold) and branches (1) only confirm the loop ran as compiled; mispredicts are 1 per ROI cold, 9 warm (all conditional).
- Exact counts match results/ML2_BW_st.loop.s: int_stores 32,771 = 32,768 `str` + 3 for the ROI code; int_loads 4 (ROI code only); taken_branches 32,772 = 32,767 taken `b.ne` + 5.
- data_table_walks: 398 cold, 0 warm, with the 63 write faults inside the cold ROI (inferred). l1i_demand_misses 4 / 0, mem_order_violations 0.
- Not measured yet, by name only: L2 accesses, store-queue-full stall cycles (whether the stores ever back up), and minor page faults (the 63 cold faults). data_table_walks is 0 warm, so the 64 pages add no TLB walks.

## Expected vs measured
Medians of 5 runs per counter group, CPU 7 at 2.988 GHz, no multiplexing, branch predictor scrubbed before each run. Per iteration = one execution of the do-while body (one store), 32,768 per ROI. Warm = one uncounted pass of the ROI first.

| Metric | Expected | Measured cold | Measured warm |
|---|---|---|---|
| Loop iterations per ROI | 32,768 | 32,768 | 32,768 |
| Instructions / iteration | 8 (+63-64 per ROI cold) | 8.0030 (262,243) | 8.0011 (262,180) |
| Branches / iteration | 1 | 1.0002 (32,775) | 1.0002 (32,775) |
| Mispredicts / iteration | ~0 (1-3 per ROI) | 0.00003 (1) | 0.00027 (9) |
| Cycles / iteration | ~8 (3 if the stores cost nothing; 6-15 with store misses) | 4.68 (153,306) | 4.50 (147,389) |
| L1D load misses per ROI | ~0-10 (no loads) | 3 | 3 |
| IPC | ~1.0 | 1.71 | 1.78 |
| L1D store misses per ROI | ~28-29K | 29,641 (90.5%) | 29,664 (90.5%) |
| L1D writebacks (64 B halves) per ROI | ~one per miss | 28,330 | 29,520 |
| Data page-table walks per ROI | - | 398 | 0 |
| int_stores / taken_branches per ROI | 32,768 / 32,767 + ROI code | 32,771 / 32,772 | 32,771 / 32,772 |

Re-measured 2026-12-08 with 9 counter groups and the scrub (results/COUNTERS.md); previous medians (no scrub): cold 153,142 cycles, 1 mispredict; warm 147,550 cycles, 1 mispredict. Cycles moved 0.1%; warm mispredicts 1 to 9 come from the scrub (about 100-150 cycles at most). The throwaway variants below were measured before, without the scrub, with 5 counters.

- Instructions and branches match the compiled loop exactly: 8 x 32,768 = 262,144, plus 36 for the call and counter start/stop (warm), every run identical. Cold has exactly 63 more instructions than warm: one per write page fault on the 63 whole 16 KB pages of arr that nothing touched before the ROI (0x4b4000..0x5b0000), as in MCS and ML2 (ML2 also measured 63). They cost about 5,900 user cycles, about 94 per fault (cold 4.68 vs warm 4.50 cycles per iteration), with 398 table walks; the fault handling itself is kernel time and not counted.
- Cycles are about half my central guess and the stores cost nothing measurable. Throwaway variants (temporary copies measured with measure_on_m1.sh, then deleted with their results, not committed):

  | Variant (only change) | Instructions / ROI | Cycles / ROI | Cycles / iteration |
  |---|---|---|---|
  | committed, cold / warm | 262,243 / 262,180 | 153.0-153.3K / 146.9-147.8K | 4.67 / 4.50 |
  | `memset(arr, 0, sizeof arr)` before ROI_BEGIN() (pages mapped, no faults in the ROI), cold | 262,180 | 147.2-147.6K | 4.50 |
  | index `lfsr & 0x0fff` (64 KB footprint, L1D-resident; gcc folds it into `ubfiz ...,#12`, same 8 instructions), cold / warm | 262,184 / 262,180 | 147.7-148.0K / 147.2-147.6K | 4.51 / 4.50 |
  | store replaced by an empty `asm` on lfsr (LFSR chain only, 5 instructions) | 163,871 | 131,104 (all runs) | 4.00 |

  So the LFSR chain alone is exactly 4 cycles per iteration (`sbfx` 1 + `and` 1 + `eor` with shifted operand 2; I assumed 3), adding the address computation and the store costs 0.5 cycles per iteration whatever the footprint (cause not determined; it is the same when every store hits L1D), and spreading the stores over 1 MB instead of 64 KB adds nothing (4.50 vs 4.50). The memset variant shows that all of the cold-warm difference is the 63 page faults.
- Why no bandwidth limit: one store per 4.5 cycles is too slow to stress L2. The stores miss L1D at 90.5% (29,664 store misses warm, the same rate ML2's real-pages run measured for loads over the same 1 MB LFSR walk), so that is one 128-byte fill every 4.97 cycles (25.8 B per cycle) plus one dirty 64 B half written back per fill (29,520), at most about 50 bytes per cycle of L1-L2 traffic, and with the ~18-cycle L2 latency only about 4 misses need to be in flight; the store queue absorbs that while the LFSR chain sets the pace. Unlike ML2, where each load's address waits for the previous load, nothing here waits for a store.
- Warm-up changes only the 63 page faults (63 instructions, about 5.9K cycles, 398 table walks); store misses are the same both ways (29,641 vs 29,664). Cold has 1,190 fewer writebacks than warm, about one L1D's worth of lines (1,024), so the cold ROI's first fills evict mostly clean lines (inferred). Mispredicts are 1 cold, 9 warm (scrub).
- What a store-bandwidth test needs on the M1 (it changes the benchmark, so it is done in [ML2_BW_st_m1](../ML2_BW_st_m1/)): stores issued faster than one per 4.5 cycles, for example several independent LFSRs per iteration, so that the store queue fills and L2 fill/writeback bandwidth sets the pace; l1d_store_misses and l1d_writebacks now confirm the misses.
- Compared with ML2 (the latency-bound sibling, same LFSR and the same 1 MB arr): ML2 reads arr, so on Linux it reads the zero page (PROBLEM there); this benchmark only writes it, so its pages are real and the zero-page problem does not arise. But where ML2 with real pages is L2-latency-bound (24.2 cycles per iteration), this loop stays ALU-bound at 4.5.

## Verdict
**PROBLEM.**
OK criterion: (1) the stores go to L2: >= 80% of the 32,768 stores miss L1D warm (l1d_store_misses >= 26.2K); (2) the speed is set by L2 bandwidth: the 1 MB build is >= 10% slower than the same code on a 64 KB L1D-resident window with the same instructions (assumed threshold: about 10x the warm run-to-run spread, which is under 1%); (3) no address depends on a loaded value and all accesses are present in loop() inside the ROI (results/ML2_BW_st.loop.s).
- (1) pass: 90.5% of the stores miss L1D cold (29,641) and warm (29,664), with 28,330 / 29,520 dirty 64 B halves written back.
- (2) FAIL: 4.50 cycles per store warm on 1 MB vs 4.50 on the 64 KB window (throwaway variant); the cold 4.68 is the 63 page faults (a memset variant runs 4.50 cold). The loop is bound by its 4-cycle LFSR chain plus 0.5 for the store.
- (3) pass: 8-instruction scalar loop, 32,771 integer stores (32,768 + 3), addresses from the LFSR only (loop() at 0x400c00, inside the ROI).

PROBLEM: condition (2) fails. Unchanged; the old clause that no counter could show the store misses is gone (l1d_store_misses and l1d_writebacks now show the traffic, which strengthens the finding: about 29.7K fills and 29.5K writebacks per ROI cost nothing). The port is clean (counts match the compiled code exactly, cold differs from warm only by 63 page faults).
Interpretation check: a reading of "B/W limited" as only "independent stores, not latency-bound" (the contrast with ML2_st) would pass (4.5 vs 28 cycles per step), and on a core whose L2 accepts fewer misses per cycle the same loop could be bandwidth-limited; but the description names bandwidth as the limiter, and on the M1 the 64 KB control shows memory sets nothing, so a simulator validated on it would learn the LFSR chain, not L2 store bandwidth. The design intent (independent stores over 1 MB) is intact; only the M1's L2 rate is too high for one LFSR. Use [ML2_BW_st_m1](../ML2_BW_st_m1/) for L2 store bandwidth.
Warm results (N=1): warm runs are within 0.3% of each other and nothing in these notes shows the numbers still moving after one pass (one pass takes all the page faults); results/REPEATABILITY.md may re-measure them at a larger N.
