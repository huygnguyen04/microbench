# MDP_rate: The predictor when a pair aliases only sometimes

**Tests:** The MDP_train pair, but the store hits the load's address only every k-th iteration (MB_EVERY) or with probability p (MB_RATE), 16,384 iterations; otherwise it writes the next line. Shows whether one violation makes the load wait for good or whether the predictor forgets.

**OK means:** the generated code is the MDP_train loop; violations never exceed the number of aliasing iterations; every1 (always aliasing) warm has <= 1 violation (the pair can be learned); cold and warm agree within 5% where nothing is learned across passes.

**Original description:** New benchmark (2026-12-09), not in the original suite. Memory dependence prediction when a pair aliases only sometimes: does the predictor forget?

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, branch predictor scrubbed before each run; the sweep is in [results/MDP_rate.sweep.md](../results/MDP_rate.sweep.md), details in [results/MDP_rate.notes.md](../results/MDP_rate.notes.md)):
- **The predictor forgets almost at once:** aliasing every 2nd execution: no violations; every 3rd: half the aliasing executions violate; every 4th or rarer: all of them. Random aliasing at p = 0.9: ~0 violations; p = 0.1: 82% of aliasing executions violate.
- An isolated violation costs about 26-29 cycles; frequent ones (every 3rd-8th iteration) cost nothing measurable here (not explained).
- **Verdict: OK.** All four conditions pass.

**How to run:** `./run_m1.sh MDP_rate` (default point) and `./run_sweep_m1.sh MDP_rate` (every point in [sweep.txt](sweep.txt)). Parameters are environment variables, listed at the top of [bench.c](bench.c); the code is generated at run time (`jit_a64.h`) and disassembled into `results/MDP_rate.loop.s`.
