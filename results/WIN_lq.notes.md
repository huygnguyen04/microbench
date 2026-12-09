## Benchmark
New benchmark. As WIN_rob, with N L1D-hit loads (each to its own 8 bytes of a 4 KB buffer) as fillers.

## Expected (written before the formal sweep)
- Public figures: about 130 load queue entries.

## Design
win_kernel.h: per iteration `ldr x1,[x1]` (chase A), N fillers, `ldr x2,[x2]` (chase B), N fillers, `subs`, `b.ne` (2N + 4 instructions). A and B are two far-apart starting points of one pseudo-random cycle over a 128 MB buffer of 64-byte nodes on 32 MB huge pages (mb_chase_lcg), written before the ROI, then 64 MB of other memory is written (mb_evict_caches) so the chase starts with nothing cached. 256 iterations. Reading the curve: about 357 cycles per iteration (one DRAM latency, A and B overlapped) for small N, about 530 (the two misses largely serialized) past the knee. Each curve has two steps: the first at about half the knee, where one iteration (2N fillers) no longer fits and A of the next iteration cannot start early, and the second, the knee, where N fillers no longer fit between A and B. The knee N, plus the few other instructions in flight, is the size of the resource the filler uses.

## Generated code
The code is generated at run time (jit_a64.h, encodings checked against objdump on the M1) and disassembled into results/WIN_lq.loop.s (default point) and results/WIN_lq.TAG.loop.s (each sweep point), after loop(), the C wrapper that calls it.

## Counters that matter
cycles per iteration, int_loads (N x 2 + 2 per iteration), l1d_load_misses (2 per iteration, up to 2.9 at large N: a few filler lines are evicted by the streaming misses).

## Expected vs measured
| N loads | 8-64 | 72 | 80-128 | 136-256 |
|---|---|---|---|---|
| cycles per iteration | 351-379 | 387 | 405-433 | 518-537 (one 644) |

- **Load queue: about 130 loads** (the knee is between 128 and 136 filler loads, plus the two chase loads in flight).

Measured 2026-12-09 on CPU 7 with run_m1.sh (scrub, priming run, medians of 5 runs; default point with all nine counter groups, sweep points with the groups in sweep.txt), after adding the cache-eviction step (the first sweep, without it, gave the same knees and a 4% lower DRAM latency: the last-written part of the buffer was still in L2). **Use cold runs:** a warm-up pass walks the same nodes, which are then in L2, so the .warm.json files are not memory measurements. Full sweep: results/WIN_lq.sweep.md.

## Verdict
**OK.**
OK criterion: (1) one memory latency per iteration with few fillers; (2) instructions = 2N + 4; (3) about 2 L1D misses per iteration.
- (1) pass: 351 at N = 8.
- (2) pass.
- (3) pass: 2.0 at small N, 2.5 at N = 64 (a few filler lines evicted; their misses hit L2 and do not change the knee).
