## Benchmark
New benchmark. The STLF_lat chain with the load narrower, wider, offset, misaligned, crossing a line or a page, or covering two stores. Cycles per step minus the 8-byte case is the extra cost of each shape.

## Expected (written before the formal sweep)
- Many cores forward only when the load is inside one older store; loads that need bytes from two stores or from cache plus a store, and loads that cross a line or a page, stall until the store writes the cache (tens of cycles).

## Design
Per step: the store(s) and the load of the mode (see bench.c), 16 per iteration. The q and d variants go through fmov, whose ~5 cycles per direction (STLF_lat fmovrt) are subtracted.

## Generated code
The code is generated at run time (jit_a64.h, encodings checked against objdump on the M1) and disassembled into results/STLF_shape.loop.s (default point) and results/STLF_shape.TAG.loop.s (each sweep point), after loop(), the C wrapper that calls it.

## Counters that matter
cycles per step, 0 L1D misses warm.

## Expected vs measured
| Shape | Cycles per step, warm (range) | Cold (range) |
|---|---|---|
| s8l8 reference | 4.22-5.00 | 3.71-4.69 |
| 8-byte store, 4-byte load low / high half, 1-byte load of byte 7 | 4.37-5.00 | 4.52-4.77 |
| 4-byte store, 8-byte load (needs 4 bytes from the cache) | 4.67-5.00 | 4.27-4.61 |
| two 4-byte stores, one 8-byte load over both | 4.94-5.01 | 4.78-4.97 |
| 8-byte store, 8-byte load at +4 (partial overlap) | 4.51-5.00 | 4.50-4.77 |
| 8 bytes misaligned at +4 / crossing a 64-byte line | 3.61-4.67 / 3.74-4.59 | 4.44-4.52 / 3.72-4.65 |
| **crossing a 16 KB page** | **67.0** | 67.0 |
| 16-byte store, 8-byte load | 9.0 (~4 + fmov) | 9.0 |
| 8-byte store, 16-byte load | 10.7-11.0 (~5.8 + fmov) | 10.7-10.9 |

- **Every shape forwards at about the normal cost (4.4-5 cycles) except a page crossing**: narrower, offset, wider-than-the-store, two stores into one load, partial overlap and line crossings all forward or merge without a stall.
- **A store and load crossing a 16 KB page cost 67 cycles per step**, about 62 more.
- Misaligned and line-crossing cases are sometimes faster than the aligned one (down to 3.6 cycles); not explained.

Measured 2026-12-09 on CPU 7 with run_m1.sh (scrub, priming run, medians of 5 runs; default point with all nine counter groups, sweep points with the groups in sweep.txt). Full sweep: results/STLF_shape.sweep.md.

## Verdict
**OK.**
OK criterion: (1) s8l8 within 0.3 cycles of STLF_lat x; (2) 0 L1D misses; (3) the generated loop is 16 copies of the step.
- (1) pass: medians 4.48 warm / 4.43 cold vs STLF_lat x 4.67 / 4.52 (both 4.2-5.0 by run).
- (2) pass warm (0); cold 9 per ROI at the default point (suite-wide cold effect).
- (3) pass: results/STLF_shape.loop.s.
