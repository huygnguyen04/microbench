# MIM: eight independent load streams that should miss L1D

**Tests:** Each iteration loads eight ints 512 B apart from a 256 KB array (larger than L1D) and adds them into one sum, so the loads should miss but not depend on each other. It is the out-of-cache sibling of [MI](../MI/) and is meant to show memory-level parallelism (overlapping misses).

**Original description:** 8 Streams independent memory access, no conflicts

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, branch predictor scrubbed before each run; details in [results/MIM.notes.md](../results/MIM.notes.md)):
- Cold: 209 L1D load misses per ROI (of 16,384 loads), 9.78 cycles/iteration; warm: 1 miss, 8.71 cycles/iteration (2,048 iterations).
- Limited by the 8-cycle serial add chain through t, not by memory: the loads almost never miss.
- **Verdict: PROBLEM.** arr is never written, so 15 of its 17 pages alias the kernel's shared zero page and the ROI makes ~209 misses cold and 0-3 warm instead of ~16K; with real pages (temporary copy) 99.6% of loads miss and overlap at 2 cycles per miss.

**Changes for the M1:**
- None in this directory.
- Left unfixed here: the zero-page aliasing, and on the M1 the 512 B spacing puts 16 lines in every 4th 8-way set, so the misses would be set conflicts despite "no conflicts". Both are fixed in [MIM_m1](../MIM_m1/).
