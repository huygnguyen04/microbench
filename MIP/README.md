# MIP: large straight-line code region (instruction-cache misses)

**Tests:** loop() runs 4 passes over one straight-line block of 1,375 copies of the same 8 integer statements on one variable (about 44 KB of code, no loads or stores), sized to be larger than a 32 KB x86 L1 instruction cache.

**Original description:** Large Instruction Region -- Instruction cache Misses

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, no branch-predictor scrub; details in [results/MIP.notes.md](../results/MIP.notes.md)):
- Cold: 24,766 cycles/iteration (one pass over the region), IPC 0.44; warm: 24,761, IPC 0.44. Cold and warm differ by 0.02% (99,063 vs 99,044 cycles per ROI).
- The serial chain through one variable with an sdiv (18.0 cycles per 8-instruction group) limits the speed; the 43 KB region fits in the M1's 192 KB L1I, so fetch never limits it.
- **Verdict: PROBLEM.** The port is clean, but on the M1 the region fits in the L1I and the slow sdiv chain hides even the cold misses, so the benchmark does not stress the instruction cache.

**Changes for the M1:** None (OPT=-O1 kept). The region was not enlarged here; [MIP_m1](../MIP_m1/) is the version that does miss in the M1's L1I.
