# MDP_capacity: How many store-load pairs the predictor holds

**Tests:** N distinct static store-load pairs in one loop body (N = 1 to 4,096), each store's address from two dependent L1D loads, each load's address ready. Each iteration uses the next of up to 64 slot sets, so a load aliases only the store of its own iteration. Warm: violations per pair execution against N; the knee is the predictor's capacity.

**OK means:** the generated body has N pairs of 5 instructions (int_loads = 3 and int_stores = 1 per pair execution, +ROI code); L1D load misses <= 1% of loads; N <= 16 warm has <= 0.01 violations per pair execution (this kernel can be learned).

**Original description:** New benchmark (2026-12-09), not in the original suite. Memory dependence prediction: capacity (number of store-load pairs remembered).

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, branch predictor scrubbed before each run; the sweep is in [results/MDP_capacity.sweep.md](../results/MDP_capacity.sweep.md), details in [results/MDP_capacity.notes.md](../results/MDP_capacity.notes.md)):
- **Capacity: 48-52 store-load pairs.** Up to 48 pairs the trained predictor prevents essentially every violation; at 52 it thrashes; from 96 pairs every pair execution violates.
- A violation costs about 31 cycles (32.0 cycles per pair at 1 violation per pair vs 1.24 trained). Learning costs about one violation per pair.
- **Verdict: OK.** All three conditions pass.

**How to run:** `./run_m1.sh MDP_capacity` (default point) and `./run_sweep_m1.sh MDP_capacity` (every point in [sweep.txt](sweep.txt)). Parameters are environment variables, listed at the top of [bench.c](bench.c); the code is generated at run time (`jit_a64.h`) and disassembled into `results/MDP_capacity.loop.s`.
