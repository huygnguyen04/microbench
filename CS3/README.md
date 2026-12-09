# CS3: 30-value switch, a different case every third iteration

**Tests:** A loop runs i = 0..127 through a `switch` whose 30 values (0..29) form 10 arms of 3, so the taken arm changes every third iteration and i = 30..127 hit the empty default. Compiled as a jump table, it stresses the indirect-branch predictor (a period-30 target sequence) and the prediction of the inner-loop exit after 98 identical default iterations.

**OK means:** (1) one jump-table `br` dispatches the switch in loop() inside the ROI, 30 times per pass (taken branches and loads match the code); (2) the regular pattern is learned: indirect mispredicts <= 0.01 per dispatch and <= 1 conditional mispredict per pass.

**Original description:** Switch Case Statement of Size 10 -- Different case every third time

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, branch predictor scrubbed before each run; details in [results/CS3.notes.md](../results/CS3.notes.md)):
- Cold: 2.23 cycles/iteration, 38 mispredicts per ROI (of 16,384 switches; 29 indirect, 21 conditional in the split counters); warm: 2.19 cycles/iteration, 8 mispredicts (4 indirect, 4 conditional).
- Limited by front-end / taken-branch throughput (indirect dispatch in the case range, a tight loop in the default range), not by mispredicts or memory; each run lands near 33.9 K or 35.9 K cycles, cause not determined (cold runs 34,759-36,618; the warm median was 33,972 in the previous measurement, 35,861 now).
- **Verdict: OK WITH NOTES.** Both conditions pass, but run times fall on two levels 6% apart for an unknown reason, so a single run's cycles are only good to that step.

**Changes for the M1:**
- Makefile: `--param case-values-threshold=5` (same fix as CS1). gcc counts the 10 case ranges as 10 clusters, below its ARM64 jump-table threshold of 11, so it built a compare tree with no indirect branch; the flag restores the x86 jump-table form. bench.c is unchanged.
