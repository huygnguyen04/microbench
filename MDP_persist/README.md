# MDP_persist: How long the predictor keeps what it learned

**Tests:** 16 always-aliasing pairs (MDP_capacity's kernel) at a fixed address. Before the ROI: train them (or not), then optionally run other pairs (flush), system calls, file reads or a sleep. Violations in the ROI: ~16 = forgotten, ~0 = kept. Also: does training carry over between processes at the same address?

**OK means:** the untrained reference (fresh code, no training) has a median of >= 12 violations; in-process training gives fewer than the untrained reference (the trained state is measurable); 9 runs per point, with the range given.

**Original description:** New benchmark (2026-12-09), not in the original suite. Memory dependence prediction: what erases trained state, and whether it survives between processes.

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, branch predictor scrubbed before each run; the sweep is in [results/MDP_persist.sweep.md](../results/MDP_persist.sweep.md), details in [results/MDP_persist.notes.md](../results/MDP_persist.notes.md)):
- **Nothing carries over between processes** (fixed code address untrained: 16 of 16 pairs violate, as with fresh code), with or without the branch predictor scrub; **a sleep of 1 ms or more erases everything**; up to 1,000 system calls do not; 10 file reads erase about a third; 32-1,024 other pairs evict about half.
- So, for code like this, cold runs start with an untrained memory dependence predictor and need no extra reset. An earlier observation (results/COUNTERS.md, different code) found carry-over between runs; the disagreement is not explained.
- **Verdict: OK.** All three conditions pass.

**How to run:** `./run_m1.sh MDP_persist` (default point) and `./run_sweep_m1.sh MDP_persist` (every point in [sweep.txt](sweep.txt)). Parameters are environment variables, listed at the top of [bench.c](bench.c); the code is generated at run time (`jit_a64.h`) and disassembled into `results/MDP_persist.loop.s`.
