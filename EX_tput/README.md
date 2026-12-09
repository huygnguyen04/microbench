# EX_tput: Instruction throughput

**Tests:** The EX_lat operations on 20 (integer) or 24 (FP/SIMD) independent chains: instructions per cycle = how many units execute each one.

**OK means:** instructions per iteration as generated; for every operation, cycles per instruction <= its EX_lat latency (the chains are really independent), and < 1 for the pipelined single-cycle and 3-cycle operations.

**Original description:** New benchmark (2026-12-09), not in the original suite. Execution throughput table (units per operation).

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, branch predictor scrubbed before each run; the sweep is in [results/EX_tput.sweep.md](../results/EX_tput.sweep.md), details in [results/EX_tput.notes.md](../results/EX_tput.notes.md)):
- Per cycle: add 5.65 (6 ALUs), csel 2.8, mul 2, **madd 1**, divides 0.5, FP and vector add/mul/fma 3.85 (4 pipes), fdiv 1, fsqrt 0.5.
- **Verdict: OK WITH NOTES.** One condition as written (< 1 cycle per instruction for 3-cycle operations) fails for madd, because the M1 has one madd unit; the chains are independent (1.00 vs a 3-cycle latency).

**How to run:** `./run_m1.sh EX_tput` (default point) and `./run_sweep_m1.sh EX_tput` (every point in [sweep.txt](sweep.txt)). Parameters are environment variables, listed at the top of [bench.c](bench.c); the code is generated at run time (`jit_a64.h`) and disassembled into `results/EX_tput.loop.s`.
