## Benchmark
New benchmark. Latency of single instructions: 48 dependent instances of one operation per loop iteration (512 iterations), operands chosen so values stay constant (x * 1, x / 1, + 0.0). The latency table a simulator needs.

## Expected (written before the formal sweep)
- Public Firestorm figures: integer ALU 1, mul 3, sdiv ~7-9, FP add 3, FP mul/fma 4, fdiv ~10, fsqrt ~13, L1D 3; our ED1/EM*: sdiv 7, mul 3, fmul 4.

## Design
One chain register; 48 instances per iteration, plus `subs`/`b.ne`. fmovrt and cvtrt are two-instruction round trips (fmov x<-d then d<-x; fcvtzs then scvtf), reported per pair. Divides use dividend 2^62 - 1 and divisor 1; fdiv divides 1.5 by 1.0; fsqrt starts at 1.5 (converges to 1.0): value-dependent latencies are for these values only.

## Generated code
The code is generated at run time (jit_a64.h, encodings checked against objdump on the M1) and disassembled into results/EX_lat.loop.s (default point) and results/EX_lat.TAG.loop.s (each sweep point), after loop(), the C wrapper that calls it.

## Counters that matter
cycles per instance (= cycles / 24,576), instructions (1.04-1.05 per instance as generated).

## Expected vs measured
| Operation | Latency (cycles) |
|---|---|
| add, eor, csel | 1 |
| mul, madd | 3 |
| sdiv, udiv (64-bit), sdiv (32-bit) | 7 |
| ldr (L1D pointer chase) | 3 |
| fadd | 3 |
| fmul, fmadd | 4 |
| fdiv | 10 |
| fsqrt | 13 |
| fmov x<-d + d<-x (round trip) | 10 |
| fcvtzs + scvtf (round trip) | 16 |
| vector add (4 x 32-bit) | 2 |
| vector mul, vector fadd | 3 |
| vector fmla | 4 |

All within 0.02 of an integer.

Measured 2026-12-09 on CPU 7 with run_m1.sh (scrub, priming run, medians of 5 runs; default point with all nine counter groups, sweep points with the groups in sweep.txt). Full sweep: results/EX_lat.sweep.md.

## Verdict
**OK.**
OK criterion: (1) add 1.00 +- 0.02 and ldr 3.0 +- 0.1 cycles; (2) instructions per iteration as generated.
- (1) pass: 1.00 and 3.02.
- (2) pass: 1.05 instructions per instance (48 + 2 per iteration), 2.04 for the round trips.
