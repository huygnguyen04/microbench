## Benchmark
Store bandwidth/latency with an L2-resident footprint: a 16-bit LFSR picks which 16-byte struct of a 1 MB array to store into next, 4,096 times ("Repeatedly store, L2 Cache Resident").

## Expected (written before measuring)
- Layout and code (gcc 16.2.1 -O3 static build of the same source with the same flags on the M1, temp folder deleted, before measuring): `arr` is 65,536 x 16-byte structs = 1 MB in .bss at 0x4b1ad0..0x5b1ad0. loop() is 7 instructions per iteration: `sbfx x2,x1,#0,#1`, `subs w3,w3,#1` (count, a down-counter from 4096), `and w2,w2,w5` (0xB400), `eor w1,w2,w1,lsr #1` (the LFSR step), `ubfiz x2,x1,#4,#31` (index x 16), `str w1,[x4,x2]` (arr[lfsr].p1 = lfsr), `b.ne`. One scalar 32-bit `str` per iteration: no stp, no vector store, no memset call, no unrolling. None of the stores can be dropped as overwritten (gcc cannot know the LFSR indices are distinct, and they are: the first 4,096 values of a maximal-length LFSR). After the loop, one load, `ldr w0,[x4,x0]` = arr[zero].p1 (zero = argc & 10000 = 0, so arr[0], which no store writes).
- Loop iterations per ROI: 4,096 ("per iteration" = one execution of the do-while body = one store). About 28,700 instructions (7 x 4,096 plus ~35 for the call and counter start/stop) and about 4,100 branches per ROI.
- Footprint (Python replay of the same LFSR and addresses): the 4,096 stores touch 3,324 distinct 128-byte lines = 415 KB, 3.2x the L1D and well inside the 12 MB L2, in an order with no useful locality (772 stores go to a line already written earlier in the same pass). A per-set LRU model of the 128 KB, 8-way L1D gives 3,705 line misses in the first pass and 3,644 in the second: warm-up does not help, because the second pass revisits lines in the same order and the L1D holds only the last ~1,000 of them. So about 0.9 store misses per iteration, cold and warm, each a read-for-ownership from L2 (~16-18 cycles) plus, once the L1D is full, a dirty-line writeback.
- Page faults: the 1 MB spans 65 16 KB pages; the first shares 0x4b0000-0x4b4000 with .data and the last shares with later .bss, the 63 in between are untouched. All 65 are stored to (the last new page is first hit at store #438), so a cold ROI takes 63 write page faults: about 63 extra counted instructions cold (one per fault, as MCS and ML2 saw) and some user cycles for each (MC estimated ~110). Warm takes them in the uncounted pass. No zero-page problem: the ROI writes the array, so each page gets its own physical page at the first store (step 3d does not apply; the one load reads arr[0] on the real .data page). The ROI writes arr but its stores and its result never depend on arr's contents, so warm and cold run the same work (step 3c: comparable).
- Mispredicts: about 0 per iteration; only the loop exit, about 1-3 per ROI.
- Cycles: the only dependent chain is the LFSR, sbfx -> and -> eor = about 3 cycles per iteration (the store, the ubfiz and the counter are off the chain; 1 store per 3 cycles is far below the 2-per-cycle store limit). That is the floor: about 12.3K cycles per ROI, IPC 2.3. The store misses add to it unless the core overlaps their RFOs: fully serialized at L2 latency they would add about 0.9 x 17 = 15 cycles per iteration; with a ~54-entry store queue (~54 iterations of stores, about 50 misses in flight at most) they should overlap well, but MCS suggests Firestorm overlaps store misses poorly. My estimate: about 8 cycles per iteration (range 3-18), about 33K cycles per ROI, IPC about 0.9. Cold about the same as warm plus the page-fault cost (maybe ~5-7K cycles); the kernel zeroes each faulted page, which should leave its lines in L2, so cold stores should also find their lines in L2 rather than DRAM.
- L1D load misses for the whole ROI: about 1-10 cold, about 0-1 warm. The loop has no loads; only the final arr[0] load and the call/counter code load anything. l1d_load_misses counts loads only, so the ~3,700 store misses that this benchmark is about will not appear in it; only cycles can show their cost.
- Limit: store misses to L2 (RFO latency and how many can overlap), on top of a 3-cycle LFSR chain; not branches, not loads, not port throughput.

## Changes
none. STL2 built and ran on ARM64 unchanged, and gcc kept one scalar 32-bit store per iteration (no stp, no vector store, no memset call, no dropped stores). Throwaway copies used for the probes below were measured and then deleted (not committed).

## Compiled loop
loop() at 0x400c40-0x400c58: `sbfx`, `subs` (down-counter), `and` (0xB400), `eor w1,w2,w1,lsr #1` (the LFSR step), `ubfiz x2,x1,#4,#31` (index x 16), `str w1,[x4,x2]` (arr[lfsr].p1), `b.ne` = 7 instructions, 1 branch and 1 store per iteration, scalar, not unrolled; then one `ldr` of arr[zero].p1 after the loop.
The counted `bl loop` comes right after the two `__ioctl` calls (reset, start) and right before `bl m1_roi_end`, so it is inside the ROI. All 4,096 stores are present and go to 4,096 distinct structs in 3,324 distinct lines (415 KB), so the access pattern is what desc.txt says: repeated stores over an L2-resident, L1D-exceeding footprint. The stored values and the result never depend on arr's contents, so warm and cold run the same work.

## Counters that matter
- **l1d_store_misses** (0xc0) is the direct measure of the test: 3,701 per ROI cold and 3,703 warm, 0.90 per store, matching the LRU model (3,705 first pass, 3,644 later passes; 0xc0 also counts a second store to a line still being fetched). So the stores do miss L1D and go to L2, cold and warm.
- **l1d_writebacks** (0xa8, dirty 64 B halves): 3,556 warm, 0.96 per store miss: each miss evicts a line dirtied by one earlier 4-byte store (one dirty half). Cold 2,385: the cold L1D does not start full of dirty arr lines (the pages are faulted in during the ROI).
- **cycles** shows what the misses cost: if store misses to L2 cost the core anything, cycles per iteration rise above the floor of the LFSR chain (measured 4.0 with no store at all, 4.15 with the same stores kept inside 64 KB of the L1D). Measured 4.17 warm: 0.90 store misses per store cost nothing visible.
- Exact counts match results/STL2.loop.s: int_stores 4,099 = 4,096 + 3 (ROI code); int_loads 5 = the final arr[0] load + 4; taken_branches 4,100 = 4,095 + 5. l1d_load_misses 4-5 (the final load and counter-code lines the stores evicted). instructions (7 per iteration) and branches (1) confirm the loop ran as compiled; mispredicts are 1 cold, 9 warm (the scrubbed warm setup).
- data_table_walks: 399 cold (about 6 per first-touch page fault), 0 warm: the 65 pages fit the TLBs once mapped, so the warm misses are served by L2 without translation cost.
- Not available: L2 hits vs SLC/DRAM (the 415 KB footprint and the cycles imply L2), store-queue-full stall cycles.

## Expected vs measured
Medians of 5 runs per counter group (9 groups), CPU 7 at 2.988 GHz, branch predictor scrubbed before each run, no multiplexing. Per iteration = one execution of the do-while body (one store), 4,096 per ROI. Warm = one uncounted pass of the ROI first.

| Metric | Expected | Measured cold | Measured warm |
|---|---|---|---|
| Loop iterations per ROI | 4,096 | 4,096 | 4,096 |
| Instructions / iteration | 7 (+63 per ROI cold for page faults) | 7.0247 (28,773) | 7.0093 (28,710) |
| Branches / iteration | 1 | 1.0017 (4,103) | 1.0017 (4,103) |
| Mispredicts / iteration | ~0 (1-3 per ROI) | 0.0002 (1) | 0.0022 (9) |
| Cycles / iteration | ~8 (range 3-18; floor 3) | 5.54 (22,705) | 4.17 (17,070) |
| L1D store misses per ROI | ~3,700 (LRU model: 3,705 / 3,644) | 3,701 (0.90 per store) | 3,703 (0.90 per store) |
| L1D writebacks per ROI (64 B halves) | ~one per miss once L1D is full | 2,385 | 3,556 |
| L1D load misses per ROI | ~1-10 cold, ~0-1 warm (no loads in the loop) | 4 | 5 |
| int_stores / int_loads / taken_branches | 4,099 / 5 / 4,100 | 4,099 / 5 / 4,100 | 4,099 / 5 / 4,100 |
| Data page-table walks per ROI | - | 399 | 0 |
| IPC | ~0.9 (2.3 at the floor) | 1.27 | 1.68 |

Re-measured 2026-12-08 with 9 counter groups and the scrub (results/COUNTERS.md); previous medians (no scrub): cold 22,616 cycles, 1 mispredict; warm 17,023 cycles, 2 mispredicts. Cycles moved +0.4% and +0.3%; warm mispredicts rose from 2 to 9 because warm runs are now scrubbed (the same +7-9 in the other directories that were not scrubbed before; a fixed per-ROI cost, not the loop, inferred).

- Instructions and branches match the compiled loop exactly: 7 x 4,096 = 28,672, plus 38 warm for the call and counter start/stop; 4,103 branches. Cold has exactly 63 more instructions than warm in every run, one per write page fault on the 63 untouched .bss pages of arr, as predicted (and as MCS and ML2 saw). int_stores (4,099) and int_loads (5) are the same cold and warm, so the faulting stores are not counted twice by 0x96; only 0x8c counts one extra per fault (as in M_Dyn).
- Throwaway probes on the M1 (copies of STL2 measured with measure_on_m1.sh, cold and warm, then deleted; medians of 5; earlier session, no scrub, first five events only):

  | Probe (only change) | Footprint | Instructions | Cycles / ROI | Cycles / iteration |
  |---|---|---|---|---|
  | committed STL2, warm | 3,324 lines, 415 KB | 28,710 | 17,023 | 4.16 |
  | index masked with `& 0xFFF` (gcc folds it into the ubfiz, still 7 instructions), warm | 64 KB, fits L1D | 28,710 | 16,982 | 4.15 |
  | store replaced by an empty asm that keeps lfsr live (5 instructions), cold = warm | none | 20,515 | 16,416 | 4.01 |
  | memset(arr) before ROI_BEGIN() (pre-faulted), cold = warm | 415 KB | 28,710 | 16,984 | 4.15 |

  So the loop is limited by the LFSR chain, which is 4 cycles per iteration, not the 3 I assumed (probably the `eor` with a shifted operand takes 2 cycles; inferred, not measured). The stores add about 0.14 cycles per iteration, and it makes no difference whether they stay in a 64 KB L1D-resident window or spread over 415 KB, where 3,703 of them miss L1D (now counted: 0xc0, matching the LRU model). At one store per 4 cycles the M1 overlaps the RFOs to L2 completely; the store queue never fills. My expected 8 cycles per iteration was wrong in both parts: the floor is higher (4, not 3) and the store misses cost about nothing, not ~5.
- Cold vs warm: cold is 5,635 cycles slower (1.38 cycles per iteration), about 89 user cycles for each of the 63 page faults (with 399 page walks); the pre-faulted probe runs cold at the warm speed (16,984), so the gap is the faults, not cache state. The masked probe (4 faults) is 391 cycles slower cold, also about 98 per fault. Warm-up does not reduce the store misses (3,701 cold, 3,703 warm, as predicted: the second pass revisits the 3,324 lines in the same order, so the L1D still holds only the last ~1,000), and nothing else is left to warm: L1D load misses are 4 cold and 5 warm (the final arr[0] load and a few counter-code lines evicted by the stores). Warm has 9 mispredicts in every run instead of 1 (the scrubbed warm setup).

## Verdict
**OK WITH NOTES.**

OK criterion (from "Repeatedly store, L2 Cache Resident" and the code: 4,096 LFSR-indexed stores into a 1 MB array): (1) loop() in the ROI does the 4,096 scalar stores (int_stores = 4,099, simd_stores = 0); (2) the stores go to L2: >= 80% of them miss L1D (l1d_store_misses >= 0.8 per store) on a footprint that fits the 12 MB L2 (415 KB), with no translation cost warm (data_table_walks ~0); (3) the L2 store misses set the speed: warm cycles per store more than 10% above the L1D-resident control (the same loop with the index masked to 64 KB).
- (1) pass: int_stores 4,099, simd_stores 0, cold and warm.
- (2) pass: 0.90 store misses per store cold and warm (3,701 / 3,703), 415 KB footprint, 0 page walks warm (399 cold, from the 63 page faults).
- (3) fail: 4.17 cycles per store warm vs 4.15 for the L1D-resident control (+0.5%) and 4.01 with no store; the 4-cycle LFSR chain sets the speed and the misses are fully overlapped.

Unchanged, but the caveat changed: the old caveat that no counter counted store misses is gone (0xc0 now counts 0.90 per store). Interpretation check: condition (3) fails, but "L2 Cache Resident" most plainly names where the stored data lives (as ML2's "L2 resident (depending on LFSR settings)" does), and nothing in the description or code asks that the misses limit the speed; under that reading (conditions 1 and 2) STL2 passes, so it is not a PROBLEM. Caveat: on the M1 the one L2 store miss per 4-cycle LFSR step is hidden completely, so the cycles measure the LFSR chain, not store-miss cost; a simulator should reproduce that overlap, not read a miss latency from it. A cold ROI also takes 63 first-touch write faults (63 instructions, about 5.6K cycles) that warm-up removes. Use [STL2_m1](../STL2_m1/) for store-miss-limited throughput to L2 (eight interleaved LFSRs, 1.92 cycles per store vs 1.11 on an L1D-resident control).
