# EX_lat: Instruction latencies

**Tests:** For each of 20 operations (integer, multiply, divide, FP, SIMD, conversions, register moves, L1D load), 48 dependent instances per loop iteration; cycles per instance = latency. Values are kept constant (x * 1, x / 1, + 0).

**OK means:** the add control is 1.00 +- 0.02 cycles and the ldr control 3.0 +- 0.1 (as in STLF_lat); instructions per iteration as generated (48, or 96 for the two-instruction round trips).

**Original description:** New benchmark (2026-12-09), not in the original suite. Execution latency table.

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, branch predictor scrubbed before each run; the sweep is in [results/EX_lat.sweep.md](../results/EX_lat.sweep.md), details in [results/EX_lat.notes.md](../results/EX_lat.notes.md)):
- add/eor/csel 1, mul/madd 3, sdiv/udiv 7, ldr 3, fadd 3, fmul/fmadd 4, fdiv 10, fsqrt 13, vector add 2, vector mul/fadd 3, vector fmla 4, fmov round trip 10, int-FP conversion round trip 16 cycles.
- **Verdict: OK.** Both conditions pass.

**How to run:** `./run_m1.sh EX_lat` (default point) and `./run_sweep_m1.sh EX_lat` (every point in [sweep.txt](sweep.txt)). Parameters are environment variables, listed at the top of [bench.c](bench.c); the code is generated at run time (`jit_a64.h`) and disassembled into `results/EX_lat.loop.s`.
