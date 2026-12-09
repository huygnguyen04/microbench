# MDP_false: Does a load wait when it does not have to?

**Tests:** The MDP_train pair with the loaded value feeding the next iteration's multiply chain, so any wait shows in cycles. The store goes to another line (never aliases). Compared: late store address vs ready store address, untrained vs trained just before the ROI (MB_TRAIN), and the aliasing case (forwarded).

**OK means:** the load is on the critical path: the aliasing point (alias1) is at least 2 cycles per iteration slower than late0; 0 violations at every non-aliasing point; differences between points are larger than the run-to-run spread before they are called real.

**Original description:** New benchmark (2026-12-09), not in the original suite. Memory dependence prediction: false dependences (a load held back although it does not alias).

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, branch predictor scrubbed before each run; the sweep is in [results/MDP_false.sweep.md](../results/MDP_false.sweep.md), details in [results/MDP_false.notes.md](../results/MDP_false.notes.md)):
- **No false dependences:** an untrained load that never aliases is not held back (25.3 vs 25.0 cycles/iteration with the store address ready; a real wait costs 9.6).
- Right after the pair was trained to alias, the first non-aliasing iterations lose about 100 cycles in total, then nothing.
- **Verdict: OK.** All three conditions pass.

**How to run:** `./run_m1.sh MDP_false` (default point) and `./run_sweep_m1.sh MDP_false` (every point in [sweep.txt](sweep.txt)). Parameters are environment variables, listed at the top of [bench.c](bench.c); the code is generated at run time (`jit_a64.h`) and disassembled into `results/MDP_false.loop.s`.
