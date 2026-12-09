# MDP_train: How the memory dependence predictor learns one store-load pair

**Tests:** One store whose address waits for a chain of 8 multiplies, then a load of the same 8 bytes whose address is ready at once, 4,096 iterations. The code is generated at a fresh random address in every process (`jit_a64.h`), so every cold run starts with a predictor that has never seen it; warm runs the same code once first. The sweep over iterations counts the violations (event 0xc4) needed to learn the pair.

**OK means:** the generated loop has 1 store (address from the multiply chain) and 1 load (address ready) per iteration (results/MDP_train.loop.s); the no-alias control (alias0) has 0 violations; untrained cold runs with aliasing show at least 1 violation (the load really runs early); the 5 cold runs agree within 1 violation.

**Original description:** New benchmark (2026-12-09), not in the original suite. Memory dependence prediction, one store-load pair: violations to learn it, and what waiting costs.

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, branch predictor scrubbed before each run; the sweep is in [results/MDP_train.sweep.md](../results/MDP_train.sweep.md), details in [results/MDP_train.notes.md](../results/MDP_train.notes.md)):
- **One violation is enough to learn a pair:** cold runs (untrained code) show exactly 1 memory-order violation whether the ROI is 1 or 4,096 iterations; warm runs show 0.
- Waiting costs nothing when the load is off the critical path (24.0 cycles/iteration aliasing or not); on the critical path, a held-back aliasing load adds 9.3 cycles per iteration (it waits for the store's address).
- **Verdict: OK.** All four conditions pass.

**How to run:** `./run_m1.sh MDP_train` (default point) and `./run_sweep_m1.sh MDP_train` (every point in [sweep.txt](sweep.txt)). Parameters are environment variables, listed at the top of [bench.c](bench.c); the code is generated at run time (`jit_a64.h`) and disassembled into `results/MDP_train.loop.s`.
