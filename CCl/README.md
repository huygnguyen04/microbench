# CCl: a random branch between two large blocks

**Tests:** CCh's branch on a random 0/1 byte (256 entries, repeated 8 times), but each arm is a long chain of 9 dependent `t = 4t+3; t &= 0xFFF` steps. It tests whether a mispredict costs more when the blocks it throws away are large.

**Original description:** Impossible control with large basic blocks (potentially larger penalty)

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, branch predictor scrubbed before each run; details in [results/CCl.notes.md](../results/CCl.notes.md)):
- Cold: 18.92 cycles/iteration, 0.09 mispredicts/iteration (185 per ROI); warm: 18.92 and 0.004 (8 per ROI), against 0.5 by design.
- The 18-19-cycle t chain limits the speed; the branch resolves long before the chain reaches it, so cold mispredicts cost nothing measurable (cold and warm cycles are equal).
- **Verdict: OK WITH NOTES.** With gcc's if-conversion blocked the branch is in the loop, but the M1 learns the short pattern and hides the mispredict penalty, so this measures the t chain, not a larger penalty.

**Changes for the M1:**
- `__asm__ __volatile__("");` at the start of the `if(randArr[i])` arm (the CCh fix), so gcc -O3 does not compute both blocks and pick one with `csel`.
