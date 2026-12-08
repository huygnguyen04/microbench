# DP1d: data-parallel loop on doubles

**Tests:** `arrA[i] = arrA[i]*3.2 + arrB[i]` over two 8,096-element double arrays, 4 times, with no dependence between elements. It tests how many independent element updates the out-of-order core overlaps (throughput, not a latency chain); the 126.5 KB working set also sits at the edge of the 128 KB L1D.

**Original description:** Simple Data Parallel Loop - Double Arithmetic

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, branch predictor scrubbed before each run; details in [results/DP1d.notes.md](../results/DP1d.notes.md)):
- Cold: 1.54 cycles/element (IPC 5.85), 1,468 L1D load misses per ROI; warm: 1.33 cycles/element (IPC 6.76), 567 L1D misses.
- Limited by front-end/issue throughput (9 scalar instructions per element against an 8-wide front end, bound about 1.1 cycles); no FP latency shows.
- **Verdict: OK WITH NOTES.** The scalar loop shows the expected throughput-bound overlap of independent multiply-adds, but the working set sits at the L1D capacity edge, so about 142 L1D misses per pass remain even warm.

**Changes for the M1:** None. The directory's own `OPT=-O2` keeps the loop scalar (no NEON, and no `fmadd` under --std=c99); that was left as is.
