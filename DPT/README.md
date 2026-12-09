# DPT: data-parallel loop of sin() calls (float array)

**Tests:** `arrA[i] = sin(arrA[i])` over a 1,024-element float array, 4 times, with no dependence between elements. It tests how well independent library calls overlap; because arrA is all-zero .bss, every call takes glibc's tiny-argument fast path for sin(0.0), so in practice it measures call overhead plus sin's argument checks.

**OK means:** loop() in the ROI calls sin() once per element (4,096 independent calls); >= 60 instructions per call inside sin (a real sine; the early return is 35); warm cycles/element <= 1.5 x instructions/8; 0 warm L1D misses.

**Original description:** Simple Data Parallel Loop -- sin() computation

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, branch predictor scrubbed before each run; details in [results/DPT.notes.md](../results/DPT.notes.md)):
- Cold: 7.12 cycles/element, 44.0 instructions/element (IPC 6.18), 17 mispredicts per ROI; warm: 7.06 cycles/element (IPC 6.24), 7 mispredicts.
- Per element: 35 instructions inside sin, 5.00 taken branches, 6 integer loads and 2 integer stores (sin's canary and frame), 1 FP load and store.
- **Verdict: PROBLEM.** The calls overlap as intended, but the all-zero input sends every call down sin's 35-instruction early return, so no sine is computed (fails the >= 60 condition). Use [DPT_m1](../DPT_m1/) for sin() on real arguments.

**Changes for the M1:** None; the all-zero input (uninitialized .bss) was left unfixed here.
- [DPT_m1](../DPT_m1/) is the M1 version: seeded inputs in [-pi, pi) and an out-of-place store, so every call computes a real sine (93.6 instructions/element).
