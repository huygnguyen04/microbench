# DPcvt: data-parallel loop with float/double conversion

**Tests:** `arrA[i] = arrA[i]*3.2` over a 1,024-element float array, 4 times; 3.2 is a double literal, so each element is widened to double, multiplied and narrowed back (`fcvt`, `fmul`, `fcvt`). Elements are independent, so it tests whether the core overlaps the 10-cycle conversion chain inside each element (conversion throughput, not latency).

**OK means:** (1) loop() inside the ROI converts each independent element float -> double -> float, 1 FP load and 1 FP store per element; (2) warm cycles per element <= 1.3 x the 9/8 front-end bound (<= 1.46), far below the ~10-cycle conversion chain.

**Original description:** Simple Data Parallel Loop -- Simple Data PArallel Loop Float/Double Conversion

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, branch predictor scrubbed before each run; details in [results/DPcvt.notes.md](../results/DPcvt.notes.md)):
- Cold: 1.32 cycles/element (IPC 6.84), 187 L1D load and 154 store misses (arrA's 32 lines, counted several times each; these cold counts vary run to run); warm: 1.20 cycles/element (IPC 7.52), 0 misses, about the same as DP1f.
- Limited by front-end/issue throughput (9 scalar instructions per element, within 7% of the 8-wide bound); the conversion chain is fully hidden.
- **Verdict: OK.** Both conditions pass, cold and warm: the conversions are fully overlapped across independent elements (scalar ILP, not SIMD).

**Changes for the M1:** None. The directory's own `OPT=-O2` keeps the loop scalar (no NEON); that was left as is.
