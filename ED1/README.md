# ED1: chain of dependent integer divisions

**Tests:** A loop of 4,096 iterations does `t1 = t1/(zero+1)`, so each 32-bit `sdiv` waits for the previous one. It measures the latency of the integer divider (here with divisor and dividend both 1).

**OK means:** loop() in the ROI has one `sdiv` per iteration reading the previous result; cycles/iteration = `sdiv` latency (7) +-5%; <= 0.01 mispredicts/iteration, 0 L1D misses.

**Original description:** Integer Execution -- Length 1 Dependency Chain per Iteration

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, branch predictor scrubbed before each run; details in [results/ED1.notes.md](../results/ED1.notes.md)):
- Cold: 7.02 cycles/iteration (IPC 0.57); warm: 7.01 cycles/iteration (28,740 and 28,724 cycles per ROI).
- Limited by the `sdiv` latency chain: 7 cycles for these operands; the 3 loop-control instructions overlap with it. The loop does no memory access (int_loads 4, int_stores 3: the ROI's own code).
- **Verdict: OK.** All three conditions pass cold and warm: a single chain of dependent divisions inside the ROI, measuring the Firestorm `sdiv` latency (for divisor 1).

**Changes for the M1:** None.
