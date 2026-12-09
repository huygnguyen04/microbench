# STLF_shape: Which store/load shapes forward

**Tests:** The STLF_lat chain with the load narrower, wider, offset, misaligned, crossing a line or a page, or covering two stores. Cycles per step minus the 8-byte case is the cost of each shape.

**OK means:** the s8l8 reference is within 0.3 cycles of STLF_lat's x mode; 0 L1D misses; the generated loop is 16 copies of the step.

**Original description:** New benchmark (2026-12-09), not in the original suite. Store-to-load forwarding: sizes, offsets and alignments that forward or stall.

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, branch predictor scrubbed before each run; the sweep is in [results/STLF_shape.sweep.md](../results/STLF_shape.sweep.md), details in [results/STLF_shape.notes.md](../results/STLF_shape.notes.md)):
- **Every shape forwards at the normal 4.4-5 cycles except a page crossing:** narrower or offset loads, a load wider than the store, two stores into one load, partial overlap and 64-byte line crossings all forward or merge.
- **A store/load pair crossing a 16 KB page costs 67 cycles per step.**
- **Verdict: OK.** All three conditions pass.

**How to run:** `./run_m1.sh STLF_shape` (default point) and `./run_sweep_m1.sh STLF_shape` (every point in [sweep.txt](sweep.txt)). Parameters are environment variables, listed at the top of [bench.c](bench.c); the code is generated at run time (`jit_a64.h`) and disassembled into `results/STLF_shape.loop.s`.
