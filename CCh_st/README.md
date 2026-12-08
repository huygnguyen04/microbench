# CCh_st: a random branch with a store in one arm

**Tests:** CCh's branch on a random 0/1 byte, but over only 256 entries (repeated 32 times), and the taken arm also stores `arr[i]=t`. It tests how unpredictable branches interact with stores on the wrong path.

**Original description:** Impossible to predict control + interaction with stores

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, branch predictor scrubbed before each run; details in [results/CCh_st.notes.md](../results/CCh_st.notes.md)):
- Cold: 3.75 cycles/iteration, 0.026 mispredicts/iteration (216 per ROI); warm: 3.42 and 0.0012 (10 per ROI), against 0.5 by design.
- The M1 learns the 256-outcome pattern within about two passes, so the t dependency chain limits the speed; the stores add nothing visible.
- **Verdict: OK WITH NOTES.** The branch and the conditional store are in the loop and the numbers are clean, but the branch is predicted after two passes, so it is not "impossible to predict control + interaction with stores" on the M1.

**Changes for the M1:** None. gcc kept the data branch because it does not if-convert a conditional store, so the CCh asm fix was not needed.
