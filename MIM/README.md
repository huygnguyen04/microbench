# MIM: eight independent load streams that should miss L1D

**Tests:** Each iteration loads eight ints 512 B apart from a 256 KB array (larger than L1D) and adds them into one sum, so the loads should miss but not depend on each other. It is the out-of-cache sibling of [MI](../MI/) and is meant to show memory-level parallelism (overlapping misses).

**OK means:** 8 loads per iteration in loop() with no address depending on another load; >= 80% of loads miss L1D warm; <= 4.5 cycles per miss (>= 4 in flight); lines spread over all L1D sets.

**Original description:** 8 Streams independent memory access, no conflicts

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, branch predictor scrubbed before each run; details in [results/MIM.notes.md](../results/MIM.notes.md)):
- Cold: 196 L1D load misses per ROI (of 16,384 loads; int_loads 16,391), 9.77 cycles/iteration; warm: 1 miss, 8.76 cycles/iteration (2,048 iterations).
- Limited by the 8-cycle serial add chain through t, not by memory: the loads almost never miss.
- **Verdict: PROBLEM.** (the miss, overlap and no-conflict conditions fail). arr is never written, so 15 of its 17 pages alias the kernel's shared zero page; with real pages (temporary copy) 99.6% of loads miss and overlap at 2 cycles per miss, but as set conflicts. Use [MIM_m1](../MIM_m1/) for overlapping L1D misses served by L2.

**Changes for the M1:**
- None in this directory. Left unfixed: the zero-page aliasing, and the 512 B spacing that puts 16 lines in every 4th 8-way set (set conflicts despite "no conflicts").
- M1 version: [MIM_m1](../MIM_m1/) fixes both (written 1.25 MB array, 640 B spacing over all 128 sets).
