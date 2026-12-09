# DPTd_m1: data-parallel loop of sin() calls on real arguments (double array)

**Tests:** M1 version of [DPTd](../DPTd/). `arrB[i] = sin(arrA[i])` over a 128-element double array of seeded values uniform in [-pi, pi), 16 times, with no dependence between elements. It tests how well independent library calls that really compute a sine overlap (glibc's polynomial, table and range-reduction paths, not the sin(0.0) fast path).

**OK means:** loop() in the ROI calls sin() once per element (2,048 independent calls); >= 60 instructions per call inside sin (a real sine; the early return is 35); warm cycles/element <= 1.5 x instructions/8; 0 warm L1D misses.

**Original description:** Simple Data Parallel Loop -- double sin() computation

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, branch predictor scrubbed before each run; details in [results/DPTd_m1.notes.md](../results/DPTd_m1.notes.md)):
- 91.2 instructions/element (85.2 inside sin, against 35 for sin(0.0) in DPTd); paths: 35 `do_sin`, 63 `do_cos`, 30 range-reduction calls of the 128; 7.91 FP loads per call inside sin (0 on DPTd's path).
- Warm: 12.58 cycles/element (IPC 7.26), 10 mispredicts per ROI; cold: 14.43 cycles/element, 167 mispredicts (all conditional) until the predictor learns the repeating 128-input pattern. DPTd measured 7.20.
- **Verdict: OK.** All four conditions pass cold and warm: independent sin() calls that really compute overlap near the front-end limit.

**Changes for the M1:**
- main() fills arrA with 128 seeded values uniform in [-pi, pi) before ROI_BEGIN() (the original's all-zero arrA sent every call down sin(0.0)'s 35-instruction fast path); loop() writes `arrB[i]` (unused in DPTd) instead of `arrA[i]`, so neither later passes nor the warm-up pass feed sin its own output.
- `ASIZE`, `ITERS` and the build flags are unchanged.
