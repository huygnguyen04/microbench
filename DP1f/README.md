# DP1f: data-parallel loop on floats

**Tests:** `arrA[i] = arrA[i]*3.2f + arrB[i]` over two 8,192-element float arrays, 2 times, with no dependence between elements. It tests how many independent element updates the out-of-order core overlaps (throughput, not a latency chain); the 64 KB footprint fits the L1D comfortably.

**Original description:** Simple Data Parallel Loop -- Float Arithmetic

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, branch predictor not scrubbed; details in [results/DP1f.notes.md](../results/DP1f.notes.md)):
- Cold: 1.33 cycles/element (IPC 6.77), 661 L1D load misses per ROI; warm: 1.19 cycles/element (IPC 7.55), 96 L1D misses.
- Limited by front-end/issue throughput: 9 scalar instructions per element against an 8-wide front end, within 6% of that bound warm; no FP latency shows.
- **Verdict: OK WITH NOTES.** It shows the expected throughput-bound overlap, but as scalar ILP rather than SIMD, and about 96 L1D misses per ROI remain warm although the footprint fits.

**Changes for the M1:** None. The directory's own `OPT=-O2` keeps the loop scalar (no NEON, and no `fmadd` under --std=c99); that was left as is.
