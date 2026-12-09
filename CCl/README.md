# CCl: a random branch between two large blocks

**Tests:** CCh's branch on a random 0/1 byte (256 entries, repeated 8 times), but each arm is a long chain of 9 dependent `t = 4t+3; t &= 0xFFF` steps. It tests whether a mispredict costs more when the blocks it throws away are large.

**OK means:** a real `cbnz` between the two 9-step blocks in the ROI (not csel); conditional mispredicts >= 0.45/iteration cold and warm; a learned-pattern control gives the penalty per mispredict (any size).

**Original description:** Impossible control with large basic blocks (potentially larger penalty)

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, branch predictor scrubbed before each run; details in [results/CCl.notes.md](../results/CCl.notes.md)):
- Cold: 18.91 cycles/iteration, 0.088 mispredicts/iteration (181 per ROI); warm: 18.93 and 0.004 (8 per ROI, all conditional), against 0.5 by design.
- The 18-19-cycle t chain limits the speed; the branch resolves long before the chain reaches it, so cold mispredicts cost nothing measurable (cold and warm cycles are equal).
- **Verdict: PROBLEM.** The mispredict condition fails: the M1 learns the short pattern within a few passes, so this measures the t chain, not impossible control with a larger penalty. Use [CCl_m1](../CCl_m1/) for the penalty of an unpredictable branch between large blocks.

**Changes for the M1:**
- `__asm__ __volatile__("");` at the start of the `if(randArr[i])` arm (the CCh fix), so gcc -O3 does not compute both blocks and pick one with `csel`.
- An M1 version, [CCl_m1](../CCl_m1/), reads outcomes that never repeat within a run, so the branch mispredicts 0.5 times per iteration.
