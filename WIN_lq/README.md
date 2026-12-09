# WIN_lq: Load queue size

**Tests:** As WIN_rob, with N L1D-hit loads as fillers. The knee is the number of loads in flight.

**OK means:** one memory latency per iteration with few fillers; instructions = 2N + 4; L1D misses about 2 per iteration (the filler loads hit).

**Original description:** New benchmark (2026-12-09), not in the original suite. Out-of-order window: load queue capacity.

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, branch predictor scrubbed before each run; the sweep is in [results/WIN_lq.sweep.md](../results/WIN_lq.sweep.md), details in [results/WIN_lq.notes.md](../results/WIN_lq.notes.md)):
- **Load queue: about 130 loads** (knee between 128 and 136 filler loads).
- **Verdict: OK.** All three conditions pass.

**How to run:** `./run_m1.sh WIN_lq` (default point) and `./run_sweep_m1.sh WIN_lq` (every point in [sweep.txt](sweep.txt)). Parameters are environment variables, listed at the top of [bench.c](bench.c); the code is generated at run time (`jit_a64.h`) and disassembled into `results/WIN_lq.loop.s`.
