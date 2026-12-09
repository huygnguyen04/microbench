# CCe: a data branch on alternating data

**Tests:** The same loop as CCh (branch on `randArr[i]`, t updated in each arm), but the array alternates 0,1,0,1. It tests that the branch predictor learns a simple alternating pattern so the branch costs nothing.

**OK means:** the data branch is a real `cbnz` in the ROI (2 branches/iteration, not csel); mispredicts <= 0.01/iteration cold and warm; cycles/iteration no more than the branch-free csel build (5.06).

**Original description:** Easy to predict Control Flow (alternating branches)

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, branch predictor scrubbed before each run; details in [results/CCe.notes.md](../results/CCe.notes.md)):
- Cold: 3.49 cycles/iteration, 0.006 mispredicts/iteration (49 per ROI); warm: 3.47 and 0.004 (36 per ROI, all conditional: the 32 inner-loop exits plus a few).
- Speed is limited by the t dependency chain; the alternating branch is never mispredicted, and it beats the branch-free csel version (5.06 cycles/iteration).
- **Verdict: OK.** With gcc's if-conversion blocked (see Changes), the alternating branch is in the loop and is never mispredicted.

**Changes for the M1:**
- `__asm__ __volatile__("");` at the start of the `if(randArr[i])` arm (the CCh fix), so gcc does not turn the branch into a branch-free `csel`.
