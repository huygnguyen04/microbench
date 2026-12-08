# ED1: chain of dependent integer divisions

**Tests:** A loop of 4,096 iterations does `t1 = t1/(zero+1)`, so each 32-bit `sdiv` waits for the previous one. It measures the latency of the integer divider (here with divisor and dividend both 1).

**Original description:** Integer Execution -- Length 1 Dependency Chain per Iteration

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, branch predictor not scrubbed; details in [results/ED1.notes.md](../results/ED1.notes.md)):
- Cold: 7.01 cycles/iteration (IPC 0.57); warm: 7.01 cycles/iteration, identical (28,712 cycles in all 10 runs).
- Limited by the `sdiv` latency chain: 7 cycles for these operands; the 3 loop-control instructions overlap with it.
- **Verdict: OK.** A single chain of dependent divisions inside the ROI, measuring the Firestorm `sdiv` latency (for divisor 1) as intended.

**Changes for the M1:** None.
