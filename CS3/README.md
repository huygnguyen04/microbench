# CS3: 30-value switch, a different case every third iteration

**Tests:** A loop runs i = 0..127 through a `switch` whose 30 values (0..29) form 10 arms of 3, so the taken arm changes every third iteration and i = 30..127 hit the empty default. Compiled as a jump table, it stresses the indirect-branch predictor (a period-30 target sequence) and the prediction of the inner-loop exit after 98 identical default iterations.

**Original description:** Switch Case Statement of Size 10 -- Different case every third time

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, branch predictor scrubbed before each run; details in [results/CS3.notes.md](../results/CS3.notes.md)):
- Cold: 2.16 cycles/iteration, 64 mispredicts per ROI (of 16,384 switches); warm: 2.19 cycles/iteration, 8 mispredicts.
- Limited by front-end / taken-branch throughput (indirect dispatch in the case range, a tight loop in the default range), not by mispredicts or memory; each run lands near 33.9 K or 35.9 K cycles, cause not determined.
- **Verdict: OK WITH NOTES.** The M1 learns the every-third-time target change and the loop exit within the first passes, but run times fall on two levels for an unknown reason.

**Changes for the M1:**
- Makefile: `--param case-values-threshold=5` (same fix as CS1). gcc counts the 10 case ranges as 10 clusters, below its ARM64 jump-table threshold of 11, so it built a compare tree with no indirect branch; the flag restores the x86 jump-table form. bench.c is unchanged.
