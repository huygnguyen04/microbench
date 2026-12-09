# WIN_rob: Reorder buffer size

**Tests:** Two independent DRAM misses separated by N nops (also N adds), per iteration. While the window holds N nops plus a miss, the two misses overlap (about one memory latency per iteration); past the window size they serialize (about two). The N where the time jumps is the window size (win_kernel.h).

**OK means:** an iteration with few fillers takes about one memory latency (<= 1.3x MLP_chains K=1); instructions per iteration = 2N + 4; L1D misses = 2 per iteration.

**Original description:** New benchmark (2026-12-09), not in the original suite. Out-of-order window: reorder buffer capacity.

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, branch predictor scrubbed before each run; the sweep is in [results/WIN_rob.sweep.md](../results/WIN_rob.sweep.md), details in [results/WIN_rob.notes.md](../results/WIN_rob.notes.md)):
- **Nops do not fill the window:** up to 3,968 nops there is no knee, only the front-end limit (8 per cycle). The reorder buffer size comes from WIN_prf's register moves: **about 600-640 instructions**.
- **Verdict: OK WITH NOTES.** All conditions pass, but nops (the default filler) cannot show the ROB on the M1.

**How to run:** `./run_m1.sh WIN_rob` (default point) and `./run_sweep_m1.sh WIN_rob` (every point in [sweep.txt](sweep.txt)). Parameters are environment variables, listed at the top of [bench.c](bench.c); the code is generated at run time (`jit_a64.h`) and disassembled into `results/WIN_rob.loop.s`.
