# MDP_distance: Does the predictor track the store or the distance to it?

**Tests:** A store with a late address (32 multiplies, ~96 cycles), then K-1 stores to other lines, then a load of the first store's address (K = 1 to 64). The jitter variant adds one store every other iteration, so the distance alternates K and K+1 with the same instructions.

**OK means:** int_stores = K per iteration (+0.5 with jitter); untrained K=1 shows at least 1 violation; cycles per iteration >= 96 at every K (the store address stays late); 0 L1D load misses.

**Original description:** New benchmark (2026-12-09), not in the original suite. Memory dependence prediction: store distance vs store identity.

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, branch predictor scrubbed before each run; the sweep is in [results/MDP_distance.sweep.md](../results/MDP_distance.sweep.md), details in [results/MDP_distance.notes.md](../results/MDP_distance.notes.md)):
- **The predictor tracks the store instruction, not its distance:** 1 violation cold, 0 warm, for a store 1 to 64 stores back, also when the distance alternates between K and K+1.
- **Verdict: OK.** All four conditions pass.

**How to run:** `./run_m1.sh MDP_distance` (default point) and `./run_sweep_m1.sh MDP_distance` (every point in [sweep.txt](sweep.txt)). Parameters are environment variables, listed at the top of [bench.c](bench.c); the code is generated at run time (`jit_a64.h`) and disassembled into `results/MDP_distance.loop.s`.
