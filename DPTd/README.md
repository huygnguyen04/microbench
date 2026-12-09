# DPTd: data-parallel loop of sin() calls (double array)

**Tests:** `arrA[i] = sin(arrA[i])` over a 128-element double array, 16 times, with no dependence between elements (the double-precision sibling of [DPT](../DPT/)). It tests how well independent library calls overlap; because arrA is all-zero .bss, every call takes glibc's tiny-argument fast path for sin(0.0), so in practice it measures call overhead plus sin's argument checks.

**OK means:** loop() in the ROI calls sin() once per element (2,048 independent calls); >= 60 instructions per call inside sin (a real sine; the early return is 35); warm cycles/element <= 1.5 x instructions/8; 0 warm L1D misses.

**Original description:** Simple Data Parallel Loop -- double sin() computation

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, branch predictor scrubbed before each run; details in [results/DPTd.notes.md](../results/DPTd.notes.md)):
- Cold: 7.32 cycles/element, 41.1 instructions/element (IPC 5.61), 33 mispredicts per ROI; warm: 7.20 cycles/element (IPC 5.71), 19 mispredicts.
- Limited by the call overhead (5.00 taken branches, 6 integer loads and 2 integer stores per element, the same as DPT; not instruction count), plus one mispredicted exit per each of the 16 short inner passes.
- **Verdict: PROBLEM.** The calls overlap as intended, but the all-zero input sends every call down sin's 35-instruction early return, so no sine is computed (fails the >= 60 condition). Use [DPTd_m1](../DPTd_m1/) for double sin() on real arguments.

**Changes for the M1:** None; the all-zero input (uninitialized .bss) was left unfixed here.
- [DPTd_m1](../DPTd_m1/) is the M1 version: seeded inputs in [-pi, pi) and an out-of-place store, so every call computes a real sine (91.2 instructions/element).
