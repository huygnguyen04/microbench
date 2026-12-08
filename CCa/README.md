# CCa: a branch that is never taken

**Tests:** An inner loop of 256 steps (run 32 times) updates t = 6t - 1 and checks `if(i<zero)`, which is never true. It tests that the branch predictor handles a completely biased branch at no cost.

**Original description:** Completely Biased Branch

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, no predictor scrub; details in [results/CCa.notes.md](../results/CCa.notes.md)):
- Cold: 4.00 cycles/iteration, 0.004 mispredicts/iteration (33 per ROI, the 32 inner-loop exits plus one); warm: 4.00 and 0.004.
- Speed is limited by the t = 6t - 1 dependency chain; the biased branch adds no mispredicts and no cycles (4.01 cycles/iteration in a build without it).
- **Verdict: OK WITH NOTES.** gcc -O3 deleted the never-taken branch, so two no-instruction asm statements were needed to keep it; with them the branch costs nothing, as intended.

**Changes for the M1:**
- `__asm__("" : "+r"(zero));` at the top of the inner loop, so gcc cannot prove `i<zero` is always false and delete the branch or split the loop on it (-fsplit-loops).
- `__asm__ __volatile__("");` in the `if(i<zero)` arm, so gcc does not turn the branch into a branch-free `csel`.
