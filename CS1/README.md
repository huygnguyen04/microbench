# CS1: 10-way switch, a different case every iteration

**Tests:** A loop runs i = 0..9 through a 10-case `switch`, 64 times over, so the switch takes a different case each time. Compiled as a jump table, it stresses the indirect-branch predictor, which has to follow a target that changes every iteration.

**OK means:** one indirect `br` through a jump table per dispatch inside the ROI (taken branches = 2 per dispatch); the target changes every dispatch (10 cases in order); warm indirect mispredicts <= 0.05 per dispatch, so the dispatch cost is measured.

**Original description:** Switch Case Statement of size 10 -- Different Case each time

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, branch predictor scrubbed before each run; details in [results/CS1.notes.md](../results/CS1.notes.md)):
- Cold: 5.29 cycles/iteration, 17 mispredicts per ROI (15 of them indirect, of 640 dispatches); warm: 4.93 cycles/iteration, 7 mispredicts (4 indirect).
- The M1 learns the period-10 target sequence within a pass or two; the speed (about 5 cycles, not the expected ~3) is not mispredicts or cache misses (0 L1D and L1I misses warm), apparently a front-end cost of the predicted indirect branch.
- **Verdict: OK.** All three conditions pass cold and warm: a real switch dispatched by one indirect branch, predicted almost perfectly once learned.

**Changes for the M1:**
- Makefile: `--param case-values-threshold=5`. gcc's ARM64 default builds a jump table only for 11 or more cases, so the 10-case switch became a compare-and-branch tree with no indirect branch; the flag restores the x86 jump-table form. bench.c is unchanged.
