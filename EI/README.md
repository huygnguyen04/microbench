# EI: independent integer adds per iteration

**Tests:** A loop of 4,096 iterations adds i into 16 accumulators (`t_k += i`), all independent, so integer ALU throughput (not latency) should limit speed. gcc legally merges the 16 accumulators into 6 distinct sums, so the compiled loop has 6 adds plus loop control per iteration.

**Original description:** Integer Execution -- 8 Independent computations per iteration

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, branch predictor not scrubbed; details in [results/EI.notes.md](../results/EI.notes.md)):
- Cold: 2.26 cycles/iteration (IPC 3.99); warm: 2.26 cycles/iteration (IPC 3.99).
- Limited by some throughput cap at about 4-4.7 instructions per cycle (ALU issue, rename or fetch around the taken branch; not determined from these counters), not the ~6 expected.
- **Verdict: OK WITH NOTES.** A scalar loop of independent adds measuring integer throughput, but with 6 merged accumulators (not 8) and about 4 IPC rather than ~6.

**Changes for the M1:**
- Makefile: `-fno-tree-vectorize`. gcc -O3 packed the adds into NEON `add v.4s` (1.21 cycles/iteration), which no longer tests scalar integer execution; bench.c is unchanged.
