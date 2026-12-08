# CCe: a data branch on alternating data

**Tests:** The same loop as CCh (branch on `randArr[i]`, t updated in each arm), but the array alternates 0,1,0,1. It tests that the branch predictor learns a simple alternating pattern so the branch costs nothing.

**Original description:** Easy to predict Control Flow (alternating branches)

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, no predictor scrub; details in [results/CCe.notes.md](../results/CCe.notes.md)):
- Cold: 3.48 cycles/iteration, 0.004 mispredicts/iteration (33 per ROI, all inner-loop exits); warm: 3.48 and 0.004.
- Speed is limited by the t dependency chain; the alternating branch is never mispredicted, and it beats the branch-free csel version (5.06 cycles/iteration).
- **Verdict: OK WITH NOTES.** gcc -O3 turned the branch into csel, so the CCh no-instruction asm was needed to keep it; with it the branch is never mispredicted.

**Changes for the M1:**
- `__asm__ __volatile__("");` at the start of the `if(randArr[i])` arm (the CCh fix), so gcc does not turn the branch into a branch-free `csel`.
