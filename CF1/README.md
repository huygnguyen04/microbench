# CF1: calls to a function that contains a loop

**Tests:** A loop calls the non-inlined `func_loopy` 48 times; its own 16-step loop calls another non-inlined function, `loopy_helper`, every iteration (512 inner iterations per ROI). It tests call/return and taken-branch handling around short loops, instead of inlined code.

**Original description:** Inlining Test for functions containing loops.

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, branch predictor scrubbed before each run; details in [results/CF1.notes.md](../results/CF1.notes.md)):
- Cold: 4.76 cycles/inner iteration, 3.48 branches and 0.021 mispredicts (11 per ROI); warm: 4.80 cycles and 0.018 mispredicts (9 per ROI).
- The 4-cycle k dependency chain limits the speed; the predicted call/return pair adds under a cycle per iteration. The ROI is tiny (about 2,450 cycles), so cycle counts are noisy.
- **Verdict: OK.** The calls are real, well predicted and cost little beyond the k chain.

**Changes for the M1:** None.
