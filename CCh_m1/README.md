# CCh_m1: a branch on random data that never repeats

**Tests:** M1 version of [CCh](../CCh/). A loop branches on a random 0/1 byte and updates t in each arm, 131,072 times per pass, reading a fresh 128 KB stretch of a seeded random array, so no outcome is seen twice in a run. It tests the branch predictor on a branch it cannot learn, so mispredicts set the speed, and gives the mispredict penalty.

**OK means:** the data branch is a real `cbnz` in the ROI (2 branches/iteration, not csel); conditional mispredicts >= 0.45/iteration cold and warm; cycles >= 9/iteration (t chain + 0.45 x ~14-cycle penalty).

**Original description:** Random Control Flow -- Impossible to predict

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, branch predictor scrubbed before each run; details in [results/CCh_m1.notes.md](../results/CCh_m1.notes.md)):
- Cold: 10.35 cycles/iteration, 0.500 mispredicts/iteration; warm: 10.30 and 0.497 (CCh: 0.32 cold, 0.24 warm). All are conditional mispredicts (indirect and return: 0).
- Branch mispredicts limit the speed: the same code on a learned 0,1,0,1 pattern runs at 3.47 cycles/iteration, so each mispredict costs 13.8 cycles.
- **Verdict: OK.** The branch is now a fair coin to the M1's predictor, cold and warm; rereading the same 131K outcomes once (`-DNSEG=1`) would leave only 1.5% learned.

**Changes for the M1:**
- The outcomes come from one seeded 1 MB array (8 segments of 131,072 bytes, each exactly half ones, shuffled), written before the ROI; each pass reads its own segment once, so the cold pass and the warm counted pass both see outcomes never seen before. CCh reread one 16K pattern 8 times and the M1 partly learned it.
- `loop()`'s loops, branch, arms and the empty asm against csel are unchanged; `-DPREDICTABLE` (0,1,0,1,...) builds the control used for the penalty.
