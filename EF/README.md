# EF: 8 independent floating-point multiplies per iteration

**Tests:** A loop of 4,096 iterations does 8 independent single-precision multiplies (`t_k *= c_k`), each its own chain of one 4-cycle FMUL per iteration. With only 8 chains it is limited by FMUL latency (2 FMULs per cycle), not by the 4 FP pipes.

**Original description:** Floating-point Execution -- 8 Independent instructions per Iteration

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, branch predictor not scrubbed; details in [results/EF.notes.md](../results/EF.notes.md)):
- Cold: 4.10 cycles/iteration (IPC 2.45); warm: 4.04 cycles/iteration (IPC 2.48).
- Limited by FMUL latency (4 cycles) with all 8 chains overlapped; subnormal inputs show no visible cost.
- **Verdict: OK.** gcc -O2 kept 8 independent scalar FMULs per iteration and the M1 runs them at one FMUL latency per iteration, as expected.

**Changes for the M1:** None. gcc 16.2 -O2 kept the loop scalar, so the `-fno-tree-vectorize` fix used in EI was not needed.
