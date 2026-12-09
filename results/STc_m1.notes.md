## Benchmark
M1 version of STc: store throughput to L1, consecutive int stores to the same 4 KB block (arr[0..1023]), 16 times ("Repeatedly Store in consecutive access - L1 Cache"), now unrolled so the L1D store rate, not the loop branch, sets the speed.

## Expected (written before measuring)
- Code (gcc 16.2.1 -O3 static build with this Makefile on the M1, temp folder deleted, before measuring): the inner loop is unrolled 8 times: body 0x400cf4-0x400d38 = 8 `str w,[x2,x,lsl #2]` (one int each, values i..i+7), 8 `add`, `cmp`, `b.le` = 18 instructions, 1 taken branch per 8 stores. Each pass first stores arr[0], then a remainder switch (7 compares for zero = 0) falls into 7 more single stores, then 127 unrolled trips. No stp, no vector store. Then `ldr` of arr[2047], `subs`, `add`, `b.ne` per pass. arr at 0x4b1ac0, in the real page 0x4b0000-0x4b3fff, memset before ROI_BEGIN().
- "Per iteration" below = per store (one element), 16,384 per ROI.
- Instructions: per pass about 127 x 18 + ~40 (peel, switch, pass end) = ~2,330; per ROI about 37,300 (2.28 per store). STc's temporary -funroll-loops copy counted 37,238.
- Branches: per pass 127 + ~10 = ~137, about 2,200 per ROI (0.13 per store); taken branches about 127 + ~3 per pass, ~2,100. Mispredicts: about 1 per pass (the 127-trip exit), 16-20 warm, more cold (the scrub; STc had 78 cold).
- int_stores = 16,384 + 3 (ROI code) = 16,387; int_loads 16 + 4.
- L1D store misses: 0 cold and warm (memset puts the 33 lines in L1D right before the ROI). L1D writebacks: 0 (4 KB never leaves L1D). L1D load misses 0-1.
- Cycles: 2 stores per cycle (the M1 figure; STc's unrolled temporary copy reached 2.0) gives 8,192 cycles; 18 instructions per 8 stores is 4.5 per cycle, 1 taken branch per 4 cycles, 9 ALU ops per 4 cycles: none of these limits. Plus ~20 mispredicts x ~14 and the per-pass peel: **about 8,600 cycles warm, 0.52 cycles per store (1.9 stores per cycle overall, 2.0 in the unrolled loop), IPC about 4.3**; cold a few hundred cycles more (mispredicts after the scrub, cold instruction cache). STc ran 1.047 cycles per store warm.
- Limit: L1D store throughput (2 stores per cycle), not taken branches.

## Changes
New directory STc_m1, a copy of STc (unchanged). Differences (comment at the top of bench.c):
- `#pragma GCC unroll 8` on the store loop: 8 one-int stores per taken branch. STc's 4-instruction loop (`str`, `add`, `cmp`, `b.le`) ran at one taken branch per cycle, so it showed 1 store per cycle (1.047 cycles per store warm), half the L1D store rate.
- Makefile: `-fno-tree-vectorize` (as in STc: no 16-byte vector stores) plus `--param=aarch64-stp-policy=never`, so gcc cannot pair the unrolled stores into `stp`; each element is still one 4-byte `str`.
- `memset(arr, 0, sizeof arr)` in main() before ROI_BEGIN(): the page is written and in L1D before the ROI.
- The 4 KB block, the values (arr[i] = i), the 16 passes, the load of arr[2047] and the 16,384 stores are unchanged.

## Compiled loop
loop() at 0x400c20 (results/STc_m1.loop.s): per pass, `str` of arr[0] (0x400c70), a remainder switch that for zero = 0 falls into 7 single `str` (0x400cb4-0x400ce8), then the unrolled body 0x400cf4-0x400d38: 8 `str w,[x2,x,lsl #2]` (values i..i+7), 8 `add`, `cmp`, `b.le` = 18 instructions, 127 trips; then `ldr` arr[2047], `subs`, `add`, `b.ne`. No `stp`, no vector store: int_stores = 16,387 = 16,384 + 3 (ROI code), simd_stores = 0.
The counted `bl loop` comes right after the two `__ioctl` calls (reset, start) and right before `bl m1_roi_end`, so it is inside the ROI. The ROI rewrites the same values every pass, so warm and cold do the same work. It tests what the description says: repeated consecutive stores to an L1-resident block, now at the store rate.

## Counters that matter
- **cycles** with **int_stores**: stores per cycle = 16,387 / cycles; the test worked when this is the L1D store rate (2 per cycle) and not the taken-branch rate (1 per cycle). Measured 1.98 warm.
- **l1d_store_misses**: 0 warm in every run, so every store hits L1D; **l1d_writebacks** 0 warm (the block never leaves L1D). Cold see below. (The original STc, the same stores one per taken branch, reads 6,400 warm on 0xc0 with 0 writebacks; see results/STc.notes.md. Why the counter differs between the two loops is not determined.)
- **taken_branches** (2,038 = 16 x 127 + 1 + 5 ROI code, one per 8 stores in the loop) shows the branch is no longer the limit; instructions (2.27 per store) and branches confirm the compiled loop; int_stores 16,387 and simd_stores 0 match results/STc_m1.loop.s.
- l1d_load_misses is blind here (the only loads are the 16 reads of arr[2047]): 0.

## Expected vs measured
Medians of 5 runs per counter group (9 groups, run_m1.sh), CPU 7, branch predictor scrubbed before each run, no multiplexing. Per iteration = per store (one element), 16,384 per ROI. Original = results/STc.json (cold, re-measured the same day with the scrub and 9 groups).

| Metric | Original STc cold | Expected | Measured cold | Measured warm |
|---|---|---|---|---|
| Loop iterations (stores) per ROI | 16,384 | 16,384 | 16,384 | 16,384 |
| Instructions / iteration | 4.008 (65,669) | ~2.28 (~37,300) | 2.273 (37,238) | 2.273 (37,238) |
| Branches / iteration | 1.0024 (16,424) | ~0.13 (~2,200) | 0.1343 (2,201) | 0.1343 (2,201) |
| Taken branches per ROI | 16,391 | ~2,100 | 2,038 | 2,038 |
| Mispredicts / iteration | 0.0052 (86) | 16-20 per ROI warm, more cold | 0.0024 (39) | 0.0012 (19) |
| Cycles / iteration | 1.111 (18,199) | ~0.52 (~8,600) | 0.533 (8,740) | 0.506 (8,290) |
| Stores per cycle (int_stores / cycles) | 0.90 | ~1.9 (2.0 in the loop) | 1.87 | 1.98 |
| int_stores / simd_stores per ROI | 16,387 / 0 | 16,387 / 0 | 16,387 / 0 | 16,387 / 0 |
| L1D store misses per ROI | 6,616 (unexplained, see STc) | 0 | 497 (280-546) | 0 (all runs) |
| L1D writebacks per ROI (64 B units) | 5 | 0 | 13 | 0 |
| L1D load misses per ROI | 1 | 0-1 | 0 | 0 |
| IPC | 3.61 | ~4.3 | 4.26 | 4.49 |

Re-measured 2026-12-08 with 9 counter groups and the scrub (results/COUNTERS.md); previous medians (the agent's own measurement, also scrubbed, same groups): cold 8,616 cycles, 40 mispredicts; warm 8,288 cycles, 19 mispredicts. Cycles moved +1.4% cold (cold runs 8,659-9,639 now) and +0.0% warm; mispredicts unchanged; cold store misses 446 -> 497, within the cold spread (280-546).

- Store rate: 16,387 stores in 8,290 cycles warm = 1.98 per cycle (the 19 mispredicts and the per-pass peel and switch account for the rest), against 0.95 in STc: **2.0 stores per cycle, the M1's L1D store rate**, as the unrolled temporary copy in STc's notes found (8,343 cycles cold with -funroll-loops). Warm runs 8,288-8,304 cycles, very stable. 18 instructions per 8 stores is 4.5 IPC and one taken branch per 4 cycles, so neither the front end nor the branch unit limits.
- Instructions match the compiled code exactly as in STc's -funroll-loops copy (37,238); identical cold and warm. int_stores = 16,384 + 3, int_loads = 16 + 4.
- Cold vs warm: cold is 450 cycles (5%) slower, with 20 more mispredicts (after the scrub), 497 store misses and 13 writebacks. memset wrote arr's 33 lines just before the ROI, yet cold stores miss, about 15 per line (0xc0 counts every store that reaches a line still being fetched). A temporary copy that opened the counters before the memset still had 411 cold store misses (deleted with its results), so the counter-open syscalls are not the cause; the same cold-only effect appears in MI_m1 (with a scalar fill instead of memset) and M_Dyn_m1. Cause not determined. Warm: 0 store misses and 0 writebacks in every run.

## Verdict
**OK.**

OK criterion (from "Repeatedly Store in consecutive access - L1 Cache", the same as STc's, plus what this version is for): (1) loop() in the ROI does the 16,384 consecutive one-int stores, scalar (int_stores = 16,387, simd_stores = 0, no `stp`); (2) the block stays in L1D after the first pass: warm L1D writebacks and store misses <= 0.01 per store; (3) the L1D store path sets the speed: warm stores per cycle within 10% of the M1's 2 per cycle, with taken branches well below 1 per cycle.
- (1) pass: int_stores 16,387, simd_stores 0, cold and warm (results/STc_m1.loop.s).
- (2) pass warm: 0 store misses, 0 writebacks in every run. Cold: 497 store misses (0.03 per store) and 13 writebacks on the block memset wrote just before the ROI, the cold-only effect described above, so warm is the reference.
- (3) pass: 1.98 stores per cycle warm (1.87 cold), 0.25 taken branches per cycle.

Unchanged by the re-measurement. Unrolled 8 times, the loop issues one 4-byte store per element, all hitting L1D, at the M1's 2-per-cycle L1D store rate, instead of STc's branch-limited 1 per cycle. Read the store rate from warm runs (cold adds ~500 store misses on the freshly written block, cause not determined, and 5% cycles).
