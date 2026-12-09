# MI: eight independent load streams, all in L1D

**Tests:** The loop sums an 8 KB int array 32 times, eight elements per source iteration, so the loads are independent of each other and all hit in L1D. It stresses load parallelism from cache-resident data; gcc vectorizes it, so one iteration here is one trip of the vector loop (one 128-byte line, 4 `ldp q`).

**OK means:** loop() in the ROI loads every element, no load address depending on another load; <= 1% of loads miss L1D warm (cold: first touch only); <= 4 cycles per 8 loads (a dependent chain would take 24).

**Original description:** 8 Streams of independent memory access, all cache resident.

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, branch predictor scrubbed before each run; details in [results/MI.notes.md](../results/MI.notes.md)):
- Cold: 9.53 cycles/iteration, IPC 4.33, 319 L1D load misses per ROI; warm: 9.38, 4.40, 0 misses (2,048 iterations = 2.35 cycles per 8 loads warm).
- Limited by SIMD compute (the shuffles and the 5-add vector accumulator chain), not by the loads: 8,224 vector loads (simd_loads) is only 0.43 load instructions per cycle.
- **Verdict: OK WITH NOTES.** All three conditions pass, but because gcc vectorized it, its speed is set by a shuffle-and-add chain, so it gives no load-throughput number. Use [MI_m1](../MI_m1/) for the scalar load-port limit.

**Changes for the M1:**
- None. gcc's vectorization was kept, since every element is still loaded; a scalar build (-fno-tree-vectorize) was only measured as a throwaway variant (9.18 cycles per source iteration, bound by t's serial add chain).
- M1 version: [MI_m1](../MI_m1/) makes eight scalar `ldr` streams with one accumulator each, running at the three load ports.
