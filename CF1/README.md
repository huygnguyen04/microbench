# CF1: calls to a function that contains a loop

**Tests:** A loop calls the non-inlined `func_loopy` 48 times; its own 16-step loop calls another non-inlined function, `loopy_helper`, every iteration (512 inner iterations per ROI). It tests call/return and taken-branch handling around short loops, instead of inlined code.

**OK means:** both functions are really called in the ROI (taken branches = 1,682, the count for 48 + 528 calls); func_loopy's loop runs as written (9,870 instructions); 0 return mispredicts and <= 0.05 mispredicts per inner iteration.

**Original description:** Inlining Test for functions containing loops.

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, branch predictor scrubbed before each run; details in [results/CF1.notes.md](../results/CF1.notes.md)):
- Cold: 4.87 cycles/inner iteration, 3.48 branches and 0.023 mispredicts (12 per ROI); warm: 4.71 cycles and 0.023 mispredicts (12 per ROI).
- The 4-cycle k dependency chain limits the speed; the predicted call/return pair adds under a cycle per iteration. All 560 returns are predicted (0 return mispredicts, cold and warm). The ROI is tiny (about 2,400-2,500 cycles), so single runs vary by up to 10% (cold runs 2,396-2,499 cycles), with an occasional outlier (one warm run of 3,216).
- **Verdict: OK.** The calls are real, well predicted and cost little beyond the k chain.

**Changes for the M1:** None.
