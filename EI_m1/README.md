# EI_m1: eight independent integer adds per iteration

**Tests:** M1 version of [EI](../EI/). Each iteration adds i into 8 accumulators with different start values (`t_k += i`), 8 independent 1-cycle add chains; an empty asm after every iteration keeps gcc from merging, combining or vectorizing them, and the loop is unrolled 4 times so the branch is a small part of the work. It measures how many independent integer adds the core completes per cycle.

**OK means:** loop() in the ROI does 8 distinct scalar integer adds per iteration (no NEON, no merging); >= 5 integer ALU ops per cycle (6 ALUs); <= 0.01 mispredicts per iteration and 0 L1D misses.

**Original description:** Integer Execution -- 8 Independent computations per iteration

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, branch predictor scrubbed before each run; details in [results/EI_m1.notes.md](../results/EI_m1.notes.md)):
- Warm: 1.590 cycles/iteration, IPC 5.98; cold: 1.757 and 5.41, a slow-mode median (cold runs 6,493-7,257 cycles, about 11% bimodal; the fast cold runs are 1.585-1.589) (4,096 iterations; EI: 2.26 and 3.99). One taken branch per 38 instructions (taken_branches 1,028).
- 5.03 accumulator adds per cycle, 5.8 integer ALU operations per cycle (warm) counting the index adds and compare: the M1's 6 integer ALUs are the limit.
- **Verdict: OK.** All conditions pass cold and warm (the 1 cold L1D miss is from the ROI code, not loop(), which has no loads); the cold median is a slow-mode run, so quote cold with its range; EI's IPC 4 came from its short loop body, not the ALUs.

**Changes for the M1:**
- 8 accumulators with 8 different start values instead of 16 with repeated ones (which gcc merged into 6), and an empty `__asm__("" : "+r"(t1), ..., "+r"(t8))` after each iteration (no instruction), so gcc cannot merge them or sum several iterations' adds into one.
- The loop body is unrolled 4 times by hand (1,024 passes of 4 iterations, 32 adds per taken branch); `-fno-tree-vectorize` kept from EI.
