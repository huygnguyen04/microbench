## Benchmark
Random control flow with stores: CCh's branch on a random 0/1 byte, but the taken arm also stores `arr[i]=t` ("Impossible to predict control + interaction with stores").

## Expected (written before measuring)
- Loop iterations per ROI: ITERS x STEP = 32 x 256 = 8,192 (zero = argc & 10000 = 0 for argc = 1). Only randArr[0..255] is read (the array has 16,384 char entries; 126 of the first 256 are 1), so the same 256-outcome pattern repeats 32 times, and 126 x 32 = 4,032 stores per ROI.
- Per iteration, if gcc keeps the branch: about 9 instructions, like CCh's compiled loop (ldrb, 6t before the branch, cbz/cbnz on the byte, 4t+3 or 6t-1, i++/cmp/loop branch) plus one `str` in the 1 arm (about half the iterations), and 2 branches (the data branch and the loop back-edge). The store makes it less likely than in CCh that gcc if-converts the branch into csel (it would have to store on both paths), but gcc might still do it, or sink the store into a conditional form; checked in step 3b.
- Mispredicts: the design intent is 0.5 per iteration (4,096 per ROI) for a fair coin. On the M1 I expect much less: the pattern is only 256 outcomes long and repeats 32 times, and CCh showed the M1 predictor learns a repeated 16K pattern after about two passes. So roughly the first pass or two mispredict (~128-250) plus the 32 inner-loop exits, then almost none: about 300 per ROI (0.04 per iteration), anywhere from ~150 to ~1,000; cold runs may be lower still, since the predictor keeps some of what it learned in the previous run.
- Cycles: about 4-4.5 per iteration. The t chain gives ~3-3.5 (CCe, the same arithmetic on predictable data, ran at 3.48), plus ~300 mispredicts x ~16 cycles / 8,192 = ~0.6. If the pattern were not learned (0.5 per iteration) it would be ~8-10 cycles. The stores should add little: they depend on t but nothing loads them back inside the loop (only `arr[zero]` after it), so they just drain from the store queue at 1 per 2 iterations; squashed wrong-path stores never reach the cache.
- IPC: about 2 (about 0.9-1.1 if the branch stays unpredictable).
- L1D load misses for the whole ROI: about 2-15 cold (the 256 bytes of randArr are 2 lines of 128 B; stores to arr are not loads; the rest from call and counter code, as in CCe), 0 warm.
- Limit: the t latency chain, plus mispredicts during the first pass or two. Risks: gcc if-converts the branch (defeats the test), or the M1 learns the short pattern so well that "impossible to predict" does not hold (not a porting problem, but it means the benchmark does not test what desc.txt says on this machine).

## Changes
none. The source builds and runs on ARM64 as it is. gcc 16.2 -O3 kept the data branch (`cbnz`), so the CCh empty-asm fix was not needed: unlike CCh and CCe, the 1 arm stores to `arr[i]`, and gcc does not if-convert a conditional store (it would have to store on both paths).

## Compiled loop
Inner loop (0x400c80-0x400ca0, 1 arm at 0x400c6c): `ldrb` randArr[i], 6t and 4t computed before the branch (`add w3,w1,w1,lsl #2; add w3,w1,w3; lsl w1,w1,#2`), then `cbnz w4`; the 1 arm does `add #3` and `str w1,[x7,x2,lsl #2]` (arr[i]=t), the 0 arm `sub w1,w3,#1`, each arm with its own i++/cmp/loop branch: 10 instructions when the byte is 1, 9 when it is 0, 2 branches either way. No vectorization, no csel.
The counted call to `loop` comes right after the two `__ioctl` calls (reset, start) and right before `m1_roi_end`, which stops the counters, so it is inside the ROI (a warm-up pass runs the same call and `m1_roi_end` longjmps back to `_setjmp` instead of stopping). The loop's instructions are the same as in the first build; only the address moved (by 0x40, from the m1_roi.h warm-up fix). It is the data-dependent branch with a store in one arm that desc.txt describes. loop() only reads randArr and writes arr (nothing in the loop reads arr), so warm and cold do the same work.

