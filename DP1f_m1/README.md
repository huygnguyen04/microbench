# DP1f_m1: data-parallel loop on floats, both arrays on real pages

**Tests:** M1 version of [DP1f](../DP1f/). `arrA[i] = arrA[i]*3.2f + arrB[i]` over two 8,192-element float arrays, 2 times, with no dependence between elements. It tests how many independent element updates the out-of-order core overlaps, with the 64 KB footprint now L1D-resident warm.

**OK means:** (1) loop() inside the ROI does one independent float multiply and add per element, 2 FP loads and 1 FP store per element; (2) warm cycles per element <= 1.3 x the 9/8 front-end bound (<= 1.46), far below the 7-cycle fmul+fadd latency.

**Original description:** Simple Data Parallel Loop -- Float Arithmetic

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, branch predictor scrubbed before each run; details in [results/DP1f_m1.notes.md](../results/DP1f_m1.notes.md)):
- Cold: 1.19 cycles/element (IPC 7.57; runs 19,343-20,911 cycles), 539 L1D load misses per ROI; warm: 1.146 cycles/element (IPC 7.86), 0 L1D load misses (runs 0-64), 0 store misses, 0 writebacks. DP1f as shipped: 66 load and 34 store misses warm in the same re-measurement.
- Cause of DP1f's warm misses: arrB is never written, so part of it is the shared zero page; page placement and set conflicts are not the cause. Why the zero page evicts lines is not determined.
- **Verdict: OK.** Both conditions pass, cold and warm: limited by front-end throughput (within 2% of the 9/8 bound), with the 64 KB footprint L1D-resident.

**Changes for the M1:**
- main() writes both arrays (memset to 0, the values they had) before ROI_BEGIN(); in DP1f, arrB is never written, so part of it is the kernel's shared zero page, which alone left dozens of warm L1D misses. loop(), `ASIZE`, `ITERS` and `OPT=-O2` are unchanged.
