# CCa: a branch that is never taken

**Tests:** An inner loop of 256 steps (run 32 times) updates t = 6t - 1 and checks `if(i<zero)`, which is never true. It tests that the branch predictor handles a completely biased branch at no cost.

**OK means:** the `i<zero` branch is a real conditional branch in the ROI (2 branches/iteration); never taken (taken branches = 8,228, the disassembly's count); mispredicts <= 0.01/iteration; cycles within 5% of the build without it.

**Original description:** Completely Biased Branch

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, branch predictor scrubbed before each run; details in [results/CCa.notes.md](../results/CCa.notes.md)):
- Cold: 4.01 cycles/iteration, 0.005 mispredicts/iteration (44 per ROI); warm: 4.00 and 0.004 (35 per ROI, the 32 inner-loop exits plus 3).
- Speed is limited by the t = 6t - 1 dependency chain; the biased branch adds no mispredicts and no cycles (4.01 cycles/iteration in a build without it). taken_branches (8,228 per ROI) match the disassembly with the branch never taken.
- **Verdict: OK.** With gcc's deletion of the branch blocked (see Changes), the never-taken branch is in the loop and costs nothing, as intended.

**Changes for the M1:**
- `__asm__("" : "+r"(zero));` at the top of the inner loop, so gcc cannot prove `i<zero` is always false and delete the branch or split the loop on it (-fsplit-loops).
- `__asm__ __volatile__("");` in the `if(i<zero)` arm, so gcc does not turn the branch into a branch-free `csel`.
