## Benchmark
M1 version of STL2: stores over an L2-resident footprint, "Repeatedly store, L2 Cache Resident": LFSRs pick which 16-byte struct of a 1 MB array to store into. Here eight interleaved LFSRs issue the original's 4,096 stores, so the L1D store misses to L2, not the LFSR chain, limit the loop.

## Expected (written before measuring)
- Code (gcc 16.2.1 -O3 static build on the M1, temp folder deleted, before measuring): arr is 65,536 x 16 B = 1 MB in .bss at 0x4b1ad0, memset to 0 before ROI_BEGIN(). One loop pass = 8 x (`sbfx`, `and` 0xB400, `eor ...,lsr #1`, `ubfiz x,l,#4,#31`, `str w,[x1,x]`) + `subs` + `b.ne` = 42 instructions, 8 stores, 1 branch, no loads; 512 passes. After the loop one `ldr` of arr[0].p1. The L1D-resident control is the same source built with -DIDXMASK=0x0fff (`ubfiz ...,#4,#12`: a 64 KB window), measured as a temporary copy.
- Footprint (Python replay of the eight LFSRs, seeds = the original's state after 0, 512, ..., 3584 steps; checked to give exactly the original's 4,096 struct indices): 3,324 distinct 128-byte lines (415 KB), 3.2x the L1D. A per-set LRU model of the 128 KB 8-way L1D in this store order: 3,719 line misses in a first pass from an empty L1D, 3,648 in every later pass. So about 0.9 store misses per store, cold and warm.
- "Per iteration" below = per store, 4,096 per ROI (512 passes x 8).
- Instructions: 42 x 512 + ~40 = about 21,550 (5.26 per store), cold = warm. Branches about 520; mispredicts 1-3 per ROI.
- int_stores 4,096 + 3; int_loads about 5; L1D load misses about 0-5 (no loads in the loop).
- l1d_store_misses: about 3,650-3,750 per ROI, a little more than the line misses since a second store to a line still being fetched also counts (COUNTERS.md); the control about 0 warm. l1d_writebacks (64-byte halves): each miss evicts a line dirtied by an earlier store (all lines are dirty after the memset); a line dirtied by one 4-byte store has one dirty half, so warm about 3,700-4,500; cold more, because the memset left the last 128 KB of arr fully dirty in L1D (both halves, up to ~2,000 more).
- Cycles: ML2_BW_st_m1 (the same loop with 32,768 stores, 91% missing) ran 1.884 cycles per store warm on 1 MB and 1.222 on its 64 KB control. This loop has one instruction less per store (5.25 vs 6.25), so the control should be about 1.0-1.2 cycles per store (4.1K-4.9K per ROI). On 1 MB, L2 line fills limit: about 2.08 cycles per missing line in ML2_BW_st_m1, so 3,700 misses need about 7.7K cycles: **about 1.9 cycles per store warm (7.7K-8K per ROI), IPC about 2.8**, clearly above the control; cold somewhat higher (ML2_BW_st_m1 had a start-up cost after the scrub: 2.03 cold vs 1.88 warm). The original STL2 ran 4.16 cycles per store warm (LFSR-bound).
- Limit: L1D store-miss handling (line fills from L2 plus dirty writebacks) on the committed build; core throughput on the control.

## Changes
New directory STL2_m1, a copy of STL2 (unchanged). Differences (comment at the top of bench.c):
- Eight independent copies of the original LFSR (same taps and step), interleaved in one loop pass, instead of one. The single LFSR is a ~4-cycle serial chain on the M1, which hid STL2's one L2 store miss per step completely (4.16 cycles per store on 1 MB, 4.15 with the stores kept in 64 KB). Copy k starts at the state the original reaches after k x 512 steps (0xACE1, 0x3CC2, 0xF1BC, 0x14E6, 0xCB5F, 0xF007, 0x98FC, 0xEFA8), so together they store to exactly the original's 4,096 structs, each once (checked by a Python replay). 512 passes x 8 stores; same array, same store (`p1 = LFSR state`), same final load of arr[zero].p1.
- `memset(arr, 0, sizeof arr)` before ROI_BEGIN(): the pages exist before the ROI (STL2 took 63 write page faults inside the cold ROI) and the array starts in L2.
- An `IDXMASK` macro (default 0xffff, folded into the `ubfiz`), so the L1D-resident control is the same source built with `-DIDXMASK=0x0fff`.
- The same address generation and loop structure as ML2_BW_st_m1 (which does 32,768 stores to p4); this one keeps STL2's 4,096 stores and field.

