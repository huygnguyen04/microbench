# MIM2: eight independent load streams with two coalescing pairs

**Tests:** Like [MIM](../MIM/), each iteration loads eight ints 512 B apart from a 256 KB array, but two pairs of loads fall in the same cache line, so 8 loads touch 6 lines. It is meant to show memory-level parallelism and load coalescing (two loads sharing one line fill).

**OK means:** 8 independent loads in loop(), two same-line pairs as separate loads; >= 80% of loads miss L1D warm; cycles per iteration 0.70-0.85 of the same loop with 8 distinct lines.

**Original description:** 8 Streams independent Memory Access -- 2 coalescing ops per iteration

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, branch predictor scrubbed before each run; details in [results/MIM2.notes.md](../results/MIM2.notes.md)):
- Cold: 136 L1D load misses per ROI (of 16,384 loads; int_loads 16,391), 9.10 cycles/iteration; warm: 0 misses, 8.19 cycles/iteration (2,048 iterations).
- Limited by the 8-cycle serial add chain through t, not by memory: every load hits L1D.
- **Verdict: PROBLEM.** (the miss and coalescing conditions fail). arr is never written, so 15 of its 16 pages alias the kernel's shared zero page; with real pages (temporary copy) 98.6% of loads miss and the pairs show in cycles (12.5 vs 16.0). Use [MIM2_m1](../MIM2_m1/) for coalescing of L1D misses.

**Changes for the M1:**
- None in this directory. Left unfixed: the zero-page aliasing, and the 512 B spacing that makes the misses set conflicts on the M1.
- M1 version: [MIM2_m1](../MIM2_m1/) fixes both, with the same layout as [MIM_m1](../MIM_m1/) for a direct comparison.
