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
Inner loop (0x400c40-0x400c60): `ldrb` randArr[i], 6t and 4t computed before the branch (`add w3,w1,w1,lsl #2; add w3,w1,w3; lsl w1,w1,#2`), then `cbnz w4`; the 1 arm does `add #3` and `str w1,[x7,x2,lsl #2]` (arr[i]=t), the 0 arm `sub w1,w3,#1`, each arm with its own i++/cmp/loop branch: 10 instructions when the byte is 1, 9 when it is 0, 2 branches either way. No vectorization, no csel.
The counted call to `loop` comes right after the two `__ioctl` calls (reset, start) and before the one that stops the counters, so it is inside the ROI (the copy between `_setjmp` and `__libc_longjmp` is the uncounted warm-up path). It is the data-dependent branch with a store in one arm that desc.txt describes. loop() only reads randArr and writes arr (nothing in the loop reads arr), so warm and cold do the same work.

## Counters that matter
- **branch_mispredicts (0xcb)** is the main one: the test works ("impossible to predict") when it is near 0.5 per iteration (about 4,096 per ROI). Measured: 1 per ROI, so on the M1 the test does not work as intended (see below).
- **branches (0x8d)**: 2 per iteration (16,454 per ROI) confirms the data branch is in the loop. **cycles** then show what the stores cost on top of CCe-like arithmetic: nothing measurable (3.41 cycles per iteration vs CCe's 3.48).
- l1d_load_misses only checks that randArr's 2 lines stay in L1D; the stores to arr are not counted by it.
- Not measured yet, by name only: stores retired, L1D store misses, store-queue-full stalls and memory-ordering flushes would show the "interaction with stores" directly, but they only matter once the branch is actually mispredicted.

## Expected vs measured
Medians of 5 runs per counter group, CPU 7 at 2.988 GHz, no multiplexing. Per-iteration values are divided by 8,192 iterations. Cold was measured first (the first time this binary ran on the M1), warm (one uncounted pass first) right after it.

| Metric | Expected | Measured cold | Measured warm |
|---|---|---|---|
| Loop iterations per ROI | 8,192 | 8,192 | 8,192 |
| Instructions / iteration | ~9 | 9.51 (77,914) | 9.51 (77,914) |
| Branches / iteration | 2 | 2.01 (16,454) | 2.01 (16,454) |
| Mispredicts / iteration | 0.04 (~300 per ROI, 150-1,000); 0.5 by design | 0.0001 (1; runs: 220, 14, 1, 1, 1) | 0.0001 (1; runs: 2, 1, 1, 1, 1) |
| Cycles / iteration | 4-4.5 | 3.41 (27,944) | 3.41 (27,936) |
| L1D load misses per ROI | 2-15 cold, 0 warm | 12 | 0 |
| IPC | ~2 | 2.79 | 2.79 |

- Instructions: 9 + 126/256 (the 1 arm is one instruction longer) = 9.49 per iteration, plus ~150 for the outer loop and entry, gives exactly 77,914; identical cold and warm, as are branches.
- Mispredicts: far fewer than even my reduced expectation. The very first cold run had 220 for the whole ROI (about 128 expected on the first 256-outcome pass, the rest on the second), so the M1 learns the 256-long pattern in under two passes. After that it is never wrong again, including the 32 inner-loop exits (CCa and CCe still mispredict about 33 times per ROI; here the random outcomes before each exit presumably make the exit point recognisable in the global history). The predictor also keeps what it learned across processes: cold runs 2-5 had 14, 1, 1, 1, and warm runs 1-2. So the median is 1 both ways; only the first run of a new binary shows the untrained cost.
- Cycles: 3.41 per iteration, the t chain (1 arm: lsl + add, 2 cycles; 0 arm: shifted add + add + sub, ~4 cycles; ~3 on average; CCe 3.48). The first cold run took 30,791 cycles, 2,847 more than the median for 219 more mispredicts, about 13 cycles each, consistent with the M1's ~14-cycle penalty. The stores add nothing visible: 4,032 stores at 1 per 2 iterations drain without stalling, and nothing loads them back inside the loop.
- L1D load misses: 12 cold vs 0 warm, from the call and counter code and randArr's 2 lines; they cost nothing measurable (cold and warm cycles differ by 8).

## Verdict
OK WITH NOTES. The benchmark builds and runs unchanged, the data branch and the conditional store are in the compiled loop inside the ROI, and the numbers are clean; but the 256-outcome random pattern repeats 32 times and the M1 learns it in under two passes (and remembers it across runs), so the branch is mispredicted once per ROI instead of 0.5 per iteration and the stores never sit on a mispredicted path. On the M1 this measures the t chain with predictable stores (3.41 cycles per iteration), not "impossible to predict control + interaction with stores".
