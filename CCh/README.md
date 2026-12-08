# CCh: a branch on random data

**Tests:** A loop branches on a random 0/1 byte (`randArr`, 16,384 entries, read 8 times) and updates t in each arm. It tests the branch predictor on a branch that should be impossible to predict, so mispredicts set the speed.

**Original description:** Random Control Flow -- Impossible to predict

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, branch predictor scrubbed before each run; details in [results/CCh.notes.md](../results/CCh.notes.md)):
- Cold: 7.32 cycles/iteration, 0.32 mispredicts/iteration; warm: 6.09 and 0.24 (a fair coin would be 0.5).
- Branch mispredicts limit the speed, about 16.8 cycles each; the M1 predictor partly learns the 16K pattern that repeats 8 times (first pass 0.50, later passes about 0.27).
- **Verdict: OK WITH NOTES.** After blocking gcc's if-conversion the loop is a real random branch limited by mispredicts, but "impossible to predict" holds only partly on the M1.

**Changes for the M1:**
- `__asm__ __volatile__("");` at the start of the `if(randArr[i])` arm, so gcc -O3 does not turn the branch into a branch-free `csel` (which left 10 mispredicts per ROI).
