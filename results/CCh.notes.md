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
- **branch_mispredicts (0xcb)** is the main one: the test works when it is far above zero, near 0.5 per iteration for a fair coin (65,536 per ROI). Measured 41,604 cold and 31,949 warm (0.32 and 0.24 per iteration). About 10 means gcc removed the branch (see Changes). Cold and warm counts are only comparable between runs with the scrub ("scrub": true in the JSON); without it they depended on what ran before on CPU 7.
- **branches (0x8d)**, about 2 per iteration, confirms the data-dependent branch is really in the loop. **cycles** divided by mispredicts gives the cost of each wrong guess (about 16-17 cycles here).
- l1d_load_misses only checks that the 16 KB array stays in L1D (near 0); it is not what CCh tests.

## Expected vs measured
Medians of 5 runs per counter group, CPU 7 at 2.988 GHz, no multiplexing. Per-iteration values are divided by 131,072 iterations. "First run" is the pilot's measurement (cold, before warm-up existed, measured before the scrub); "cold" and "warm" (1 uncounted pass first) are from the current build, each counted run preceded by the branch predictor scrub, so the order of the runs no longer matters.

| Metric | Expected | First run (cold, before the scrub) | Measured cold | Measured warm |
|---|---|---|---|---|
| Loop iterations per ROI | 131,072 | 131,072 | 131,072 | 131,072 |
| Instructions / iteration | 6-7 | 8.50 | 8.50 (1,113,886) | 8.50 (1,113,886) |
| Branches / iteration | 2-2.5 | 2.00 | 2.00 (262,168) | 2.00 (262,168) |
| Mispredicts / iteration | 0.5 | 0.32 (42,061 per ROI) | 0.32 (41,604; runs 40,830-41,931) | 0.24 (31,949; runs 31,451-32,226) |
| Cycles / iteration | 7-8 | 7.37 | 7.32 (960,082) | 6.09 (798,040) |
| L1D load misses per ROI | ~128 (0-200) | 2 | 69 | 0 |
| IPC | 0.8-1 | 1.15 | 1.16 | 1.40 |

Re-measured with the branch predictor scrub before every run (bp_scrub/REPORT.md, commit 7a862ae); the previous unscrubbed medians were: cold 627,654 cycles, 21,678 mispredicts, 13 L1D load misses; warm 740,467 cycles, 28,466 mispredicts, 0 L1D load misses. The 13 more instructions (1,113,886 vs 1,113,873) and 2 more branches are the counter code added by the m1_roi.h warm-up fix (81ca23c), not the scrub.

**What ran before no longer matters.** CCh is the benchmark the scrub was designed on. The M1's branch predictor keeps what it learned across processes (indexed by virtual address with no process tag, per core, surviving idle), and every benchmark's loop() is at the same address, so unscrubbed counts depended on what ran on CPU 7 before. The old "cold below warm" result (21,678 cold vs 28,466 warm) was this cross-run learning: that cold block ran right after ten warm runs and kept learning from run to run (its five runs fell from 24,640 to 21,333). With the scrub, CCh's validation (REPORT.md, six different preceding conditions, forward and reverse order) gave cold medians 41,275-41,842 and warm medians 31,867-32,598, against 20.1K-34.6K and 20.3K-34.0K without it, and no trend within a block. The measurement here (41,604 / 31,949) falls in those ranges. The scrub is a fixed reference state, not an empty predictor (there is no user-level flush).

Warm-up passes, with the scrub before every run (REPORT.md, medians): 0 passes 41.6K mispredicts, 1 pass 32.4K, 2 passes 30.7K, 4 passes 30.2K, 8 passes 29.5K, 16 passes 29.5K. So the 1-pass warm column is not a steady state; CCh reaches one after about 4 warm-up passes, at about 29.5K (0.225 per iteration). Without the scrub there was no steady state (every block kept falling, 26.8K to 24.2K).

Notes on the differences:
- Instructions: gcc duplicated the i++/cmp/loop-branch into both arms and computes 6t before the branch, so 8.5 rather than 6-7; branches stay at 2.
- Mispredicts: randArr is balanced (8155 ones out of 16384), so a fair coin gives 0.5/iteration = 65,536 per ROI. Cold measures 41,604, 63% of that; the pilot's first run (42,061) was evidently close to this scrubbed state. Per-pass check with the scrub (ITERS changed in a temporary copy on the M1, cold, medians of 5): 1 pass 8,153 (0.50 per iteration: nothing learned), 2 passes 14,385, 4 passes 24,157, 8 passes 41,563. So the second pass mispredicts 0.38 per iteration, passes 3-4 0.30, passes 5-8 0.27: the predictor learns part of the repeated 16K pattern gradually, and even fully trained (29.5K after 4+ warm-up passes) it still mispredicts 0.225 per iteration, 45% of the fair-coin rate. Warm (31,949) is lower than cold because the uncounted pass already trained it on 8 repetitions.
- Cycles: cold minus warm is 162,042 cycles for 9,655 more mispredicts, 16.8 cycles per mispredict, the same as (7.32 - ~2 cycles of base work) / 0.32 cold and (6.09 - ~2) / 0.24 warm; consistent with the M1's ~13-14 cycle minimum penalty plus refilling the t chain. Cold also starts with a cold L1I and partly cold L1D after the scrub, but 69 L1D misses can cost at most a few thousand cycles of the 960,082 (inference).
- L1D: 69 cold, 0 warm (the pilot, unscrubbed: 2; previous cold build: 13). The scrub evicts part of L1D, so cold runs now pay first-touch misses (on randArr's 128 lines, of which the prefetcher most likely hides part, or the counter code; which is not measured). Warm runs hit, since the uncounted pass reloads everything.

## Verdict
OK WITH NOTES, unchanged by the re-measurement with the scrub. After blocking gcc's if-conversion, the loop is a real random branch inside the ROI and branch mispredicts limit the speed (cold 7.32 cycles/iteration, IPC 1.16, about 16.8 cycles per mispredict); but the mispredict rate is 0.32 rather than 0.5 per iteration cold (0.24 after one warm-up pass, 0.225 at steady state after about 4), because the M1 predictor partly learns the 16K-long pattern that repeats 8 times: the first pass is a fair coin (0.50), later passes fall to about 0.27. So "impossible to predict" holds only partly on the M1. The old per-pass result (1 pass 7,734, 2 passes 15,567, 4 passes 15,863, "largely learned after two passes") was measured without the scrub and is replaced by the scrubbed one above. With the scrub, cold and warm mispredict counts are reproducible (medians within about 1.5% cold and 2.5% warm across preceding conditions); only runs with "scrub": true are comparable.