## Counters that matter
- **branch_mispredicts (0xcb)** is the main one: the test works ("impossible to predict") when it is near 0.5 per iteration (about 4,096 per ROI). Measured: 216 per ROI cold (a scrubbed, untrained predictor) and 10 warm, so on the M1 the test does not work as intended either way (see below).
- **branches (0x8d)**: 2 per iteration (16,456 per ROI) confirms the data branch is in the loop. **cycles** then show what the stores cost on top of CCe-like arithmetic: nothing measurable (warm 3.42 cycles per iteration vs CCe's 3.48).
- l1d_load_misses only checks that randArr's 2 lines stay in L1D; the stores to arr are not counted by it.
- Not measured yet, by name only: stores retired, L1D store misses, store-queue-full stalls and memory-ordering flushes would show the "interaction with stores" directly, but they only matter once the branch is actually mispredicted.

## Expected vs measured
Medians of 5 runs per counter group, CPU 7 at 2.988 GHz, no multiplexing. Per-iteration values are divided by 8,192 iterations. Each counted run is preceded by the branch predictor scrub, so cold runs start from the same untrained predictor state and the order of the runs does not matter; warm has one uncounted pass first.

| Metric | Expected | Measured cold | Measured warm |
|---|---|---|---|
| Loop iterations per ROI | 8,192 | 8,192 | 8,192 |
| Instructions / iteration | ~9 | 9.51 (77,927) | 9.51 (77,927) |
| Branches / iteration | 2 | 2.01 (16,456) | 2.01 (16,456) |
| Mispredicts / iteration | 0.04 (~300 per ROI, 150-1,000); 0.5 by design | 0.026 (216; runs 192-228) | 0.0012 (10; runs 7-13) |
| Cycles / iteration | 4-4.5 | 3.75 (30,734) | 3.42 (28,030) |
| L1D load misses per ROI | 2-15 cold, 0 warm | 0 (runs 3, 0, 0, 0, 0) | 0 |
| IPC | ~2 | 2.54 | 2.78 |

Re-measured with the branch predictor scrub before every run (bp_scrub/REPORT.md, commit 7a862ae); the previous unscrubbed medians were: cold 27,944 cycles, 1 mispredict (runs 220, 14, 1, 1, 1), 12 L1D load misses; warm 27,936 cycles, 1 mispredict, 0 L1D load misses. The 13 more instructions (77,927 vs 77,914) and 2 more branches are the counter code added by the m1_roi.h warm-up fix (81ca23c), not the scrub.

- Instructions: 9 + 126/256 (the 1 arm is one instruction longer) = 9.49 per iteration, plus ~170 for the outer loop, entry and counter code, gives exactly 77,927; identical cold and warm, as are branches.
- Mispredicts: the old cold median of 1 was cross-run learning: the M1's predictor keeps what it learned across processes (same code at the same address), so only the very first run of the binary (220) was untrained. With the scrub every cold run is untrained, and a truly cold predictor mispredicts 216 per ROI, close to my expectation (~300). Per-pass check with the scrub (ITERS changed in a temporary copy on the M1, cold, medians of 5): 1 pass 135 (about the 128 a fair coin gives on 256 outcomes), 2 passes 184, 4 passes 176, 32 passes 216 (this table). So the M1 learns the 256-long pattern within about two passes; the remaining ~30 over passes 3-32 (about 1 per pass) are most likely some of the 32 inner-loop exits (inference). Warm, after a 32-pass uncounted warm-up, the pattern and the exits are learned: 10, about what every directory now shows warm with the scrub (5-12, against 1-2 before; most likely a return mispredicted after the warm-up pass leaves m1_roi_end by longjmp, an inference). Even cold, 216 is 5% of the design intent (4,096 per ROI).
- Cycles: warm 3.42 per iteration, the t chain (1 arm: lsl + add, 2 cycles; 0 arm: shifted add + add + sub, ~4 cycles; ~3 on average; CCe 3.48). Cold takes 2,704 more cycles for 206 more mispredicts, about 13 cycles each, consistent with the M1's ~14-cycle penalty (an upper bound: part of the difference is the instruction cache, which the scrub leaves cold). The stores add nothing visible: 4,032 stores at 1 per 2 iterations drain without stalling, and nothing loads them back inside the loop.
- L1D load misses: 0 cold (median) and 0 warm, against 12 cold before the scrub, although the scrub evicts part of L1D. Not explained (randArr's 2 lines may simply be prefetched); either way they cost nothing measurable.

## Verdict
OK WITH NOTES, unchanged by the re-measurement with the scrub. The benchmark builds and runs unchanged, the data branch and the conditional store are in the compiled loop inside the ROI, and the numbers are clean and now reproducible. The scrub shows that a truly cold predictor does mispredict this branch (216 per ROI, the old median of 1 came from the predictor remembering earlier runs), but only while it learns the 256-outcome pattern, which repeats 32 times and is learned within about two passes; after that, and in every warm run (10), the branch is predicted. So the test does not work as intended cold or warm: cold it measures the cost of learning a short pattern (0.026 mispredicts per iteration instead of 0.5, about 2,700 cycles, 9% of the cold ROI), warm the t chain with predictable stores (3.42 cycles per iteration); the stores sit on a mispredicted path only during the first two passes. It is not "impossible to predict control + interaction with stores" on the M1.
