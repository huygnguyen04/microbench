# CCm: a branch taken once every 256 iterations

**Tests:** An inner loop of 256 steps (run 32 times) updates t and checks `if(i==zero+2)`, which is true only at i = 2. It tests that the branch predictor handles a heavily biased branch, including its rare taken case, at no cost.

**OK means:** the `i==zero+2` branch is a real conditional branch in the ROI (2 branches/iteration); taken exactly 32 times per ROI (taken branches 8,228 vs 8,196); mispredicts <= 0.01/iteration; cycles within 5% of CCa's.

**Original description:** Heavily Biased Branches

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, branch predictor scrubbed before each run; details in [results/CCm.notes.md](../results/CCm.notes.md)):
- Cold: 4.01 cycles/iteration, 0.006 mispredicts/iteration (49 per ROI); warm: 4.00 and 0.0045 (37 per ROI, against 35 for CCa's never-taken branch).
- Speed is limited by the t = 6t - 1 dependency chain; taken_branches (8,228 per ROI) show the branch is taken exactly 32 times, and those taken cases are predicted, so it costs nothing.
- **Verdict: OK.** The biased branch compiles to a real `cmp; b.eq` with no change needed and adds no mispredicts and no cycles.

**Changes for the M1:** None.
