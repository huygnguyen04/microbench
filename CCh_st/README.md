# CCh_st: a random branch with a store in one arm

**Tests:** CCh's branch on a random 0/1 byte, but over only 256 entries (repeated 32 times), and the taken arm also stores `arr[i]=t`. It tests how unpredictable branches interact with stores on the wrong path.

**OK means:** a real `cbnz` with the `str` in its taken arm in the ROI; conditional mispredicts >= 0.45/iteration cold and warm; retired stores = 1 outcomes; a no-store control gives the store's share of the mispredict cost.

**Original description:** Impossible to predict control + interaction with stores

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, branch predictor scrubbed before each run; details in [results/CCh_st.notes.md](../results/CCh_st.notes.md)):
- Cold: 3.75 cycles/iteration, 0.027 mispredicts/iteration (225 per ROI); warm: 3.42 and 0.0011 (9 per ROI), against 0.5 by design.
- The M1 learns the 256-outcome pattern within about two passes, so the t dependency chain limits the speed; the 4,035 retired stores have 0-1 L1D store misses and 0 memory-order violations.
- **Verdict: PROBLEM.** The mispredict and no-store-control conditions fail: the branch is predicted after two passes, so the stores almost never sit on a wrong path: this is not "impossible to predict control + interaction with stores" on the M1. Use [CCh_st_m1](../CCh_st_m1/) for stores on mispredicted paths.

**Changes for the M1:**
- None to the code. gcc kept the data branch because it does not if-convert a conditional store, so the CCh asm fix was not needed.
- An M1 version, [CCh_st_m1](../CCh_st_m1/), reads outcomes that never repeat within a run, so the branch mispredicts 0.5 times per iteration.
