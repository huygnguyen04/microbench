# TLB_sweep: Data TLB reach and page walks

**Tests:** A pointer chase touching one line in each of P 16 KB pages (P = 16 to 16,384), in random page order, warm. Cycles and page walks per load against P show the L1 data TLB size, the L2 TLB size and the walk cost.

**OK means:** P = 16 runs at the L1D load latency (3.0 +- 0.2 cycles per load) with 0 walks; int_loads = 16,384 + ROI code; 0 walks for P <= 256.

**Original description:** New benchmark (2026-12-09), not in the original suite. Data TLB reach and page-walk latency.

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, branch predictor scrubbed before each run; the sweep is in [results/TLB_sweep.sweep.md](../results/TLB_sweep.sweep.md), details in [results/TLB_sweep.notes.md](../results/TLB_sweep.notes.md)):
- **L1 data TLB: 160-192 pages** (2.5-3 MB); an L2 TLB hit adds 6 cycles. **L2 TLB: about 3,072 pages** (48 MB); a page walk adds about 30 cycles.
- **Verdict: OK.** All three conditions pass.

**How to run:** `./run_m1.sh TLB_sweep` (default point) and `./run_sweep_m1.sh TLB_sweep` (every point in [sweep.txt](sweep.txt)). Parameters are environment variables, listed at the top of [bench.c](bench.c); the code is generated at run time (`jit_a64.h`) and disassembled into `results/TLB_sweep.loop.s`.
