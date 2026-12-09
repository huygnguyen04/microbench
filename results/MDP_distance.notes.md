## Benchmark
New benchmark. A store with a late address (32 multiplies, ~96 cycles), then K-1 stores to other lines, then a load of the first store's address: the load aliases the store K stores back (K = 1 to 64). The jitter variant adds one store every other iteration (a predictable branch), so the distance alternates K and K+1 while the instructions stay the same.

## Expected (written before the formal sweep)
- A store-set predictor names the store instruction: learning once is enough at any K and with jitter. A distance-based predictor would keep violating with jitter. The window (store queue ~100) may limit large K.

## Design
Kernel C of mdp_kernel.h. 2,048 iterations.

## Generated code
The code is generated at run time (jit_a64.h, encodings checked against objdump on the M1) and disassembled into results/MDP_distance.loop.s (default point) and results/MDP_distance.TAG.loop.s (each sweep point), after loop(), the C wrapper that calls it.

## Counters that matter
mem_order_violations, cycles per iteration (must stay >= 96: the chain), int_stores = K per iteration (default K = 8: 16,387 = 8 x 2,048 + 3).

## Expected vs measured
| K (stores back) | Cold violations per ROI | Warm | Cycles per iteration |
|---|---|---|---|
| 1, 2, 4, 8, 12, 16, 24, 32, 48, 64 | 1 | 0 | 96.0-96.1 |
| the same with jitter (K and K+1 alternate) | 1 | 0 | 96.0-96.1 |

- **The predictor tracks the store instruction, not the distance:** one violation to learn, at every distance up to 64 stores, and alternating distances change nothing.
- No limit within 64 stores back (all inside the ~96-cycle window of the late store).

Measured 2026-12-09 on CPU 7 with run_m1.sh (scrub, priming run, medians of 5 runs; default point with all nine counter groups, sweep points with the groups in sweep.txt). Full sweep: results/MDP_distance.sweep.md.

## Verdict
**OK.**
OK criterion: (1) int_stores = K per iteration (+0.5 with jitter); (2) untrained K = 1 shows >= 1 violation; (3) cycles per iteration >= 96 at every K; (4) 0 L1D load misses.
- (1) pass: 16,387 at K = 8 (8 x 2,048 + 3).
- (2) pass: 1 in all 5 cold runs.
- (3) pass: 96.0-96.1.
- (4) pass: 0 cold and warm (default point).
