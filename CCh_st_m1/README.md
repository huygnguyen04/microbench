# CCh_st_m1: a never-repeating random branch with a store in one arm

**Tests:** M1 version of [CCh_st](../CCh_st/). CCh's branch on a random 0/1 byte, 8,192 times per pass, and the taken arm also stores `arr[i]=t`; the outcomes come from a fresh stretch of a seeded random array, so no outcome repeats in a run. It tests how unpredictable branches interact with stores on the wrong path.

**OK means:** a real `cbnz` with the `str` in its taken arm in the ROI; conditional mispredicts >= 0.45/iteration cold and warm; retired stores = 1 outcomes; a no-store control gives the store's share of the mispredict cost.

**Original description:** Impossible to predict control + interaction with stores

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, branch predictor scrubbed before each run; details in [results/CCh_st_m1.notes.md](../results/CCh_st_m1.notes.md)):
- Cold: 10.53 cycles/iteration, 0.506 mispredicts/iteration; warm: 10.44 and 0.502 (CCh_st: 0.027 cold, 0.0011 warm). 4,100 retired stores, 0-4 L1D store misses, 0 memory-order violations.
- Mispredicts limit the speed: 14.2 cycles each with the store, 14.1 with it removed (`-DNOSTORE`), against a learned 0,1,0,1 control at 3.4 cycles/iteration.
- **Verdict: OK.** All four conditions pass cold and warm. The store now sits on mispredicted paths about 2,000 times per ROI; on the M1 that interaction costs nothing measurable.

**Changes for the M1:**
- The outcomes come from one seeded 64 KB array (8 segments of 8,192 bytes, each exactly half ones, shuffled), written before the ROI; each pass reads its own segment once. CCh_st reread one 256-outcome pattern 32 times and the M1 learned it within two passes.
- `arr` is written (memset to 0) before the ROI, so the first store does not take a page fault inside it; the loop, the branch and the store `arr[i]=t` are unchanged; `-DPREDICTABLE` and `-DNOSTORE` build the controls.
