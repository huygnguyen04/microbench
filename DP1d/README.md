# DP1d: data-parallel loop on doubles

**Tests:** `arrA[i] = arrA[i]*3.2 + arrB[i]` over two 8,096-element double arrays, 4 times, with no dependence between elements. It tests how many independent element updates the out-of-order core overlaps (throughput, not a latency chain); the 126.5 KB working set also sits at the edge of the 128 KB L1D.

**OK means:** (1) loop() inside the ROI does one independent double multiply and add per element, 2 FP loads and 1 FP store per element; (2) warm cycles per element <= 1.3 x the 9/8 front-end bound (<= 1.46), far below the 7-cycle fmul+fadd latency.

**Original description:** Simple Data Parallel Loop - Double Arithmetic

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, branch predictor scrubbed before each run; details in [results/DP1d.notes.md](../results/DP1d.notes.md)):
- Cold: 1.53 cycles/element (IPC 5.90; runs 46,766-50,966 cycles), 1,728 L1D load misses per ROI (runs 1,468-2,328); warm: 1.30 cycles/element (IPC 6.95; runs 41,064-44,218), 508 L1D load misses and 381 store misses.
- Limited by front-end/issue throughput (9 scalar instructions per element against an 8-wide front end, bound about 1.1 cycles); no FP latency shows. The warm misses cost about 0.15 cycles per element (DP1d_m1 runs 1.144).
- **Verdict: OK WITH NOTES.** Both conditions pass, but the working set sits at the L1D capacity edge, so about 127 load and 95 store misses per pass remain even warm, and cycles vary by about +-4%. Use [DP1d_m1](../DP1d_m1/) for the same loop L1D-resident.

**Changes for the M1:**
- None. The directory's own `OPT=-O2` keeps the loop scalar (no NEON, and no `fmadd` under --std=c99); that was left as is.
- M1 version: [DP1d_m1](../DP1d_m1/) runs the same loop on 2 x 16 KB, clearly L1D-resident.
