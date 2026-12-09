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
Inner loop (0x400c58-0x400c88): `ldrb` randArr[i], `add w1,w0,w0,lsl #2; add w1,w0,w1` (6t) before the branch, then `cbnz w3` on the byte; the 1 arm does t = 4t+3 (`lsl; add`) and the 0 arm t = 6t-1 (`sub`), each arm with its own i++/cmp/loop branch: 9 instructions when the byte is 1, 8 when it is 0, 2 branches either way. The loop's instructions are the same as in the previous build; only its address moved (by 0x40, from the m1_roi.h warm-up fix).
The counted call to `loop` comes right after the two `__ioctl` calls (reset, start) and right before `m1_roi_end`, which stops the counters, so it is inside the ROI (a warm-up pass runs the same call and `m1_roi_end` longjmps back to `_setjmp` instead of stopping). It tests a real data-dependent branch on alternating data, as the original description says. loop() only reads randArr, so warm and cold measure the same input.

## Counters that matter
- **branch_mispredicts (0xcb)** is the main one: the test works when it stays at about 33-36 per ROI, i.e. only the 32 inner-loop exits plus a few (the same count as CCa, which has no data branch), so the alternating branch itself is never mispredicted. Warm: 36, all conditional (cond_mispredicts 36, return and indirect 0). Compare CCh, the same code on random data: 0.24-0.32 mispredicts per iteration instead of 0.004.
- **branches (0x8d)**: 2 per iteration (16,456 per ROI) confirms the data branch is in the loop; 1 per iteration means gcc turned it into csel (first build). **cycles** then show a predicted branch is free: 3.47 cycles per iteration, set by the t chain.
- **taken_branches (0x90)** 8,293 and **int_loads (0x95)** 8,196 match the disassembly exactly: one taken branch per iteration on either path (the `cbnz` into the 1 arm, or the 0 arm's back-edge), plus per inner pass the entry `b` and the 1 arm's exit `b.lt` (randArr[255] = 1): 1 + 32 x 258 + 31 outer back-edges + 5 in the ROI code; and 8,192 `ldrb` + 4 in the ROI code. Because every iteration takes exactly one branch, taken_branches cannot show the alternation itself; the 8.52 instructions per iteration (half 9, half 8) do.
- l1d_load_misses only checks that the 256-byte array stays in L1D; l1i_demand_misses 3 cold, 0 warm.

## Expected vs measured
Medians of 5 runs per counter group, CPU 7 at 2.988 GHz, no multiplexing, branch predictor scrubbed before every run. Per-iteration values are divided by 8,192 iterations. "First build" is the unchanged source (cold, no scrub), in which gcc had turned the branch into csel; it is not committed. Warm = one uncounted pass of the ROI first.

| Metric | Expected | First build (cold, csel) | Measured cold | Measured warm |
|---|---|---|---|---|
| Loop iterations per ROI | 8,192 | 8,192 | 8,192 | 8,192 |
| Instructions / iteration | 8-8.5 | 10.02 (82,043) | 8.52 (69,796) | 8.52 (69,796) |
| Branches / iteration | 2 | 1.00 (8,230) | 2.01 (16,456) | 2.01 (16,456) |
| Taken branches per ROI | - | - | 8,293 | 8,293 |
| Mispredicts / iteration | ~0 (30-50 per ROI) | 0.004 (33) | 0.006 (49; runs 39-56) | 0.004 (36; runs 35-37) |
| Cycles / iteration | 3-4 | 5.06 (41,490) | 3.49 (28,558) | 3.47 (28,451) |
| L1D load misses per ROI | 0-5 | 9 | 15 | 0 |
| IPC | 2-3 | 1.98 | 2.44 | 2.45 |

Re-measured 2026-12-08 with 9 counter groups and the scrub (results/COUNTERS.md); previous medians (no scrub): cold 28,484 cycles, 33 mispredicts; warm 28,477 cycles, 33 mispredicts. The 13 more instructions (69,796 vs 69,783) and 2 more branches are the out-of-line `m1_roi_end` of the m1_roi.h warm-up fix, which the previous build predated; the loop is unchanged. The mispredict changes (cold +16, warm +3, all conditional) come from the scrub: every cold run now starts from the untrained scrubbed predictor, and CCm, whose binary did not change, shows the same warm +4. L1D misses cold 13 to 15 is run-to-run noise (runs 14-17).

- Instructions and branches match the expectation exactly (8.5 = average of the 9- and 8-instruction paths); they are identical cold and warm, as they should be.
- Mispredicts: 36 warm, close to CCa's 35: the 32 inner-loop exits (the 256-trip exit is not learned) plus a few. The alternating branch costs nothing. Cold 49 adds about 13 learning mispredicts of the scrubbed predictor, worth about 100 cycles (28,558 vs 28,451).
- Cycles: 3.47 per iteration warm. The t chain alone gives ~3.0 (0 arm: shifted add 2 + add 1 + sub 1 = 4 cycles; 1 arm: lsl + add = 2; alternating); the remaining ~0.5 cycle is not explained by these counters. The csel build was slower, 5.06 cycles: csel must wait for the longer 6t-1 chain on every iteration (4 + csel 1 = 5), while with a well-predicted branch each iteration only waits for its own arm. So on this data the branch is faster than the branch-free code.
- L1D load misses: 15 cold vs 0 warm. More than the 2 lines of the array, so most are from the call and counter code or the stack after the scrub; the warm pass removes them all, and they cost almost nothing.

## Verdict
**OK.** (was OK WITH NOTES), judged against this criterion.

OK criterion: (1) the data branch on randArr[i] is in loop() inside the ROI, not if-converted: a `cbnz` on the loaded byte in results/CCe.loop.s and 2 branches per iteration; (2) it is easy to predict: mispredicts <= 0.01 per iteration cold and warm (the 32 inner-loop exits give 0.004); (3) a predicted branch is free: cycles per iteration no more than the branch-free csel build (5.06).
- (1) pass: `cbnz w3` at 0x400c78; 2.01 branches per iteration cold and warm.
- (2) pass: 0.006 cold (49 per ROI), 0.004 warm (36).
- (3) pass: 3.49 cold, 3.47 warm.

Why OK: every condition passes cold and warm. The only former caveat, that gcc -O3 turned the branch into csel and the CCh no-instruction asm was needed to keep it, is a Change, not a caveat. The alternating branch is never mispredicted beyond the loop exits, and the loop runs at 3.47 cycles per iteration, limited by the t chain.
