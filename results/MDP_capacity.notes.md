## Benchmark
New benchmark. N distinct static store-load pairs in one loop body (N = 1 to 4,096), each store's address from two dependent L1D loads (~8 cycles late), each load's address ready. Each iteration uses the next of up to 64 slot sets (a ring), so a load aliases only its own iteration's store. The knee in warm violations per pair execution against N is the predictor's capacity.

## Expected (written before the formal sweep)
- Store-set predictors are typically 1-4K entries, but the smoke test showed thrashing already at 64 pairs, so a small table (tens of entries).
- Without the ring, short bodies make a load meet the previous iteration's unresolved store as well (smoke test: about 1 violation per iteration at N = 1); kept as the noring points.

## Design
Kernel B of mdp_kernel.h: per pair `ldr x7,[x2,#8j]; ldr x7,[x7]; add x7,x7,x9; str x0,[x7]; ldr x8,[x11,#8j]`, then 6 instructions of ring update and loop control. MB_ITERS = 65,536 / N (at least 4), so every point executes 65,536 pairs.

## Generated code
The code is generated at run time (jit_a64.h, encodings checked against objdump on the M1) and disassembled into results/MDP_capacity.loop.s (default point) and results/MDP_capacity.TAG.loop.s (each sweep point), after loop(), the C wrapper that calls it.

## Counters that matter
mem_order_violations per pair execution, cycles per pair execution; int_loads = 3 and int_stores = 1 per pair execution (default N = 32: 196,614 and 65,539), L1D misses (86 cold, 0 warm at N = 32).

## Expected vs measured
| Pairs N | Warm violations per pair exec | Warm cycles per pair | Cold violations per pair exec | Cold cycles per pair |
|---|---|---|---|---|
| 1-32 | 0 (<= 1 per ROI) | 2.25 (N=1) ... 1.23 | ~1 per pair per ROI (N = 32: 32) | 2.25 ... 1.25 |
| 36-44 | <= 0.00005 | 1.24-1.25 | ~1 per pair; N = 44: 59-1,023 per ROI | 1.27-1.49 |
| 48 | 0.00014 | 1.24 | 0.011 (runs 79-62,799 per ROI: bimodal) | 24.6 |
| **52** | **0.90** (runs 151-60,481) | 9.05 | 0.85 | 28.0 |
| 56-80 | 0.82-0.92 | 26-29 | 0.85-0.95 | 27.5-28.8 |
| 96-4,096 | 1.00 | 31.5-32.0 | 1.00 | 31.7-32.0 |
| no ring, N = 1 / 2 / 4 / 8 (warm) | 0.051 / 0.031 / 0.15 / 0 | 4.69 / 2.87 / 1.53 / 1.33 | | |

- **Capacity: between 48 and 52 store-load pairs.** Up to 48 pairs, the trained predictor prevents essentially every violation; at 52 it thrashes in most runs, and from 96 pairs every pair execution violates.
- **A violation costs about 31 cycles** here (32.0 cycles per pair at 1 violation per pair vs 1.24 trained).
- Learning N new pairs costs about one violation per pair (cold N = 32: 32 per ROI).
- Without the ring, short bodies keep violating even when trained (N = 1: 0.05 per pair, 4.7 cycles per pair vs 2.25): a load that meets two in-flight instances of the same store is not fully protected.

Measured 2026-12-09 on CPU 7 with run_m1.sh (scrub, priming run, medians of 5 runs; default point with all nine counter groups, sweep points with the groups in sweep.txt). Full sweep: results/MDP_capacity.sweep.md.

## Verdict
**OK.**
OK criterion: (1) N pairs of 5 instructions (int_loads = 3, int_stores = 1 per pair execution); (2) L1D load misses <= 1% of loads; (3) N <= 16 warm has <= 0.01 violations per pair execution.
- (1) pass: default N = 32: 340,005 instructions = 2,048 x (5 x 32 + 6) + 69; int_loads 196,614 = 3 x 65,536 + 6; int_stores 65,539.
- (2) pass: 86 of 196,614 cold (0.04%), 0 warm.
- (3) pass: 0 (at most 1 per ROI).
