# DP1d_m1: data-parallel loop on doubles, L1D-resident (2 x 16 KB)

**Tests:** M1 version of [DP1d](../DP1d/). `arrA[i] = arrA[i]*3.2 + arrB[i]` over two 2,048-element double arrays, 16 times (32,768 element updates), with no dependence between elements. It tests how many independent element updates the out-of-order core overlaps, now with a 32 KB working set that is clearly L1D-resident.

**OK means:** (1) loop() inside the ROI does one independent double multiply and add per element, 2 FP loads and 1 FP store per element; (2) warm cycles per element <= 1.3 x the 9/8 front-end bound (<= 1.46), far below the 7-cycle fmul+fadd latency.

**Original description:** Simple Data Parallel Loop - Double Arithmetic

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, branch predictor scrubbed before each run; details in [results/DP1d_m1.notes.md](../results/DP1d_m1.notes.md)):
- Cold: 1.22 cycles/element (IPC 7.38), 860 L1D load misses per ROI (runs 403-1,148); warm: 1.144 cycles/element (IPC 7.87), 0 L1D load misses, 0 store misses, 0 writebacks. DP1d: 1.30 warm with 508 load and 381 store misses.
- Limited by front-end/issue throughput: 9 scalar instructions per element, within 2% of the 9/8 bound; no FP latency or cache cost shows.
- **Verdict: OK.** Both conditions pass, cold and warm; the loop is clearly L1D-resident and throughput-bound.

**Changes for the M1:**
- `ASIZE` 8096 -> 2048 and `ITERS` 4 -> 16: 32 KB instead of 126.5 KB, which sat at the 128 KB L1D's capacity edge (about 127 load misses per pass warm); about the same number of element updates.
- main() writes both arrays (memset to 0, the values they had) before ROI_BEGIN(), so arrB is not the kernel's shared zero page and no page faults land in the ROI; loop(), the arithmetic and `OPT=-O2` are unchanged.
