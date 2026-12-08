# MI: eight independent load streams, all in L1D

**Tests:** The loop sums an 8 KB int array 32 times, eight elements per source iteration, so the loads are independent of each other and all hit in L1D. It stresses load parallelism from cache-resident data; gcc vectorizes it, so one iteration here is one trip of the vector loop (one 128-byte line, 4 `ldp q`).

**Original description:** 8 Streams of independent memory access, all cache resident.

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs; details in [results/MI.notes.md](../results/MI.notes.md)):
- Cold: 9.50 cycles/iteration, IPC 4.34, 291 L1D load misses per ROI; warm: 9.37, 4.40, 0 misses (2,048 iterations).
- Limited by SIMD compute (the shuffles and the 5-add vector accumulator chain), not by the loads.
- **Verdict: OK WITH NOTES.** The streams stay L1D-resident and the loop runs at the SIMD compute limit, but because gcc vectorized it, it measures 16-byte loads behind a shuffle-and-add chain rather than eight scalar load streams.

**Changes for the M1:**
- None. gcc's vectorization was kept, since every element is still loaded; a scalar build (-fno-tree-vectorize) was only measured as a throwaway variant (9.18 cycles per source iteration, bound by t's serial add chain).