## Compiled loop
loop() at 0x400c20 (results/STL2_m1.loop.s): a 12-instruction prologue (8 seeds, base of arr, 0xB400, the 512 counter), then the pass 0x400c50-0x400cf4: 8 x (`sbfx`, `and`, `eor ...,lsr #1`, `ubfiz x,l,#4,#31`, `str w,[x1,x]`), `subs`, `b.ne` = 42 instructions, 8 scalar stores, no loads; after the loop `ldr` of arr[0].p1. int_stores = 4,099 = 4,096 + 3 (ROI code). The control build differs only in `ubfiz ...,#4,#12`.
The counted `bl loop` comes right after the two `__ioctl` calls (reset, start) and right before `bl m1_roi_end`, so it is inside the ROI. loop() writes the same values every pass and reads only arr[0], so warm and cold do the same work. It tests what the description says: repeated stores over an L2-resident, L1D-exceeding footprint, now issued faster than L2 can absorb them.

## Counters that matter
- **l1d_store_misses** (0xc0) counts the store misses directly: the test works when nearly every store misses (the footprint is 3x the L1D) on the 1 MB build and none does on the control. Measured 3,703 of 4,096 warm vs 4 on the control.
- **cycles**, warm, against the L1D-resident control (same instructions, 64 KB window): the test works when the 1 MB build is clearly slower. Measured 1.922 vs 1.108 cycles per store.
- **l1d_writebacks** (0xa8, 64-byte halves): the dirty data pushed back to L2, 3,539 warm, about one half-line per miss.
- Exact counts match results/STL2_m1.loop.s: int_stores 4,099 = 4,096 + 3, int_loads 5 = the final load + 4, taken_branches 516 = 511 + 5; instructions and branches confirm the loop ran as compiled. data_table_walks 0 (the memset mapped the pages). l1d_load_misses is blind (no loads in the loop): 4-5.

## Expected vs measured
Medians of 5 runs per counter group (9 groups, run_m1.sh), CPU 7, branch predictor scrubbed before each run, no multiplexing. Per iteration = per store, 4,096 per ROI for every column. Original = results/STL2.json (cold, re-measured the same day with the scrub and 9 groups). Control = a temporary copy built with -DIDXMASK=0x0fff (64 KB window), measured with measure_on_m1.sh, then deleted with its results.

| Metric | Original STL2 cold | Expected | Measured cold | Measured warm | L1D control (temp), cold / warm |
|---|---|---|---|---|---|
| Loop iterations (stores) per ROI | 4,096 | 4,096 | 4,096 | 4,096 | 4,096 |
| Instructions / iteration | 7.0247 (28,773) | 5.26 (~21,550) | 5.260 (21,546) | 5.260 (21,546) | 5.260 / 5.260 |
| Branches / iteration | 1.0017 (4,103) | ~0.127 | 0.1267 (519) | 0.1267 (519) | 0.1267 |
| Mispredicts / iteration | 0.0002 (1) | ~0 (1-3 per ROI) | 0.0002 (1) | 0.0017 (7) | 1 / 7 per ROI |
| Cycles / iteration | 5.54 (22,705) | ~1.9 warm (control 1.0-1.2) | 2.483 (10,170; runs 9,703-10,690) | 1.922 (7,871) | 1.385 (5,673) / 1.108 (4,539) |
| L1D store misses per ROI | 3,701 | ~3,650-3,750 | 3,840 | 3,703 (3,698-3,704) | 929 / 4 |
| L1D writebacks per ROI (64 B units) | 2,385 | ~3,700-4,500 warm, more cold | 2,353 | 3,539 | 196 / 1 |
| L1D load misses per ROI | 4 | 0-5 | 4 | 5 | 0 / 0 |
| IPC | 1.27 | ~2.8 | 2.12 | 2.74 | 3.80 / 4.75 |

