# DPT_m1: data-parallel loop of sin() calls on real arguments (float array)

**Tests:** M1 version of [DPT](../DPT/). `arrB[i] = sin(arrA[i])` over a 1,024-element float array of seeded values uniform in [-pi, pi), 4 times, with no dependence between elements. It tests how well independent library calls that really compute a sine overlap (glibc's polynomial, table and range-reduction paths, not the sin(0.0) fast path).

**OK means:** loop() in the ROI calls sin() once per element (4,096 independent calls); >= 60 instructions per call inside sin (a real sine; the early return is 35); warm cycles/element <= 1.5 x instructions/8; 0 warm L1D misses.

**Original description:** Simple Data Parallel Loop -- sin() computation

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, branch predictor scrubbed before each run; details in [results/DPT_m1.notes.md](../results/DPT_m1.notes.md)):
- 93.6 instructions/element (84.6 inside sin, against 35 for sin(0.0) in DPT); paths: 27.7% `do_sin`, 50.8% `do_cos`, 21.5% range reduction; 7.86 FP loads per call inside sin (0 on DPT's path).
- Warm: 13.38 cycles/element (IPC 6.99), 80 mispredicts per ROI; cold: 21.37 cycles/element, 1,183 mispredicts (0.29 per call, all conditional: the path depends on the random input). DPT measured 7.06.
- **Verdict: OK.** All four conditions pass warm (cold is slower, as expected, until the predictor learns the input pattern); warm may still improve with more warm-up passes.

**Changes for the M1:**
- main() fills arrA with 1,024 seeded values uniform in [-pi, pi) before ROI_BEGIN() (the original's all-zero arrA sent every call down sin(0.0)'s 35-instruction fast path); loop() writes `arrB[i]` (unused in DPT) instead of `arrA[i]`, so neither later passes nor the warm-up pass feed sin its own output.
- `ASIZE`, `ITERS`, the float arrays (still the double `sin()`, with `fcvt` around it) and the build flags are unchanged.
