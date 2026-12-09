## Benchmark
New benchmark. Store-to-load forwarding latency: a dependency chain through memory (store x5, load it back into x5), 16 steps per loop iteration, 16,384 steps per ROI, for each data width, FP/SIMD registers, stack-pointer addressing and the integer-to-FP path. Controls: add (1 cycle), L1D pointer chase, GPR-FP move round trip.

## Expected (written before the formal sweep)
- Public M1 figures put forwarding at about 4-5 cycles and the L1D load-to-use latency at 3 (our MD: 3.0 cycles per node). FP/SIMD forwarding probably a cycle more.

## Design
Per step: `str x5,[x1]` then `ldr x5,[x1]` (or the width/register variant), 16 per iteration, then `subs`/`b.ne`. The chain is the data: each load returns what the previous store wrote.

## Generated code
The code is generated at run time (jit_a64.h, encodings checked against objdump on the M1) and disassembled into results/STLF_lat.loop.s (default point) and results/STLF_lat.TAG.loop.s (each sweep point), after loop(), the C wrapper that calls it.

## Counters that matter
cycles per step (= cycles / 16,384), L1D load misses (0 warm), instructions (2.13 per step = 2 + loop overhead).

## Expected vs measured
| Mode | Cycles per step, warm (range of 5 runs) | Cold |
|---|---|---|
| add (control) | 1.00 | 1.01 |
| chase (L1D load-to-use) | 3.00-3.13 (median 3.01) | 3.01 |
| x / w / h / b (64/32/16/8-bit) | 4.42-5.00 (medians 4.59-4.67) | 4.36-4.85 |
| sp (stack-pointer address) | 4.42-5.01 | 4.44-4.60 |
| d / q (FP 64-bit, 128-bit) | **5.01** | 5.02 |
| xd (str x, ldr d, fmov x<-d) | 10.6-11.0 | 10.5-10.7 |
| fmovrt (fmov d<-x, fmov x<-d) | 10.0 | 10.0 |

- **Integer forwarding: at most 5 cycles, 4.4-5.0 per step depending on the run** (2 cycles slower than an L1D hit); width and stack-pointer addressing make no difference. Why some runs average below 5 is not determined (no run is ever above 5.0).
- **FP/SIMD forwarding: exactly 5 cycles.**
- A GPR-to-FP-and-back move round trip is 10 cycles (about 5 each way), and the store-integer/load-FP path costs ~5.5 + 5.

Measured 2026-12-09 on CPU 7 with run_m1.sh (scrub, priming run, medians of 5 runs; default point with all nine counter groups, sweep points with the groups in sweep.txt). Full sweep: results/STLF_lat.sweep.md.

## Verdict
**OK.**
OK criterion: (1) add control 1.00 +- 0.02 cycles per step and chase 3.0 +- 0.1; (2) 0 L1D misses; (3) the generated loop is 16 copies of the step.
- (1) pass: 1.00 warm (1.01 cold); chase median 3.01 (one run 3.13).
- (2) pass warm (0); cold has 26 misses per ROI at the default point, the suite-wide cold effect on freshly written data (README), not in the chain.
- (3) pass: results/STLF_lat.loop.s.
