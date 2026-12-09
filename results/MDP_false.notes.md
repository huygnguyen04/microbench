## Benchmark
New benchmark. Does the M1 hold back a load that does not alias (a false dependence)? The MDP_train pair with the loaded value feeding the next iteration's chain (MB_CP=1), so a held-back load lengthens every iteration. The store goes to the next line.

## Expected (written before the formal sweep)
- If the core waits for every older store with an unknown address, late1 is ~4-5 cycles per iteration slower than late0. A predictor-based core: no difference unless trained.
- After training the pair to alias (MB_TRAIN), the load may be held back for a while once aliasing stops (MDP_rate suggests only for a couple of executions).

## Design
Kernel A with MB_CP=1. Points: late1 (store address late, never aliasing, untrained), late0 (store address ready), train (4,096 aliasing iterations run uncounted just before the ROI, with the counters already opened: opening them in between erased the training in early tests), train_it16/it64 vs untrained_it16/it64 (short ROIs right after training), alias1 (aliasing: the load must wait and is forwarded), alias1_late0.

## Generated code
The code is generated at run time (jit_a64.h, encodings checked against objdump on the M1) and disassembled into results/MDP_false.loop.s (default point) and results/MDP_false.TAG.loop.s (each sweep point), after loop(), the C wrapper that calls it.

## Counters that matter
cycles per iteration, mem_order_violations.

## Expected vs measured
| Point | Cycles/iter (cold) | Violations |
|---|---|---|
| late1: late store address, never aliases | 25.3 (runs 25.33-25.34) | 0 |
| late0: store address ready | 25.0 (runs 25.02-25.04) | 0 |
| trained, then 4,096 non-aliasing iterations | 25.4 | 0 |
| trained, then 16 / 64 iterations | 37.8 / 28.3 | 0 |
| untrained, 16 / 64 iterations | 31.6 / 26.5 | 0 |
| alias1: aliasing, store address late | 34.6 | 1 per ROI cold |
| alias1_late0: aliasing, store address ready | 25.0 | 1 per ROI cold |

- **No false dependence:** an untrained, never-aliasing load is not held back. late1 is 0.3 cycles per iteration slower than late0 (outside the run spread, but 1/30th of a real wait, 9.6 cycles: alias1 - late0).
- **Right after training,** the first non-aliasing iterations are held back: about 100 extra cycles in all (16 iterations: (37.8 - 31.6) x 16 = 99; 64 iterations: 115), then nothing (25.4 over 4,096 iterations). This is the cost of a trained-but-now-wrong prediction, and it fits MDP_rate's fast forgetting.

Measured 2026-12-09 on CPU 7 with run_m1.sh (scrub, priming run, medians of 5 runs; default point with all nine counter groups, sweep points with the groups in sweep.txt). Full sweep: results/MDP_false.sweep.md.

## Verdict
**OK.**
OK criterion: (1) the load is on the critical path: alias1 >= 2 cycles per iteration slower than late0; (2) 0 violations at every non-aliasing point; (3) differences called real only if larger than the run-to-run spread.
- (1) pass: 34.6 vs 25.0, +9.6.
- (2) pass: 0 everywhere.
- (3) pass: late1 vs late0 differ by 0.3 cycles per iteration with run ranges 103,755-103,811 and 102,490-102,557 cycles (no overlap); the trained/untrained short-ROI differences (+6.2 and +1.8 cycles per iteration) are far outside their spreads.
