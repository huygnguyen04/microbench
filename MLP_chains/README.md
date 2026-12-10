# MLP_chains: Memory-level parallelism (misses in flight)

**Tests:** K independent pointer chases (K = 1 to 28) over a 128 MB buffer of 64-byte nodes in pseudo-random order, on 32 MB huge pages. Cycles per load fall as 1/K while the misses overlap; the curve shows how many misses the core keeps in flight. Also with a 4 MB (L2-resident) buffer.

**OK means:** >= 0.95 L1D misses per load in the 128 MB runs; page walks <= 1% of loads (huge pages took effect); cycles per load fall from K=1 to K=2.

**Original description:** New benchmark (2026-12-09), not in the original suite. Memory-level parallelism: outstanding misses.

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, branch predictor scrubbed before each run; the sweep is in [results/MLP_chains.sweep.md](../results/MLP_chains.sweep.md), details in [results/MLP_chains.notes.md](../results/MLP_chains.notes.md)):
- **DRAM latency 320 cycles (~100 ns); L2 hit 18.4 cycles.** At least 16 DRAM misses overlap with 28 chains, and the curve is still falling, so the core's limit is above what 28 registers can show. From L2: about 9 misses in flight, saturating at one L1D miss filled every 2 cycles (the ML2_BW_*_m1 ceiling).
- Use cold runs (a warm-up pass leaves the nodes in L2).
- **Verdict: OK.** All three conditions pass.

**How to run:** `./run_m1.sh MLP_chains` (default point) and `./run_sweep_m1.sh MLP_chains` (every point in [sweep.txt](sweep.txt)). Parameters are environment variables, listed at the top of [bench.c](bench.c); the code is generated at run time (`jit_a64.h`) and disassembled into `results/MLP_chains.loop.s`.
