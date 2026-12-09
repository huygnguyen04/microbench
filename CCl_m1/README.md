# CCl_m1: a never-repeating random branch between two large blocks

**Tests:** M1 version of [CCl](../CCl/). CCh's branch on a random 0/1 byte, 2,048 times per pass, with each arm a chain of 9 dependent `t = 4t+3; t &= 0xFFF` steps; the outcomes come from a fresh stretch of a seeded random array, so no outcome repeats in a run. It tests whether a mispredict costs more when the blocks it throws away are large.

**OK means:** a real `cbnz` between the two 9-step blocks in the ROI (not csel); conditional mispredicts >= 0.45/iteration cold and warm; a learned-pattern control gives the penalty per mispredict (any size).

**Original description:** Impossible control with large basic blocks (potentially larger penalty)

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, branch predictor scrubbed before each run; details in [results/CCl_m1.notes.md](../results/CCl_m1.notes.md)):
- Cold: 18.85 cycles/iteration, 0.514 mispredicts/iteration; warm: 18.85 and 0.500 (CCl: 0.088 cold, 0.004 warm). All are conditional mispredicts (indirect and return: 0).
- The t chain limits the speed: a learned 0,1,0,1 control also runs at 18.93, so a mispredict costs -0.16 cycles (none). The branch resolves long before the chain reaches it; making it wait for t (`-DDEPENDENT`) exposes 15.4 cycles per mispredict, about CCh_m1's 13.8.
- **Verdict: OK.** The branch is now unpredictable, and the answer to "potentially larger penalty" on the M1 is no: the large blocks hide the penalty.

**Changes for the M1:**
- The outcomes come from one seeded 16 KB array (8 segments of 2,048 bytes, each exactly half ones, shuffled), written before the ROI; each pass reads its own segment once. CCl reread one 256-outcome pattern 8 times and the M1 learned it within a few passes.
- The two large blocks and the empty asm against csel are unchanged; `-DPREDICTABLE` and `-DDEPENDENT` build the controls that show where the penalty goes.
