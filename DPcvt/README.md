# DPcvt: data-parallel loop with float/double conversion

**Tests:** `arrA[i] = arrA[i]*3.2` over a 1,024-element float array, 4 times; 3.2 is a double literal, so each element is widened to double, multiplied and narrowed back (`fcvt`, `fmul`, `fcvt`). Elements are independent, so it tests whether the core overlaps the 10-cycle conversion chain inside each element (conversion throughput, not latency).

**Original description:** Simple Data Parallel Loop -- Simple Data PArallel Loop Float/Double Conversion

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, branch predictor scrubbed before each run; details in [results/DPcvt.notes.md](../results/DPcvt.notes.md)):
- Cold: 1.30 cycles/element (IPC 6.94); warm: 1.20 cycles/element (IPC 7.54), about the same as DP1f.
- Limited by front-end/issue throughput (9 scalar instructions per element, within 6% of the 8-wide bound); the conversion chain is fully hidden.
- **Verdict: OK.** The conversions are fully overlapped across independent elements, as a data-parallel loop should be (scalar ILP, not SIMD).

**Changes for the M1:** None. The directory's own `OPT=-O2` keeps the loop scalar (no NEON); that was left as is.
