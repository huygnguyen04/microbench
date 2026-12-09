## Benchmark
Random control flow: a branch on a random 0/1 byte (randArr, 16384 entries) that no predictor can learn ("Random Control Flow -- Impossible to predict").

## Expected (written before measuring)
- Loop iterations per ROI: ITERS x STEP = 8 x 16384 = 131,072 (zero = argc & 10000 = 0 for argc = 1).
- Per iteration, if gcc keeps the branch: about 6-7 instructions (ldrb of randArr[i], cbz/cbnz on it, 1-2 ALU ops for t = 4t+3 or t = 6t-1, an unconditional branch or fall-through to join, i++, compare, loop branch), so about 2-2.5 branches (the data branch, the loop back-edge, maybe a jump over the else arm).
- Mispredicts: about 0.5 per iteration (the data branch is a fair coin; the loop branch mispredicts only 8 times per ROI).
- Cycles: about 7-8 per iteration. 0.5 mispredicts x ~13-14 cycles M1 mispredict penalty = ~7 cycles, plus a little for the t dependency chain (shift+add or mul, 2-3 cycles) that cannot overlap across a flush.
- IPC: about 0.8-1.
- L1D load misses for the whole ROI: about 128 (16 KB of chars = 128 lines of 128 B, missed once on the first pass; the array then stays in the 128 KB L1D). Prefetching may hide some, so anywhere from ~0 to ~200.
- Limit: branch mispredicts. Risk: gcc -O3 may if-convert the branch into csel (both arms are cheap), which would remove the mispredicts and make it ~4 cycles/iteration limited by the t latency chain; that would defeat the test.

## Changes
- CCh/bench.c: added an empty `__asm__ __volatile__("");` (emits no instruction) at the start of the `if(randArr[i])` arm. Without it, gcc 16.2 -O3 on ARM64 if-converted the data branch into `csel` (first measurement: 1 branch and 10 mispredicts per whole ROI, IPC 1.98), which removed the unpredictable branch the benchmark exists to test. The loop's work, sizes, iteration counts and data are unchanged.

## Compiled loop
Inner loop (0x400c50-0x400c80): `ldrb` randArr[i], computes 6t before the branch (`add w1,w0,w0,lsl #2; add w1,w0,w1`; the 0 arm then subtracts 1), then `cbnz w3` on the random byte; the taken arm does t = 4t+3 (`lsl; add`), each arm has its own i++/cmp/loop branch, so 9 instructions when the byte is 1, 8 when it is 0, and 2 branches either way.
The counted call to `loop` comes right after the two `__ioctl` calls that reset and start the counters and right before `m1_roi_end`, which stops them, so it is inside the ROI (a warm-up pass runs the same call and `m1_roi_end` longjmps back to `_setjmp` instead of stopping). The loop's instructions are identical to the first build; only its address moved (by 0x40 in this build, from the m1_roi.h warm-up fix). It again tests a real data-dependent branch on random data, as desc.txt says (before the change it was branch-free `csel`).

