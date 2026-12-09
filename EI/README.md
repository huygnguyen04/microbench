# EI: independent integer adds per iteration

**Tests:** A loop of 4,096 iterations adds i into 16 accumulators (`t_k += i`), all independent, so integer ALU throughput (not latency) should limit speed. gcc legally merges the 16 accumulators into 6 distinct sums, so the compiled loop has 6 adds plus loop control per iteration.

**OK means:** loop() in the ROI does 8 distinct scalar integer adds per iteration (no NEON, no merging); >= 5 integer ALU ops per cycle (6 ALUs); <= 0.01 mispredicts per iteration and 0 L1D misses.

**Original description:** Integer Execution -- 8 Independent computations per iteration

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, branch predictor scrubbed before each run; details in [results/EI.notes.md](../results/EI.notes.md)):
- Cold: 2.26 cycles/iteration (IPC 3.99); warm: 2.27 cycles/iteration (IPC 3.98).
- One taken branch per 9 instructions (taken_branches 4,100); 3.5 integer ALU operations per cycle, capped by the short loop body (EI_m1, with 38 instructions per taken branch, reaches 6.0), not by the 6 ALUs.
- **Verdict: PROBLEM.** Only 6 distinct adds per iteration (gcc merges the accumulators) and 3.5 ALU ops per cycle, so it does not measure integer throughput. Use [EI_m1](../EI_m1/) for 8 independent adds per iteration and the integer ALU throughput limit.

**Changes for the M1:** Makefile: `-fno-tree-vectorize`. gcc -O3 packed the adds into NEON `add v.4s` (1.21 cycles/iteration), which no longer tests scalar integer execution; bench.c is unchanged.
- [EI_m1](../EI_m1/) is the M1 version: 8 accumulators with distinct start values kept apart by an empty asm, unrolled 4 times (1.59 cycles/iteration, IPC 6.0).
