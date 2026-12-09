# DP1f: data-parallel loop on floats

**Tests:** `arrA[i] = arrA[i]*3.2f + arrB[i]` over two 8,192-element float arrays, 2 times, with no dependence between elements. It tests how many independent element updates the out-of-order core overlaps (throughput, not a latency chain); the 64 KB footprint fits the L1D comfortably.

**OK means:** (1) loop() inside the ROI does one independent float multiply and add per element, 2 FP loads and 1 FP store per element; (2) warm cycles per element <= 1.3 x the 9/8 front-end bound (<= 1.46), far below the 7-cycle fmul+fadd latency.

**Original description:** Simple Data Parallel Loop -- Float Arithmetic

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, branch predictor scrubbed before each run; details in [results/DP1f.notes.md](../results/DP1f.notes.md)):
- Cold: 1.34 cycles/element (IPC 6.73; runs 21,367-23,239 cycles), 779 L1D load misses per ROI (runs 659-1,225); warm: 1.14 cycles/element (IPC 7.88), 66 L1D load misses (runs 33-125) and 34 store misses (runs 16-50).
- Limited by front-end/issue throughput: 9 scalar instructions per element against an 8-wide front end, within 2% of that bound warm; no FP latency shows.
- **Verdict: OK WITH NOTES.** Both conditions pass, but arrB is never written, so part of it is the kernel's shared zero page, which leaves warm L1D misses a 64 KB footprint should not have (0-3.6% of the cycles). Use [DP1f_m1](../DP1f_m1/) for the same loop L1D-resident.

**Changes for the M1:**
- None. The directory's own `OPT=-O2` keeps the loop scalar (no NEON, and no `fmadd` under --std=c99); that was left as is.
- M1 version: [DP1f_m1](../DP1f_m1/) writes both arrays before the ROI, which removes the warm misses.