## Counters that matter
- **branch_mispredicts (0xcb)** is the main one: the test works when it is far above zero, near 0.5 per iteration for a fair coin (65,536 per ROI). Measured 41,506 cold and 32,052 warm (0.32 and 0.24 per iteration). About 10 means gcc removed the branch (see Changes). **cond_mispredicts (0xc5)** holds all of them (41,562 / 32,188 in their own runs; indirect and return mispredicts 0), so every mispredict is the data branch or a loop exit. Cold and warm counts are only comparable between runs with the scrub ("scrub": true in the JSON); without it they depended on what ran before on CPU 7.
- **branches (0x8d)**, 2 per iteration, confirms the data-dependent branch is really in the loop. **cycles** divided by mispredicts gives the cost of each wrong guess (about 16.8 cycles here, assuming ~2 cycles of base work; CCh_m1's control shows the base is 3.47, giving 13.8).
- **taken_branches (0x90)** 131,084 and **int_loads (0x95)** 131,076 match the disassembly exactly: one taken branch per iteration on either path (the `cbnz` into the 1 arm or the 0 arm's back-edge), per inner pass the entry `b` instead of the last iteration's (its byte is 0), + 7 outer back-edges + 5 in the ROI code; and 131,072 `ldrb` + 4.
- l1d_load_misses only checks that the 16 KB array stays in L1D (60 cold, 0 warm); l1i_demand_misses 3 cold / 0 warm and l1d_writebacks 47 cold / 0 warm (dirty lines, most likely left by the scrub; inference) are too few to matter.

## Expected vs measured
Medians of 5 runs per counter group, CPU 7 at 2.988 GHz, no multiplexing. Per-iteration values are divided by 131,072 iterations. "First run" is the pilot's measurement (cold, before warm-up existed, measured before the scrub); "cold" and "warm" (1 uncounted pass first) are from the current build, each counted run preceded by the branch predictor scrub, so the order of the runs no longer matters.

| Metric | Expected | First run (cold, before the scrub) | Measured cold | Measured warm |
|---|---|---|---|---|
| Loop iterations per ROI | 131,072 | 131,072 | 131,072 | 131,072 |
| Instructions / iteration | 6-7 | 8.50 | 8.50 (1,113,886) | 8.50 (1,113,886) |
| Branches / iteration | 2-2.5 | 2.00 | 2.00 (262,168) | 2.00 (262,168) |
| Taken branches per ROI | - | - | 131,084 | 131,084 |
| Mispredicts / iteration | 0.5 | 0.32 (42,061 per ROI) | 0.32 (41,506; runs 41,208-42,055) | 0.24 (32,052; runs 31,557-32,354) |
| Cycles / iteration | 7-8 | 7.37 | 7.31 (957,713) | 6.10 (799,064) |
| L1D load misses per ROI | ~128 (0-200) | 2 | 60 | 0 |
| IPC | 0.8-1 | 1.15 | 1.16 | 1.39 |

Re-measured 2026-12-08 with 9 counter groups and the scrub (results/COUNTERS.md); previous medians (also scrubbed): cold 960,082 cycles, 41,604 mispredicts; warm 798,040 cycles, 31,949 mispredicts. All within 0.4%, run-to-run noise; L1D misses cold 69 to 60 is noise too (runs 2-65). Instructions and branches are identical.

**What ran before no longer matters.** CCh is the benchmark the scrub was designed on. The M1's branch predictor keeps what it learned across processes (indexed by virtual address with no process tag, per core, surviving idle), and every benchmark's loop() is at the same address, so unscrubbed counts depended on what ran on CPU 7 before (unscrubbed: 21,678 cold vs 28,466 warm, falling from run to run). With the scrub, CCh's validation (bp_scrub/REPORT.md, six different preceding conditions, forward and reverse order) gave cold medians 41,275-41,842 and warm medians 31,867-32,598; both measurements here (41,604 / 31,949 and 41,506 / 32,052) fall in those ranges. The scrub is a fixed reference state, not an empty predictor (there is no user-level flush).

Warm-up passes, with the scrub before every run (REPORT.md, medians): 0 passes 41.6K mispredicts, 1 pass 32.4K, 2 passes 30.7K, 4 passes 30.2K, 8 passes 29.5K, 16 passes 29.5K. So the 1-pass warm column is not a steady state; CCh reaches one after about 4 warm-up passes, at about 29.5K (0.225 per iteration).

Notes on the differences:
- Instructions: gcc duplicated the i++/cmp/loop-branch into both arms and computes 6t before the branch, so 8.5 rather than 6-7; branches stay at 2.
- Mispredicts: randArr is balanced (8155 ones out of 16384), so a fair coin gives 0.5/iteration = 65,536 per ROI. Cold measures 41,506, 63% of that. Per-pass check with the scrub (ITERS changed in a temporary copy on the M1, cold, medians of 5): 1 pass 8,153 (0.50 per iteration: nothing learned), 2 passes 14,385, 4 passes 24,157, 8 passes 41,563. So the second pass mispredicts 0.38 per iteration, passes 3-4 0.30, passes 5-8 0.27: the predictor learns part of the repeated 16K pattern gradually, and even fully trained (29.5K after 4+ warm-up passes) it still mispredicts 0.225 per iteration, 45% of the fair-coin rate. Warm is lower than cold because the uncounted pass already trained it on 8 repetitions.
- Cycles: cold minus warm is 158,649 cycles for 9,454 more mispredicts, 16.8 cycles per mispredict. That difference also contains the cold L1I and L1D after the scrub, but 60 L1D and 3 L1I misses can cost at most a few thousand cycles (inference). CCh_m1, whose predictable control runs the same code at 3.47 cycles per iteration, measures 13.8 cycles per mispredict directly; CCh's partly learned branch may have a different mix of fast and slow recoveries (not determined).
- L1D: 60 cold, 0 warm. The scrub evicts part of L1D, so cold runs pay first-touch misses on randArr's 128 lines (the prefetcher most likely hides part) or the counter code; warm runs hit, since the uncounted pass reloads everything.

## Verdict
**PROBLEM.** (was OK WITH NOTES), judged against this criterion.

OK criterion: (1) the data branch on randArr[i] is in loop() inside the ROI, not if-converted: a `cbnz` on the loaded byte in results/CCh.loop.s and 2 branches per iteration; (2) it is impossible to predict: conditional mispredicts >= 0.45 per iteration cold and warm (a fair coin gives 0.5); (3) mispredicts set the speed: cycles per iteration >= 9 (the ~3-cycle t chain plus 0.45 x the M1's ~13-14-cycle minimum mispredict penalty).
- (1) pass: `cbnz w3` at 0x400c70; 2.00 branches per iteration cold and warm.
- (2) fail: 0.317 cold (cond_mispredicts 41,562), 0.246 warm (32,188).
- (3) fail: 7.31 cold, 6.10 warm.

Why PROBLEM: conditions (2) and (3) fail. The M1 predictor partly learns the 16K-outcome pattern, which the loop reads 8 times (first pass 0.50 per iteration, passes 5-8 about 0.27), so the branch is predicted about half the time and the mispredict rate depends on how many passes the predictor has seen. The warm result is not yet steady after 1 warm-up pass: it falls from 32.4K mispredicts (1 pass) to about 29.5K after 4 or more (REPORT.md). What CCh measures on the M1 is how much of a repeated 16K pattern the predictor learns, not an impossible-to-predict branch.

Interpretation check: the only reading under which CCh would pass is "a branch on random data", whatever the predictor does. But the description names the outcome ("impossible to predict"), and its sibling CCe ("easy to predict") runs the same code on alternating data as the opposite case, so the prediction rate is what the pair is about. Our reading is the only reasonable one; the authors' 16K outcomes repeated 8 times were most likely unlearnable on the machine they targeted (inference). Use [CCh_m1](../CCh_m1/) for a branch that is a fair coin to the M1 predictor and for the mispredict penalty.
