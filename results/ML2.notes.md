## Benchmark
Memory latency: an L2-resident "linked list" walk, where a 16-bit LFSR picks the next element of a 1 MB array and the loaded value is added into the LFSR, so each load's address depends on the previous load ("L2 resident (depending on LFSR settings) linked list traversal").

## Expected (written before measuring)
- Layout and code (gcc -O3 static build of the same source with the same flags on the M1, temp folder deleted): `arr` is 65,536 x 16-byte structs = 1 MB in .bss at 0x4b1ad0..0x5b1ad0. Only `.p1` is read. The loop body is 8 instructions: `sbfx x1,x0,#0,#1`, `and w1,w1,w3` (0xB400), `eor w0,w1,w0,lsr #1`, `ubfiz x1,x0,#4,#31`, `ldr w1,[x2,x1]`, `add w0,w1,w0`, `cmp w0,w4` (0xACE1), `b.ne`. Scalar, not unrolled, the load is present. argc/zero is unused; loop() always returns 0.
- Zero page (step 3d applies): `arr` has no initializer and nothing ever writes it, so every load returns 0 and `lfsr = lfsr + 0` leaves the pure LFSR sequence. Taps 16 14 13 11 (0xB400) give a maximal-length 16-bit LFSR, so the walk visits every index 1..65535 once and stops when it returns to 0xACE1: **65,535 loop iterations per ROI** ("per iteration" = one execution of the do-while body = one load). The same path holds with real pages written with zeros. On Linux the never-written pages of arr are all mapped to the kernel's one shared 16 KB zero page; only the first page (shares 0x4b0000-0x4b4000 with the end of .data, about indices 1-595) and probably the last one (shares with later .bss that libc may write) are real pages. With a 16 KB-per-way, physically tagged L1D, the whole 1 MB walk therefore touches only about 128 zero-page lines plus up to ~130 lines of the two real pages: about 32 KB, which fits in L1D. So on the committed benchmark the walk is L1-resident, not L2-resident.
- Per iteration: 8 instructions, 1 branch, about 0 mispredicts (the exit after 65,535 iterations is about 1-3 per ROI). About 524,300 instructions and 65,540 branches per ROI, plus perhaps ~60 extra instructions cold, one per read page fault on the ~62 untouched pages (as MCS saw for write faults); warm takes those faults in the uncounted pass.
- Cycles: the loop is one dependent chain through w0: sbfx 1 + and 1 + eor 1 (maybe 2 with the shifted operand) + ubfiz 1 + ldr 3 (L1 hit, register offset; maybe 4) + add 1 = about 8-10 cycles per iteration, say 9, so about 590K cycles per ROI and IPC about 0.9. Branch and port throughput are irrelevant (8 instructions per 9 cycles).
- L1D load misses for the whole ROI (committed benchmark, zero page): about 130-300 cold (the zero page's 128 lines plus the real-page lines and a few for stack/code), about 0 warm.
- If arr had real pages (what the benchmark intends): 8,192 distinct 128-byte lines (8 structs per line), 1 MB, 8x the L1D, all within L2; the LFSR order has no useful spatial locality and defeats the prefetcher, so in steady state roughly 1/8 of loads hit L1D and about 57K of the 65,535 loads miss to L2 (~17 cycles), giving about 6 + 0.875 x 17 + 0.125 x 3 = about 21 cycles per iteration (~1.4M cycles per ROI, IPC ~0.4). 64 pages fit the ~160-entry L1 dTLB, so no TLB cost either way.
- Limit: the latency of the dependent load chain (memory-level parallelism of 1). On the committed benchmark that is L1D latency plus ~5 cycles of LFSR ALU work; the intended limit, L2 latency, needs real pages.

## Changes
none. ML2 built and ran on ARM64 unchanged, and gcc kept the scalar dependent load chain. The zero-page problem was deliberately not fixed in the committed code (step 3d); a temporary copy with real pages was measured instead and then deleted.

## Compiled loop
loop() at 0x400c00-0x400c1c: `sbfx`, `and` (0xB400), `eor w0,w1,w0,lsr #1` (the LFSR step), `ubfiz x1,x0,#4,#31` (index x 16), `ldr w1,[x2,x1]` (arr[lfsr].p1), `add w0,w1,w0`, `cmp w0,w4` (0xACE1), `b.ne` = 8 instructions and 1 branch per iteration, scalar, not unrolled; the next load's address depends on the previous load's value, so it is a true dependent chain.
The counted `bl loop` comes right after the two `__ioctl` calls (reset, start) and right before `bl m1_roi_end`, so it is inside the ROI. loop() only reads arr, so warm and cold measure the same input. The code does what desc.txt says, but arr is never written, so on Linux the 1 MB walk reads one shared physical zero page and is not L2-resident (see below).

## Counters that matter
- **l1d_load_misses** is the main one: the walk is L2-resident when most of the 65,535 loads miss L1D (tens of thousands; 59.3K = 90.5% with real pages). The committed benchmark measures 0 warm (444 cold), so the test does not happen.
- **cycles** per iteration then shows the L2 latency through the dependent chain: about 24 with real pages vs 8.2 for the same chain all in L1D. Do not read cycles alone: the committed benchmark's 18.8 cycles per iteration look half-way to L2, but come from an L1D-hit slowdown caused by 64 virtual pages aliasing one physical page (below), with 0 misses. instructions (8 per iteration) and branches (1) only confirm the loop ran as compiled; mispredicts are 1 per ROI cold, 6 warm (all conditional, cond_mispredicts).
- Exact counts match results/ML2.loop.s: int_loads 65,539 = 65,535 `ldr` + 4 for the ROI code; int_stores 3 (ROI code only: the loop has no store); taken_branches 65,539 = 65,534 taken `b.ne` + 5 for the ROI code.
- New counters, cold / warm: l1d_store_misses 0 / 0 and l1d_writebacks 149 / 0 (the walk writes nothing; the cold writebacks are other dirty lines evicted while the ROI runs); data_table_walks 126 / 0, which go with the 63 read page faults taken inside the cold ROI (about 2 per fault, inferred); l1i_demand_misses 4 / 0; mem_order_violations 0.
- Not measured yet, by name only: L2 cache load hits/misses (to confirm the misses are served by L2 and not the SLC/DRAM), minor page faults (to show the zero-page mapping directly), and a load-replay or L1D way-mispredict event if Firestorm has one (to confirm the aliasing slowdown). L1 dTLB misses (0xc1) were checked with a throwaway probe: about 60-87 cold (first touch of ~65 pages), 2-7 warm, so TLB plays no part.

## Expected vs measured
Medians of 5 runs per counter group, CPU 7 at 2.988 GHz, no multiplexing, branch predictor scrubbed before each run. Per iteration = one execution of the do-while body (one load), 65,535 per ROI. Warm = one uncounted pass of the ROI first. The "real pages" columns are a temporary copy of ML2 with `memset(arr, 0, sizeof arr)` before ROI_BEGIN() (same loaded values, same path, only the physical pages differ), measured with measure_on_m1.sh (5 counters, no scrub) and then deleted (not committed); [ML2_m1](../ML2_m1/) is that fix committed.

| Metric | Expected | Measured cold | Measured warm | Real pages cold (temp copy) | Real pages warm (temp copy) |
|---|---|---|---|---|---|
| Loop iterations per ROI | 65,535 | 65,535 | 65,535 | 65,535 | 65,535 |
| Instructions / iteration | 8 | 8.0015 (524,379) | 8.0005 (524,316) | 8.0006 (524,316) | 8.0006 (524,316) |
| Branches / iteration | 1 | 1.0001 (65,542) | 1.0001 (65,542) | 1.0001 (65,542) | 1.0001 (65,542) |
| Mispredicts / iteration | ~0 (1-3 per ROI) | 0.00002 (1) | 0.00009 (6) | 0.00002 (1) | 0.00003 (2) |
| Cycles / iteration | ~9 (zero page); ~21 with real pages | 19.02 (1,246,610) | 18.80 (1,231,852) | 24.23 (1,587,677) | 24.15 (1,582,527) |
| L1D load misses per ROI | ~130-300 cold, ~0 warm (zero page); ~57K with real pages | 444 | 0 | 59,405 | 59,330 |
| IPC | ~0.9 (zero page); ~0.4 with real pages | 0.42 | 0.43 | 0.33 | 0.33 |
| L1D store misses / writebacks per ROI | - | 0 / 149 | 0 / 0 | - | - |
| Data page-table walks per ROI | - | 126 | 0 | - | - |
| int_loads / taken_branches per ROI | 65,535 + ROI code | 65,539 / 65,539 | 65,539 / 65,539 | - | - |

Re-measured 2026-12-08 with 9 counter groups and the scrub (results/COUNTERS.md); previous medians: cold 1,246,122 cycles, 3 mispredicts; warm 1,231,228 cycles, 1 mispredict. Cycles and L1D misses moved by 0.1% or less; warm mispredicts 1 to 6 come from the scrub, which the previous run did not have (the _m1 versions showed the same rise when first scrubbed; about 100 cycles at most).

- Instructions and branches match the compiled loop exactly (8 x 65,535 = 524,280, plus 36 for the call and counter start/stop), and the LFSR ran its full period of 65,535. Cold has exactly 63 more instructions than warm: one per read page fault on the 63 never-touched pages of arr (it spans 65 16 KB pages; the first shares with .data, the last with later .bss), as MCS saw for write faults. The real-pages copy, pre-faulted by memset, has no extra.
- Zero page: 0 L1D misses warm, so the committed benchmark is L1D-resident, not L2-resident. Cold, 444 misses (446 before): the zero page's 128 lines plus the ~130 lines of the two real pages, and probably lines evicted by the 63 page faults taken inside the ROI (inferred; a pre-faulted aliasing probe below saw 253 cold).
- But cycles are 18.8 per iteration, not the ~9 I expected for an L1D-resident chain. Throwaway probes on the M1 (temp folder, deleted; same flags; counters 0x02/0x8c/0xbf/0xc1 on CPU 7 under the m1lab lock; warm medians):

  | Probe (only change) | Cycles / iteration | L1D load misses | L1 dTLB misses (0xc1) |
  |---|---|---|---|
  | committed ML2 (64 virtual pages -> 1 zero page) | 18.78 | 0 | 2-7 |
  | one real 16 KB page (memfd, zero-filled) mapped 64 times over the same 1 MB | 18.92 | 0 | 2-3 |
  | memset arr + index masked to 1,024 structs (16 KB, 9 instructions per iteration) | 8.19 | 0 | 0 |
  | same mask on the never-written arr | 8.19 | 0 | 0 |
  | memset arr (real pages, = the temp copy) | 24.13 | 59,335 | 2-3 |

  So the base chain (ALU + 3-cycle L1D hit) is about 8 cycles, close to my ~9. The extra ~10.6 cycles per load on the committed benchmark come from many virtual pages mapping one physical page, whether it is the zero page or a real page, and not from TLB misses or L1D misses (both about 0). Most likely the L1D's hit path is tuned by virtual address (for example a way predictor or a VA-based tag check) and has to replay when a line was filled through a different virtual page (inferred from these probes; no counter shows the mechanism). Real pages without aliasing do not pay it: 24.1 = 8.2 + 0.905 x ~17.6, i.e. each L2 hit adds about 17-18 cycles, as expected for the M1's L2.
- Real pages: 90.5% of loads miss L1D (my random-reuse estimate was 7/8 = 87.5%), cycles 24.2 per iteration, IPC 0.33: the walk is L2-resident and latency-bound, which is what desc.txt describes. My cycle estimate (~21) was low mainly because it assumed about 6 cycles for the rest of the chain; the L1D-resident probe shows about 8. Cold and warm are about equal because memset leaves the 1 MB array in the 12 MB L2 (only the first cold run was slower, 1.76M cycles).
- Warm-up (committed): removes the 444 cold misses, the 63 page-fault instructions and the 126 data table walks, and saves about 14.8K cycles (1.2%); mispredicts are 1 cold and 6 warm (scrub, see above).

## Verdict
**PROBLEM.**
OK criterion: (1) the walk is L2-resident: >= 80% of the 65,535 loads miss L1D warm (the 1 MB array is 8x the 128 KB L1D and 1/12 of the 12 MB L2); (2) its speed is L2 latency through a dependent chain: 20-35 cycles per load step (an L1D-hit step of the LFSR ops plus the load is ~8 cycles, plus ~0.9 x 16-18 cycles of L2 latency; DRAM would give > 100); (3) results/ML2.loop.s: a scalar loop in loop() inside the ROI in which each load's address comes from the previous load's value.
- (1) FAIL: 0.68% of loads miss L1D cold (444), 0% warm (0): arr is never written, so all its pages map to the kernel's one zero page and the walk stays in L1D.
- (2) FAIL: 19.02 cycles per step cold, 18.80 warm, below 20 and with 0 misses: an L1D slowdown from 64 virtual pages aliasing one physical page, not L2 latency.
- (3) pass: 8-instruction scalar loop, `ldr` result feeds the next address (loop() at 0x400c00, inside the ROI).

PROBLEM: conditions (1) and (2) fail. Unchanged by the re-measurement (all numbers within 0.1%; the new counters agree: 0 store misses, 0 writebacks and 0 table walks warm). The port is clean (builds unchanged, counts match the compiled code exactly: 65,539 integer loads, 65,539 taken branches). With real pages (temporary memset copy) the test works as intended: 90.5% L1D misses and 24.2 cycles per step.
Interpretation check: even under the loosest reading, "L2 resident" = "fits in L2 but not in L1", the committed walk fails, because its physical footprint is about 32 KB (one zero page plus two real pages) and it never misses L1D; the zero-page mapping is a Linux artifact the authors' array size (1 MB, "depending on LFSR settings") clearly did not intend. Use [ML2_m1](../ML2_m1/) for L2 load latency.
Warm results (N=1): warm runs are within 0.1% of each other and nothing in these notes shows the numbers still moving after one pass; results/REPEATABILITY.md may re-measure them at a larger N.
