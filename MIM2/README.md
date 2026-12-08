# MIM2: eight independent load streams with two coalescing pairs

**Tests:** Like [MIM](../MIM/), each iteration loads eight ints 512 B apart from a 256 KB array, but two pairs of loads fall in the same cache line, so 8 loads touch 6 lines. It is meant to show memory-level parallelism and load coalescing (two loads sharing one line fill).

**Original description:** 8 Streams independent Memory Access -- 2 coalescing ops per iteration

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, branch predictor scrubbed before each run; details in [results/MIM2.notes.md](../results/MIM2.notes.md)):
- Cold: 137 L1D load misses per ROI (of 16,384 loads), 9.10 cycles/iteration; warm: 0 misses, 8.20 cycles/iteration (2,048 iterations).
- Limited by the 8-cycle serial add chain through t, not by memory: every load hits L1D.
- **Verdict: PROBLEM.** arr is never written, so 15 of its 16 pages alias the kernel's shared zero page and every load hits L1D; with real pages (temporary copy) 98.6% of loads miss and the coalescing pairs show in cycles (12.5 vs 16.0 cycles/iteration with 8 distinct lines).

**Changes for the M1:**
- None in this directory.
- Left unfixed here: the zero-page aliasing, and the 512 B spacing that makes the misses set conflicts on the M1. Both are fixed in [MIM2_m1](../MIM2_m1/).
