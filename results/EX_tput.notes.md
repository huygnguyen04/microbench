## Benchmark
New benchmark. Throughput of single instructions: the EX_lat operations on 20 (integer) or 24 (FP/SIMD) independent chains, 48 per iteration; instructions per cycle = how many units execute each one.

## Expected (written before the formal sweep)
- Public Firestorm figures: 6 integer ALUs, 2 multiply-capable, 1 divider; 4 FP/SIMD pipes; fdiv one per cycle or less. Our EI_m1 measured 5.8 integer ops per cycle.

## Design
The chains rotate through the registers, so each chain sees a new instance every 20 (24) instructions, more than latency x units for every operation measured.

## Generated code
The code is generated at run time (jit_a64.h, encodings checked against objdump on the M1) and disassembled into results/EX_tput.loop.s (default point) and results/EX_tput.TAG.loop.s (each sweep point), after loop(), the C wrapper that calls it.

## Counters that matter
cycles per instruction (= cycles / 24,576); its inverse is instructions per cycle.

## Expected vs measured
| Operation | Cycles per instruction | Per cycle |
|---|---|---|
| add, eor | 0.177 | 5.65 (6 ALUs; the loop's own 2 instructions share them) |
| csel | 0.36 | 2.8 |
| mul | 0.505 | 2 |
| madd | 1.00 | 1 |
| sdiv, udiv, sdiv 32-bit | 2.0 | 0.5 |
| fadd, fmul, fmadd, vector add/mul/fadd/fmla | 0.259-0.261 | 3.85 (4 pipes) |
| fdiv | 1.01 | 1 |
| fsqrt | 2.01 | 0.5 |

- Notable: **madd issues once per cycle** although mul issues twice; **csel (reads the flags) about 3 per cycle**, not 6.

Measured 2026-12-09 on CPU 7 with run_m1.sh (scrub, priming run, medians of 5 runs; default point with all nine counter groups, sweep points with the groups in sweep.txt). Full sweep: results/EX_tput.sweep.md.

## Verdict
**OK WITH NOTES.**
OK criterion: (1) instructions per iteration as generated; (2) cycles per instruction <= the EX_lat latency for every operation; (3) < 1 for the pipelined single-cycle and 3-cycle operations.
- (1) pass: 1.04-1.05 instructions per instance.
- (2) pass: every operation, e.g. madd 1.00 vs 3, sdiv 2.0 vs 7, fdiv 1.01 vs 10.
- (3) fails for madd as written: 1.00, not < 1. Interpretation check: the condition was there to show the chains are independent, and madd at 1.00 against a 3-cycle latency shows they are; the M1 executes madd on one unit. All other single- and 3-cycle operations pass (0.177-0.505). The condition was too broad (it assumed every 3-cycle operation has at least 2 units); the benchmark measures what it says.
