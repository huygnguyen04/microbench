## Benchmark
New benchmark. The MDP_train pair, but the store hits the load's address only every k-th iteration (MB_EVERY) or with probability p (MB_RATE, fixed seed), 16,384 iterations; otherwise it writes the next line. Tells whether a learned dependence lasts or is forgotten when the pair stops aliasing.

## Expected (written before the formal sweep)
- Two textbook policies: "sticky" (once trained, the load waits until a periodic reset: violations ~1-2 whatever the rate) or "confidence that decays" (violations grow as aliasing gets rarer). The smoke test at p = 0.01 already showed about one violation per aliasing iteration, i.e. the second kind with fast decay.
- Each violation should cost about a pipeline flush, ~15-30 cycles, where it is not hidden by the 24-cycle chain.

## Design
Kernel A (mdp_kernel.h), MB_CP=0, MB_CHAIN=8. The per-iteration offset table (0 = alias, 64 = next line) is built before the ROI. Sweep: every k = 1, 2, 3, 4, 5, 6, 8, 16, 64, 256, 1,024; p = 0 to 1; and k = 3 with chains of 2, 4, 16 and 32 multiplies (does the time between aliasing events matter, or their count?). Aliasing iterations for the random points (same generator, computed offline): p = 0.001: 12, 0.01: 168, 0.1: 1,685, 0.5: 8,343, 0.9: 14,728.

## Generated code
The code is generated at run time (jit_a64.h, encodings checked against objdump on the M1) and disassembled into results/MDP_rate.loop.s (default point) and results/MDP_rate.TAG.loop.s (each sweep point), after loop(), the C wrapper that calls it.

## Counters that matter
mem_order_violations, cycles; int_loads 32,774 and int_stores 16,387 at 16,384 iterations, as generated.

## Expected vs measured
| Aliasing pattern | Violations per aliasing iteration (cold = warm) | Cycles/iter |
|---|---|---|
| every iteration, every 2nd | ~0 (1 per ROI at most) | 24.0 |
| every 3rd | 0.50 | 24.0 |
| every 4th, 5th, 6th, 8th | 1.00 | 24.0 |
| every 16th / 64th / 256th / 1,024th | 1.00 | 25.8 / 24.4 / 24.1 / 24.0 |
| random p = 0.9 / 0.5 / 0.1 / 0.01 / 0.001 | 0.00 / 0.21 / 0.82 / 0.99 / 1.00 | 24.0 / 24.4 / 25.1 / 24.3 / 24.0 |
| every 3rd, chain 2 / 4 / 16 / 32 | 0.44 / 0.71 / 0.67 / 0.50 | 6.9 / 12.2 / 48.0 / 96.0 |

- **The predictor forgets a pair almost at once.** A dependence survives one non-aliasing execution of the load (every 2nd: no violations) but usually not two (every 3rd: half the aliasing iterations violate) and never three (every 4th or rarer: every aliasing iteration violates). Random aliasing behaves the same way: at p = 0.9 it stays trained; at p = 0.1, 82% of aliasing iterations violate.
- The k = 3 points with different chain lengths do not follow time (44%, 71%, 67%, 50% for 6, 12, 48 and 96 cycles per iteration), so the forgetting is not a simple timer; its exact rule is not determined.
- Cost: isolated violations (every 16th or rarer) cost **about 26-29 cycles each** (every 16th: (25.8 - 24.0) x 16 = 29). Violations every 3rd to 8th iteration cost nothing measurable (24.0, runs 393,343-393,461 cycles at every 8th); why the flush is hidden there is not determined.
- Cold equals warm at every point: nothing is carried from the warm-up pass.

Measured 2026-12-09 on CPU 7 with run_m1.sh (scrub, priming run, medians of 5 runs; default point with all nine counter groups, sweep points with the groups in sweep.txt). Full sweep: results/MDP_rate.sweep.md.

## Verdict
**OK.**
OK criterion: (1) the generated code is the MDP_train loop; (2) violations never exceed aliasing iterations; (3) every 1 warm has <= 1 violation; (4) cold and warm agree within 5% where nothing is learned across passes.
- (1) pass: results/MDP_rate.loop.s matches MDP_train's loop.
- (2) pass: e.g. every 4th: 4,096 of 4,096; p = 0.01: 167 of 168; p = 0.1: 1,386 of 1,685.
- (3) pass: 0.
- (4) pass: identical violation counts cold and warm at every point; cycles within 0.3%.
