## Benchmark
New benchmark. A pointer chase touching one 64-byte line in each of P 16 KB pages (P = 16 to 16,384), random page order, ordinary pages, 16,384 loads per ROI, warm. Cycles and page walks per load against P give the L1 data TLB size, the L2 TLB size and the walk cost.

## Expected (written before the formal sweep)
- Public figures: L1 dTLB ~160 entries, L2 TLB ~3,072 entries (16 KB pages: 2.5 MB and 48 MB reach). An L2 TLB hit and a walk add a few and a few tens of cycles. The lines leave the L1D past 2,048 pages (128 KB), which must be told apart using l1d_load_misses.

## Design
Per page p: one line at offset (p mod 256) x 64, pointing to the next page's line in a random cycle (Sattolo). Chase loop: 16 x `ldr x5,[x5]`, `subs`, `b.ne`.

## Generated code
The code is generated at run time (jit_a64.h, encodings checked against objdump on the M1) and disassembled into results/TLB_sweep.loop.s (default point) and results/TLB_sweep.TAG.loop.s (each sweep point), after loop(), the C wrapper that calls it.

## Counters that matter
cycles per load, l1d_load_misses per load, data_table_walks per load (event 0x08), int_loads 16,389 as generated.

## Expected vs measured
| Pages | Cycles per load | L1D misses per load | Walks per load |
|---|---|---|---|
| 16-160 | 3.0-3.08 | 0 | 0 |
| 192 | 5.0 | 0 | 0 |
| 224-1,536 | 8.6-9.07 | 0-0.005 | 0 |
| 2,048 | 10.2 | 0.08 | 0 |
| 2,560 / 3,072 | 23.1 / 23.4 | 0.94 | 0.001 / 0.012 |
| 3,584 / 4,096 | 35.3 / 42.2 | 0.96 / 1 | 0.42 / 0.63 |
| 6,144-16,384 | 49-52 | 1 | 0.83-0.94 |

- **L1 data TLB: 160-192 pages** (2.5-3 MB); an L1 TLB miss that hits the L2 TLB adds **6 cycles** (9.0 vs 3.0).
- **L2 TLB: about 3,072 pages** (48 MB): walks start between 3,072 and 3,584 pages.
- With a walk on ~90% of loads and the line in L2, a load takes ~51.5 cycles against 23.4 without walks: **a walk adds about 30 cycles** (page tables cached).
- 2,560 pages and up: the lines no longer fit the L1D (0.94 misses per load, 23 cycles = an L2 hit), so the L2-TLB knee is read from the walk counter, not the cycles alone.

Measured 2026-12-09 on CPU 7 with run_m1.sh (scrub, priming run, medians of 5 runs; default point with all nine counter groups, sweep points with the groups in sweep.txt). Full sweep: results/TLB_sweep.sweep.md.

## Verdict
**OK.**
OK criterion: (1) 16 pages at 3.0 +- 0.2 cycles per load with 0 walks; (2) int_loads = 16,384 + ROI code; (3) 0 walks for P <= 256.
- (1) pass: 3.07, 0 walks.
- (2) pass: 16,389.
- (3) pass: 0.
