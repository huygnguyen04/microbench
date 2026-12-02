## Benchmark
Easy-to-predict control flow: the same data-dependent branch as CCh, `if(randArr[i])`, but on an array that alternates 0,1,0,1,... (`--non_random`), so the predictor should learn it almost at once ("Easy to predict Control Flow (alternating branches)").

## Expected (written before measuring)
- Loop iterations per ROI: ITERS x STEP = 32 x 256 = 8,192 (zero = argc & 10000 = 0 for argc = 1). Only randArr[0..255] is read (the array has 4,096 char entries, alternating 0,1).
- Per iteration, if gcc keeps the branch: about 8-8.5 instructions, like CCh's compiled loop (ldrb, 6t computed before the branch, cbz/cbnz on the byte, 4t+3 or 6t-1, i++/cmp/loop branch), and 2 branches (the data branch and the loop back-edge).
- Mispredicts: about 0 per iteration. The alternating pattern needs only one bit of history; at most the 32 inner-loop exits (256 trips) plus a few during warm-up, so about 30-50 per ROI.
- Cycles: about 3-4 per iteration, the t dependency chain (t = 4t+3 is shift+add, ~2 cycles; t = 6t-1 is shifted add + add + sub, ~3-4 cycles; they alternate). The branch is free when predicted.
- IPC: about 2-3.
- L1D load misses for the whole ROI: about 0-5 (256 bytes = 2 lines of 128 B, then they stay in L1D).
- Limit: the t latency chain, not branches and not memory. Risk: gcc -O3 if-converts the branch into csel, as it did in CCh (same source); then the branch the benchmark is about is gone (1 branch per iteration), even though the cycle count would look similar.

## Changes
- CCe/bench.c: added an empty `__asm__ __volatile__("");` (emits no instruction) at the start of the `if(randArr[i])` arm, the CCh fix, with CCh's comment reworded from "unpredictable branch" to "easy-to-predict (alternating) branch". Without it, gcc 16.2 -O3 on ARM64 if-converted the data branch into `csel` (first build: 1.00 branches and 10.0 instructions per iteration, see the table), so the loop no longer contained the branch the benchmark is about. The loop's work, sizes, iteration counts and data are unchanged.

## Compiled loop
Inner loop (0x400c18-0x400c48): `ldrb` randArr[i], `add w1,w0,w0,lsl #2; add w1,w0,w1` (6t) before the branch, then `cbnz w3` on the byte; the 1 arm does t = 4t+3 (`lsl; add`) and the 0 arm t = 6t-1 (`sub`), each arm with its own i++/cmp/loop branch: 9 instructions when the byte is 1, 8 when it is 0, 2 branches either way.
The counted call to `loop` comes right after the two `__ioctl` calls (reset, start) and before the one that stops the counters, so it is inside the ROI (the copy between `_setjmp` and `__libc_longjmp` is the uncounted warm-up path). It now tests a real data-dependent branch on alternating data, as desc.txt says. loop() only reads randArr, so warm and cold measure the same input.

## Counters that matter
- **branch_mispredicts (0xcb)** is the main one: the test works when it stays at about 33 per ROI, i.e. only the 32 inner-loop exits plus one (the same count as CCa, which has no data branch), so the alternating branch itself is never mispredicted. Compare CCh, the same code on random data: 0.17-0.32 mispredicts per iteration instead of 0.004.
- **branches (0x8d)**: 2 per iteration (16,454 per ROI) confirms the data branch is in the loop; 1 per iteration means gcc turned it into csel (first build). **cycles** then show a predicted branch is free: 3.48 cycles per iteration, set by the t chain.
- l1d_load_misses only checks that the 256-byte array stays in L1D.
- Not measured yet, by name only: a count of taken branches would show the data branch really alternates (taken on every second iteration).

## Expected vs measured
Medians of 5 runs per counter group, CPU 7 at 2.988 GHz, no multiplexing. Per-iteration values are divided by 8,192 iterations. "First build" is the unchanged source (cold), in which gcc had turned the branch into csel; it is not committed (results/CCe.json was overwritten by the fixed build). Warm = one uncounted pass of the ROI first.

| Metric | Expected | First build (cold, csel) | Measured cold | Measured warm |
|---|---|---|---|---|
| Loop iterations per ROI | 8,192 | 8,192 | 8,192 | 8,192 |
| Instructions / iteration | 8-8.5 | 10.02 (82,043) | 8.52 (69,783) | 8.52 (69,783) |
| Branches / iteration | 2 | 1.00 (8,230) | 2.01 (16,454) | 2.01 (16,454) |
| Mispredicts / iteration | ~0 (30-50 per ROI) | 0.004 (33) | 0.004 (33) | 0.004 (33) |
| Cycles / iteration | 3-4 | 5.06 (41,490) | 3.48 (28,484) | 3.48 (28,477) |
| L1D load misses per ROI | 0-5 | 9 | 13 | 0 |
| IPC | 2-3 | 1.98 | 2.45 | 2.45 |

- Instructions and branches match the expectation exactly (8.5 = average of the 9- and 8-instruction paths); they are identical cold and warm, as they should be.
- Mispredicts: 33 per ROI in every column, the same as CCa: the 32 inner-loop exits (the 256-trip exit is not learned) plus one. The alternating branch costs nothing. Only the first cold run of each build showed a few extra (45 and 40). Unlike CCh, the count does not depend on run order, because there is nothing left to learn after a few iterations.
- Cycles: 3.48 per iteration. The t chain alone gives ~3.0 (0 arm: shifted add 2 + add 1 + sub 1 = 4 cycles; 1 arm: lsl + add = 2; alternating); the remaining ~0.5 cycle is not explained by these counters. The csel build was slower, 5.06 cycles: csel must wait for the longer 6t-1 chain on every iteration (4 + csel 1 = 5), while with a well-predicted branch each iteration only waits for its own arm. So on this data the branch is faster than the branch-free code.
- L1D load misses: 13 cold vs 0 warm. More than the 2 lines of the array, so most are from the call and counter code or the stack; the warm pass removes them all. Cycles barely change (28,484 vs 28,477), so these few misses cost almost nothing.

## Verdict
OK WITH NOTES. gcc -O3 turned the branch into csel, so the CCh no-instruction asm was needed to keep it; with it, the alternating branch is inside the ROI, it is never mispredicted (33 mispredicts per ROI, all loop exits) and the loop runs at 3.48 cycles per iteration limited by the t chain, which is what "easy to predict" means. Cold and warm agree except for 13 L1D misses that cost almost nothing.