- **The result, warm: 7,871 cycles on 1 MB vs 4,539 on the L1D-resident window for the same instructions, 3,332 cycles (73%) more, 0.90 cycles per counted store miss.** The store misses now limit the loop: 3,703 of 4,096 stores miss L1D (the LRU model predicted 3,648 line misses; 0xc0 also counts a second store to a line still being fetched, hence 1.5% more), against 4 on the control. That is one line from L2 every 2.16 cycles (3,648 lines), 59 B per cycle of fills, plus 3,539 dirty 64-byte halves written back (29 B per cycle): close to ML2_BW_st_m1's one line per 2.08 cycles over a ROI 8x longer.
- Writebacks: 3,539 warm = 0.96 per store miss. Each evicted line was dirtied by one or two 4-byte stores of the previous pass, so mostly one dirty half; 0xa8 counts halves, so the L1D writes back about 64 B, not 128 B, per evicted line here. (ML2_BW_st_m1 assumed 128 B per eviction before 0xa8 was validated; its writeback traffic was probably about half its estimate, since it too stores one field per struct.)
- Cold: 2.48 cycles per store, noisy (9,703-10,690), 3,840 store misses (LRU: 3,719 for a first pass) but only 2,353 writebacks. The fewer writebacks mean the cold L1D did not start full of dirty arr lines, although memset had just written the array (I expected the opposite); together with the cold-only misses in MI_m1, STc_m1 and M_Dyn_m1 on data written right before the ROI, it looks as if freshly written lines are not in L1D when a cold ROI starts (inferred, cause not determined). The control's 929 cold misses are its 64 KB window, which the rest of the 1 MB memset evicted. ML2_BW_st_m1 also showed a cold start-up cost after the scrub (2.03 vs 1.88). Read the store-miss throughput from warm runs.
- Instructions and branches match the compiled code exactly (42 x 512 + 42), identical cold and warm (STL2's 63 cold page-fault instructions are gone with the memset). Warm has 7 mispredicts instead of 1 (as in ML2_BW_st_m1's warm runs).
- Against the original: 1.922 vs 4.17 cycles per store warm; STL2's cycles did not depend on the footprint (4.15 on 64 KB), STL2_m1's do (1.92 vs 1.11). Both have the same 0.90 store misses per store: STL2 hides them behind its single LFSR chain.

## Verdict
**OK.**

OK criterion (from "Repeatedly store, L2 Cache Resident", the same as STL2's): (1) loop() in the ROI does the original's 4,096 scalar stores (int_stores = 4,099, simd_stores = 0); (2) the stores go to L2: >= 80% of them miss L1D (l1d_store_misses >= 0.8 per store) on a footprint that fits the 12 MB L2, with ~0 page walks warm; (3) the L2 store misses set the speed: warm cycles per store more than 10% above the L1D-resident control (-DIDXMASK=0x0fff, same instructions).
- (1) pass: int_stores 4,099, simd_stores 0, cold and warm.
- (2) pass: 0.90 store misses per store warm (3,703), 0.94 cold (3,840); 415 KB footprint; 0 page walks cold and warm.
- (3) pass: 1.922 cycles per store warm vs 1.108 for the control (+73%); cold 2.483 vs 1.385.

Unchanged by the re-measurement. With eight interleaved LFSRs the original's 4,096 stores now outrun L2: one line from L2 every 2.16 cycles warm, with 3,539 dirty half-lines written back. Cold runs are slower and noisy (2.48 cycles per store, fewer writebacks) from a start-up effect; read the result from warm runs.
