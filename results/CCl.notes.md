## Benchmark
Random control flow with large basic blocks: CCh's branch on a random 0/1 byte, but each arm is a long block of 9 dependent `t = 4t+3; t &= 0xFFF` steps ("Impossible control with large basic blocks (potentially larger penalty)").

## Expected (written before measuring)
- Loop iterations per ROI: ITERS x STEP = 8 x 256 = 2,048 (zero = argc & 10000 = 0 for argc = 1). Only randArr[0..255] is read (the array has 4,096 char entries; with seed 1, 126 of the first 256 are 1, the same prefix as CCh_st), so the same 256-outcome pattern repeats 8 times.
- Per iteration, if gcc keeps the branch: about 22-24 instructions (ldrb, the branch, 9 steps of shift/add/mask, which gcc writes as about 2 instructions per step with `ubfiz` + `add`, then i++/cmp/loop branch) and 2 branches (the data branch and the loop back-edge). A preview with `gcc -S` (gcc 16.2 -O3, unchanged source) shows gcc computes both arms and picks one with `csel`: about 41 instructions and 1 branch per iteration, and no data branch at all. That defeats the test; if the measurement confirms it, the CCh empty-asm fix goes in one arm (step 3b).
- Mispredicts: the design intent is 0.5 per iteration (1,024 per ROI). On the M1 I expect much less: CCh_st showed the predictor learns this same 256-outcome pattern in under two passes and keeps it across runs. So about 130-250 per ROI on the first run of a new binary (0.06-0.12 per iteration), then about 1-20 (the 8 inner-loop exits at most) in later runs; median about 1-20 per ROI.
- Cycles: about 18-19 per iteration, about 38,000 per ROI. Each arm is a chain of 18-19 dependent 1-cycle operations on t, and t carries from one iteration to the next. The branch condition (randArr[i]) does not depend on t, so a mispredicted branch resolves a few cycles after its ldrb, long before the t chain reaches it: the refetch (~14 cycles) overlaps with chain work already queued in the ROB, so even unlearned mispredicts should cost little. With csel both chains run in parallel, so about 19-20 cycles.
- IPC: about 1.2-1.3 (about 2 with csel, since it executes both arms).
- L1D load misses for the whole ROI: about 2-15 cold (randArr's 256 bytes are 2 lines of 128 B, the rest from the call and counter code, as in CCe and CCh_st), 0 warm.
- Limit: the t latency chain (18-19 cycles per iteration), not branch mispredicts and not memory. Risks: gcc if-converts the branch (seen in the preview), or the M1 learns the short pattern so the branch is not "impossible" on this machine; and the "larger penalty" the benchmark looks for may not appear at all, because the long blocks are a serial chain that hides the refetch.

## Changes
- CCl/bench.c: added an empty `__asm__ __volatile__("");` (emits no instruction) at the start of the `if(randArr[i])` arm, the CCh fix, with CCh's comment adapted (gcc would compute both large blocks). Without it, gcc 16.2 -O3 on ARM64 computed both 9-step chains every iteration and picked one with `csel` (first build: 1.01 branches and 42.0 instructions per iteration, see the table), so the loop had no data branch and no basic blocks to skip. The loop's work, sizes, iteration counts and data are unchanged.

## Compiled loop
Inner loop (0x400ca0-0x400cf8): `ldrb` randArr[i] and the first two 0-arm steps (`ubfiz w1,w0,#2,#12; add w1,w1,#3`, twice) before `cbnz w6`; the 1 arm (0x400c48-0x400c9c) is `lsl; add` then 8 x `ubfiz; add` then `and #0xfff`, the 0 arm (0x400cb8-0x400cf8) 7 more `ubfiz; add` pairs; each arm has its own i++/cmp/loop branch. 28 instructions when the byte is 1, 23 when it is 0, 2 branches either way; t is a serial chain of 19 (1 arm) or 18 (0 arm) 1-cycle operations per iteration. No vectorization, no csel, and gcc did not notice that 6+ steps of `(4t+3) & 0xFFF` always end at 0xFFF.
The counted call to `loop` comes right after the two `__ioctl` calls (reset, start) and right before `m1_roi_end`, which stops the counters, so it is inside the ROI (a warm-up pass runs the same call and `m1_roi_end` longjmps back to `_setjmp` instead of stopping). The loop's instructions are the same as in the previous build of the fixed source; only the address moved (by 0x40, from the m1_roi.h warm-up fix). It is the data-dependent branch between two large blocks that desc.txt describes. loop() only reads randArr, so warm and cold do the same work.

## Counters that matter
- **branch_mispredicts (0xcb)** is the main one: the test works ("impossible control") when it is near 0.5 per iteration (about 1,024 per ROI). Measured: 181 cold (a scrubbed, untrained predictor), 8 warm per ROI, all conditional (cond_mispredicts 170 / 9, indirect and return 0), so on the M1 the branch is learned within a few passes and the test does not work as intended (see below).
- **cycles** together with mispredicts show the "larger penalty": the test works if each mispredict adds more cycles than in CCh_m1 (13.8). Here cold has 173 more mispredicts than warm and no more cycles (27 fewer), so the penalty is hidden, not larger. **branches**: 2 per iteration (4,120 per ROI) confirms the data branch is in the loop; 1 per iteration means csel (first build).
- **taken_branches (0x90)** 2,076 = 8 x 258 (one per iteration on either path, plus per pass the entry `b` and the 1 arm's exit `b.lt`; randArr[255] = 1) + 7 outer back-edges + 5 in the ROI code, and **int_loads** 2,052 = 2,048 `ldrb` + 4: both exactly the disassembly.
- l1d_load_misses only checks that randArr's 2 lines stay in L1D (2 cold, 0 warm); l1i_demand_misses 3 cold, 0 warm.
- Not recorded, by name only: flushed (squashed) uops and front-end refetch or mispredict-recovery stall cycles would show directly how much wrong-path work a large block throws away; no validated Firestorm event for them is in results/COUNTERS.md.

## Expected vs measured
Medians of 5 runs per counter group, CPU 7 at 2.988 GHz, no multiplexing. Per-iteration values are divided by 2,048 iterations. "First build" is the unchanged source (cold; warm gave the same numbers), in which gcc had turned the branch into csel; it was measured before the scrub and is not committed. Cold and warm of the fixed build: each counted run preceded by the branch predictor scrub, so every cold run starts from the same untrained predictor state; warm has one uncounted pass first.

| Metric | Expected | First build (cold, csel, before the scrub) | Measured cold | Measured warm |
|---|---|---|---|---|
| Loop iterations per ROI | 2,048 | 2,048 | 2,048 | 2,048 |
| Instructions / iteration | 22-24 (41 with csel) | 42.02 (86,064) | 25.49 (52,212) | 25.49 (52,212) |
| Branches / iteration | 2 (1 with csel) | 1.01 (2,062) | 2.01 (4,120) | 2.01 (4,120) |
| Taken branches per ROI | - | - | 2,076 | 2,076 |
| Mispredicts / iteration | ~0.001-0.01 (1-20 per ROI; 130-250 on a first run); 0.5 by design | 0.004 (9) | 0.088 (181; runs 174-191) | 0.004 (8; runs 7-11) |
| Cycles / iteration | 18-19 (19-20 with csel) | 20.35 (41,669) | 18.91 (38,737) | 18.93 (38,764) |
| L1D load misses per ROI | 2-15 cold, 0 warm | 3 | 2 | 0 |
| IPC | 1.2-1.3 (~2 with csel) | 2.07 | 1.35 | 1.35 |

Re-measured 2026-12-08 with 9 counter groups and the scrub (results/COUNTERS.md); previous medians (also scrubbed): cold 38,742 cycles, 185 mispredicts; warm 38,756 cycles, 8 mispredicts. All within 2.2% (mispredicts) and 0.1% (cycles), run-to-run spread; instructions and branches are identical. (Before the scrub: cold 3 mispredicts, the predictor remembering earlier runs.)

- Instructions: 23 + 5 x 126/256 = 25.46 per iteration, plus ~70 for the outer loop, entry and counter code, gives exactly 52,212; identical cold and warm, as are branches. My 22-24 estimate missed the two 0-arm steps gcc hoisted above the branch (they are wasted when the byte is 1).
- Mispredicts: a truly cold (scrubbed) predictor mispredicts 181 per ROI, the "first run" figure of my expectation. Per-pass check with the scrub (ITERS changed in a temporary copy on the M1, cold, medians of 5, earlier measurement): 1 pass 145 (about the 128 a fair coin gives on 256 outcomes), 2 passes 174, 4 passes 184, 8 passes 185: the same learning as CCh_st, within two to four passes. Warm: 8, all conditional, so the pattern and the 8 inner-loop exits stay learned. The earlier guess that the few warm mispredicts were a return after the warm-up pass leaves `m1_roi_end` by longjmp is ruled out: return_mispredicts is 0 in every run. Even cold, 181 is 18% of the design intent (1,024 per ROI).
- Cycles: 18.9 per iteration = the t chain (19 cycles in the 1 arm, 18 in the 0 arm, average 18.5) plus ~0.4, cold and warm alike. Cold has 173 more mispredicts than warm (and a cold instruction cache after the scrub) yet 27 fewer cycles, so a mispredict costs about nothing here instead of ~14 cycles. The branch depends only on the ldrb, which does not wait for t, so it resolves long before the chain catches up and the refetch overlaps with chain work already in the ROB (inference from the timing; CCl_m1's -DDEPENDENT control, which makes the branch wait for t, exposes 15.4 cycles per mispredict). The large blocks make the penalty smaller here, not larger.
- csel build: both chains in parallel plus the csel = 20 cycles per iteration, 1.4 cycles slower than the branch, and IPC 2.07 only because it executes both arms.
- L1D load misses: 2 cold vs 0 warm, randArr's 2 lines; they cost nothing measurable.

## Verdict
**PROBLEM.** (was OK WITH NOTES), judged against this criterion.

OK criterion: (1) the data branch is in loop() inside the ROI with the two 9-step blocks as its arms, not if-converted: `cbnz` in results/CCl.loop.s and 2 branches per iteration; (2) it is impossible to predict: conditional mispredicts >= 0.45 per iteration cold and warm; (3) the penalty between large blocks is measured: a same-code control on a learned pattern gives (cycles - control cycles) / (extra mispredicts), to compare with the plain penalty (CCh_m1: 13.8). No threshold on its size: "potentially larger" is a question, not a claim.
- (1) pass: `cbnz w6` at 0x400cb4; 2.01 branches per iteration cold and warm.
- (2) fail: 0.083 cold (cond_mispredicts 170), 0.0044 warm (9).
- (3) partly: there is no control, but cold against warm acts as one (same code, pattern unlearned vs learned): 173 extra mispredicts cost -0.16 cycles each; too few mispredicts, and dependent on the scrub, to be the measurement.

Why PROBLEM: condition (2) fails, and (3) only partly holds. The 256-outcome pattern repeats 8 times and the M1 learns it within two to four passes, so the benchmark measures the 18.9-cycle t chain rather than impossible control between large blocks. The cold hint agrees with CCl_m1: the branch resolves far ahead of the chain, so the penalty is hidden, not larger. The warm result is steady: the uncounted warm-up pass is itself 8 passes over the pattern.

Interpretation check: passing would need "impossible control" to mean only "a branch on random data"; the description names the outcome, and the "potentially larger penalty" it asks about exists only if the branch is mispredicted. Using 256 of the 4,096 entries matches STEP = 256 in CCa, CCe, CCm and CCh_st, a loop size rather than a request for a learnable pattern (inference). Our reading is the only reasonable one. Use [CCl_m1](../CCl_m1/) for the penalty of an unpredictable branch between large blocks (0.5 mispredicts per iteration; penalty hidden, 15.4 cycles when the branch must wait for the chain).
