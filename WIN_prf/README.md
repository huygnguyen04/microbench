# WIN_prf: Physical register file size

**Tests:** As WIN_rob, with fillers that each write a new register: integer adds (add), FP adds (fadd), register moves (mov). The knee is about the number of physical registers available for renaming.

**OK means:** as WIN_rob: one memory latency per iteration with few fillers; instructions = 2N + 4; 2 L1D misses per iteration.

**Original description:** New benchmark (2026-12-09), not in the original suite. Out-of-order window: integer and FP physical registers.

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, branch predictor scrubbed before each run; the sweep is in [results/WIN_prf.sweep.md](../results/WIN_prf.sweep.md), details in [results/WIN_prf.notes.md](../results/WIN_prf.notes.md)):
- **Integer physical registers: about 350-380 for renaming; FP/SIMD: about 400-420.** Register moves use no new register (eliminated at rename); their knee, 576-640, is the reorder buffer.
- **Verdict: OK.** All three conditions pass.

**How to run:** `./run_m1.sh WIN_prf` (default point) and `./run_sweep_m1.sh WIN_prf` (every point in [sweep.txt](sweep.txt)). Parameters are environment variables, listed at the top of [bench.c](bench.c); the code is generated at run time (`jit_a64.h`) and disassembled into `results/WIN_prf.loop.s`.
