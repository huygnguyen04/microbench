# CS1: 10-way switch, a different case every iteration

**Tests:** A loop runs i = 0..9 through a 10-case `switch`, 64 times over, so the switch takes a different case each time. Compiled as a jump table, it stresses the indirect-branch predictor, which has to follow a target that changes every iteration.

**Original description:** Switch Case Statement of size 10 -- Different Case each time

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, branch predictor scrubbed before each run; details in [results/CS1.notes.md](../results/CS1.notes.md)):
- Cold: 5.29 cycles/iteration, 18 mispredicts per ROI (of 640 switches); warm: 4.93 cycles/iteration, 7 mispredicts.
- The M1 learns the period-10 target sequence within a pass or two; the speed (about 5 cycles, not the expected ~3) is apparently a front-end cost of the predicted indirect branch.
- **Verdict: OK WITH NOTES.** The ROI runs a real switch dispatched by one indirect branch and the M1 predicts it almost perfectly, but it is slower per iteration than expected.

**Changes for the M1:**
- Makefile: `--param case-values-threshold=5`. gcc's ARM64 default builds a jump table only for 11 or more cases, so the 10-case switch became a compare-and-branch tree with no indirect branch; the flag restores the x86 jump-table form. bench.c is unchanged.
