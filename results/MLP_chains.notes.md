## Benchmark
New benchmark. Memory-level parallelism: K independent pointer chases (K = 1 to 28) over a 128 MB buffer of 64-byte nodes in pseudo-random order, 1,024 steps per chain. Every load misses to DRAM; cycles per load fall as 1/K while the misses overlap. Also with a 4 MB (L2-resident) buffer.

## Expected (written before the formal sweep)
- DRAM latency about 100 ns (~320 cycles at 3.2 GHz). Public figures suggest the Firestorm core can keep many tens of L1D misses in flight; with 28 registers we may not reach the limit.

## Design
One register per chain (x1-x17, x19-x29), loop body K x `ldr xk,[xk]`, `subs`, `b.ne`. Buffer on 32 MB huge pages (madvise): 0 page walks per load confirmed. After the chase is built, 64 MB of other memory is written so the buffer starts uncached.

## Generated code
The code is generated at run time (jit_a64.h, encodings checked against objdump on the M1) and disassembled into results/MLP_chains.loop.s (default point) and results/MLP_chains.TAG.loop.s (each sweep point), after loop(), the C wrapper that calls it.

## Counters that matter
cycles per load (= cycles / (1,024 x K)), l1d_load_misses per load (1.00), data_table_walks per load (<= 0.001).

## Expected vs measured
| Chains K | Cycles per load, 128 MB (DRAM) | Misses in flight (320 / cycles per load) | Cycles per load, 4 MB (L2) |
|---|---|---|---|
| 1 | 320 | 1 | 18.4 |
| 2 | 176 | 1.8 | 9.3 |
| 4 | 96.8 | 3.3 | 4.78 |
| 8 | 53.1 | 6.0 | 2.73 |
| 16 | 30.7 | 10.4 | 2.04 |
| 28 | 20.0 | 16.0 | 2.01 |

- **DRAM load latency: 320 cycles** (about 100 ns); **L2 hit: 18.4 cycles**.
- **At least 16 DRAM misses overlap** at K = 28, and the curve is still falling (24 -> 28 chains: 22.7 -> 20.0), so the core's limit is above what 28 chains can show. Cycles per step of all chains grow with K (320 at K = 1, 560 at K = 28): the memory system slows under load.
- **L2: about 9 misses in flight**, saturating at **2.0 cycles per load** from K = 16 (one L1D miss filled from L2 every 2 cycles, the same ceiling the ML2_BW_*_m1 benchmarks found).

Measured 2026-12-09 on CPU 7 with run_m1.sh (scrub, priming run, medians of 5 runs; default point with all nine counter groups, sweep points with the groups in sweep.txt), after adding the cache-eviction step (the first sweep, without it, gave the same knees and a 4% lower DRAM latency: the last-written part of the buffer was still in L2). **Use cold runs:** a warm-up pass walks the same nodes, which are then in L2, so the .warm.json files are not memory measurements. Full sweep: results/MLP_chains.sweep.md.

## Verdict
**OK.**
OK criterion: (1) >= 0.95 L1D misses per load at 128 MB; (2) page walks <= 1% of loads; (3) cycles per load fall from K = 1 to K = 2.
- (1) pass: 1.00 at every K.
- (2) pass: <= 0.001 (huge pages took effect).
- (3) pass: 320 -> 176.
