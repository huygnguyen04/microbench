# STLF_lat: Store-to-load forwarding latency

**Tests:** A dependency chain through memory: store x5, load it back into x5, 16 steps per iteration. Cycles per step = forwarding latency, for 8/16/32/64-bit, FP 64 and 128-bit, stack-pointer addressing, and the integer-to-FP path; controls: add (1 cycle), L1D pointer chase, GPR<->FP move round trip.

**OK means:** the add control is 1.00 +- 0.02 cycles per step and the chase control 3.0 +- 0.1 (the L1D load-to-use latency); 0 L1D misses; the generated loop is 16 copies of the step (results/STLF_lat.loop.s).

**Original description:** New benchmark (2026-12-09), not in the original suite. Store-to-load forwarding latency.

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, branch predictor scrubbed before each run; the sweep is in [results/STLF_lat.sweep.md](../results/STLF_lat.sweep.md), details in [results/STLF_lat.notes.md](../results/STLF_lat.notes.md)):
- **Integer store-to-load forwarding: at most 5 cycles** (4.4-5.0 per step depending on the run), 2 more than an L1D hit (3.0); widths and stack-pointer addressing make no difference. **FP/SIMD: exactly 5 cycles.**
- GPR to FP and back (fmov): 10 cycles.
- **Verdict: OK.** All three conditions pass (cold L1D misses are the suite-wide cold effect).

**How to run:** `./run_m1.sh STLF_lat` (default point) and `./run_sweep_m1.sh STLF_lat` (every point in [sweep.txt](sweep.txt)). Parameters are environment variables, listed at the top of [bench.c](bench.c); the code is generated at run time (`jit_a64.h`) and disassembled into `results/STLF_lat.loop.s`.
