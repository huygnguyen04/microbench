# CCh: a branch on random data

**Tests:** A loop branches on a random 0/1 byte (`randArr`, 16,384 entries, read 8 times) and updates t in each arm. It tests the branch predictor on a branch that should be impossible to predict, so mispredicts set the speed.

**OK means:** the data branch is a real `cbnz` in the ROI (2 branches/iteration, not csel); conditional mispredicts >= 0.45/iteration cold and warm; cycles >= 9/iteration (t chain + 0.45 x ~14-cycle penalty).

**Original description:** Random Control Flow -- Impossible to predict

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, branch predictor scrubbed before each run; details in [results/CCh.notes.md](../results/CCh.notes.md)):
- Cold: 7.31 cycles/iteration, 0.32 mispredicts/iteration; warm: 6.10 and 0.24 (a fair coin would be 0.5). All are conditional mispredicts (cond_mispredicts 41,562 cold).
- The M1 predictor partly learns the 16K pattern that repeats 8 times (first pass 0.50, later passes about 0.27), and warm keeps falling after 1 warm-up pass (0.225 after about 4).
- **Verdict: PROBLEM.** The branch is real, but the mispredict and speed conditions fail (0.32/0.24 per iteration, 7.31/6.10 cycles): on the M1 it tests how much of a repeated 16K pattern the predictor learns, not an impossible-to-predict branch. Use [CCh_m1](../CCh_m1/) for a fair-coin branch and the mispredict penalty.

**Changes for the M1:**
- `__asm__ __volatile__("");` at the start of the `if(randArr[i])` arm, so gcc -O3 does not turn the branch into a branch-free `csel` (which left 10 mispredicts per ROI).
- An M1 version, [CCh_m1](../CCh_m1/), reads outcomes that never repeat within a run, so the branch is a fair coin (0.50 per iteration cold and warm).
