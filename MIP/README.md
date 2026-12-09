# MIP: large straight-line code region (instruction-cache misses)

**Tests:** loop() runs 4 passes over one straight-line block of 1,375 copies of the same 8 integer statements on one variable (about 44 KB of code, no loads or stores), sized to be larger than a 32 KB x86 L1 instruction cache.

**OK means:** loop() in the ROI is one straight-line region > 192 KB (the M1 L1I); l1i_demand_misses > 0 in warm runs (every pass misses); warm cycles per instruction >= 1.5x the same code fitting in L1I.

**Original description:** Large Instruction Region -- Instruction cache Misses

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, branch predictor scrubbed before each run; details in [results/MIP.notes.md](../results/MIP.notes.md)):
- Cold: 24,766 cycles/iteration (one pass over the region), IPC 0.44, 135 L1I demand misses; warm: 24,761, IPC 0.44, 0 L1I demand misses (99,063 vs 99,044 cycles per ROI).
- The serial chain through one variable with an sdiv (18.0 cycles per 8-instruction group) limits the speed; the 43 KB region fits in the M1's 192 KB L1I, so fetch never limits it.
- **Verdict: PROBLEM.** (all three conditions fail). On the M1 the region fits in the L1I (0 warm demand misses) and the slow sdiv chain hides even the cold misses. Use [MIP_m1](../MIP_m1/) for L1I capacity misses that limit the speed.

**Changes for the M1:**
- None (OPT=-O1 kept). The region was not enlarged here.
- M1 version: [MIP_m1](../MIP_m1/) runs a 512 KB region of cheap independent ops, which misses the L1I on every pass.
