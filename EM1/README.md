# EM1: one integer multiply chain

**Tests:** Each iteration squares one integer (t1 = t1*t1), so every multiply waits for the previous one. It measures the latency of the integer multiplier.

**Original description:** Integer Execution -- Length 1 Dependency Chain each loop (with multiplies)

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs; details in [results/EM1.notes.md](../results/EM1.notes.md)):
- Cold: 3.01 cycles/iteration, IPC 1.33; warm: 3.01 and 1.33 (4,096 iterations, 1 mispredict per run).
- Limited by the 3-cycle latency of a 32-bit `mul`; the loop control overlaps with it.
- **Verdict: OK.** The loop is a single chain of 4,096 dependent multiplies inside the ROI and runs at the Firestorm `mul` latency, cold and warm.

**Changes for the M1:** None.
