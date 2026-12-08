# CCm: a branch taken once every 256 iterations

**Tests:** An inner loop of 256 steps (run 32 times) updates t and checks `if(i==zero+2)`, which is true only at i = 2. It tests that the branch predictor handles a heavily biased branch, including its rare taken case, at no cost.

**Original description:** Heavily Biased Branches

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, no predictor scrub; details in [results/CCm.notes.md](../results/CCm.notes.md)):
- Cold: 4.00 cycles/iteration, 0.004 mispredicts/iteration (33 per ROI, the 32 inner-loop exits plus one, same as CCa); warm: 4.00 and 0.004.
- Speed is limited by the t = 6t - 1 dependency chain; the 32 taken cases are predicted and the branch costs nothing.
- **Verdict: OK.** The biased branch compiles to a real `cmp; b.eq` with no change needed and adds no mispredicts and no cycles.

**Changes for the M1:** None.
