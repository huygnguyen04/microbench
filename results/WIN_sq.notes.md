## Benchmark
New benchmark. As WIN_rob, with N L1D-hit stores (each to its own 8 bytes of a 4 KB buffer) as fillers. Stores stay in the store queue until they retire, so they fill it behind the DRAM miss.

## Expected (written before the formal sweep)
- Public figures: about 100-110 store queue entries.

## Design
win_kernel.h: per iteration `ldr x1,[x1]` (chase A), N fillers, `ldr x2,[x2]` (chase B), N fillers, `subs`, `b.ne` (2N + 4 instructions). A and B are two far-apart starting points of one pseudo-random cycle over a 128 MB buffer of 64-byte nodes on 32 MB huge pages (mb_chase_lcg), written before the ROI, then 64 MB of other memory is written (mb_evict_caches) so the chase starts with nothing cached. 256 iterations. Reading the curve: about 357 cycles per iteration (one DRAM latency, A and B overlapped) for small N, about 530 (the two misses largely serialized) past the knee. Each curve has two steps: the first at about half the knee, where one iteration (2N fillers) no longer fits and A of the next iteration cannot start early, and the second, the knee, where N fillers no longer fit between A and B. The knee N, plus the few other instructions in flight, is the size of the resource the filler uses.

## Generated code
The code is generated at run time (jit_a64.h, encodings checked against objdump on the M1) and disassembled into results/WIN_sq.loop.s (default point) and results/WIN_sq.TAG.loop.s (each sweep point), after loop(), the C wrapper that calls it.

## Counters that matter
cycles per iteration, int_stores (2N per iteration), 2 L1D misses per iteration.

## Expected vs measured
| N stores | 8-48 | 64-104 | 112-248 |
|---|---|---|---|
| cycles per iteration | 349-372 (56: 484, one outlier) | 414-440 | 520-550 |

- **Store queue: about 105-110 stores** (knee between 104 and 112).

Measured 2026-12-09 on CPU 7 with run_m1.sh (scrub, priming run, medians of 5 runs; default point with all nine counter groups, sweep points with the groups in sweep.txt), after adding the cache-eviction step (the first sweep, without it, gave the same knees and a 4% lower DRAM latency: the last-written part of the buffer was still in L2). **Use cold runs:** a warm-up pass walks the same nodes, which are then in L2, so the .warm.json files are not memory measurements. Full sweep: results/WIN_sq.sweep.md.

## Verdict
**OK.**
OK criterion: (1) one memory latency per iteration with few fillers; (2) instructions = 2N + 4; (3) 2 L1D load misses per iteration.
- (1) pass: 355 at N = 8.
- (2) pass: int_stores 32,777 = 2 x 64 x 256 + 9 at the default point.
- (3) pass: 2.0.
