# WIN_sq: Store queue size

**Tests:** As WIN_rob, with N L1D-hit stores as fillers. The knee is the number of stores in flight.

**OK means:** one memory latency per iteration with few fillers; instructions = 2N + 4; 2 L1D load misses per iteration.

**Original description:** New benchmark (2026-12-09), not in the original suite. Out-of-order window: store queue capacity.

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, branch predictor scrubbed before each run; the sweep is in [results/WIN_sq.sweep.md](../results/WIN_sq.sweep.md), details in [results/WIN_sq.notes.md](../results/WIN_sq.notes.md)):
- **Store queue: about 105-110 stores** (knee between 104 and 112).
- **Verdict: OK.** All three conditions pass.

**How to run:** `./run_m1.sh WIN_sq` (default point) and `./run_sweep_m1.sh WIN_sq` (every point in [sweep.txt](sweep.txt)). Parameters are environment variables, listed at the top of [bench.c](bench.c); the code is generated at run time (`jit_a64.h`) and disassembled into `results/WIN_sq.loop.s`.
