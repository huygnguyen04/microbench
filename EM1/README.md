# EM1: one integer multiply chain

**Tests:** Each iteration squares one integer (t1 = t1*t1), so every multiply waits for the previous one. It measures the latency of the integer multiplier.

**OK means:** loop() in the ROI has one `mul` per iteration reading the previous result; cycles/iteration = `mul` latency (3) +-5%; <= 0.01 mispredicts/iteration, 0 L1D misses.

**Original description:** Integer Execution -- Length 1 Dependency Chain each loop (with multiplies)

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, branch predictor scrubbed before each run; details in [results/EM1.notes.md](../results/EM1.notes.md)):
- Cold: 3.01 cycles/iteration, IPC 1.33; warm: 3.02 and 1.33 (4,096 iterations; 1 mispredict cold, 9 warm).
- Limited by the 3-cycle latency of a 32-bit `mul`; the loop control overlaps with it, and the loop touches no memory (int_loads 4, int_stores 3: the ROI's own code).
- **Verdict: OK.** All three conditions pass cold and warm: a single chain of 4,096 dependent multiplies inside the ROI, running at the Firestorm `mul` latency.

**Changes for the M1:** None.
