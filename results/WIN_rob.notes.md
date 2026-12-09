## Benchmark
New benchmark (Microarchitecture Cliffs method). Two independent DRAM misses separated by N nops, per iteration (also N integer adds, as in WIN_prf). While the core holds N fillers plus a miss, the two misses overlap; past the window size they serialize.

## Expected (written before the formal sweep)
- Public figures put the Firestorm reorder buffer at about 600-630 entries. If nops take ROB entries, the knee is near there; if they are dropped at decode, no knee, only the front-end limit (8 per cycle).

## Design
win_kernel.h: per iteration `ldr x1,[x1]` (chase A), N fillers, `ldr x2,[x2]` (chase B), N fillers, `subs`, `b.ne` (2N + 4 instructions). A and B are two far-apart starting points of one pseudo-random cycle over a 128 MB buffer of 64-byte nodes on 32 MB huge pages (mb_chase_lcg), written before the ROI, then 64 MB of other memory is written (mb_evict_caches) so the chase starts with nothing cached. 256 iterations. Reading the curve: about 357 cycles per iteration (one DRAM latency, A and B overlapped) for small N, about 530 (the two misses largely serialized) past the knee. Each curve has two steps: the first at about half the knee, where one iteration (2N fillers) no longer fits and A of the next iteration cannot start early, and the second, the knee, where N fillers no longer fit between A and B. The knee N, plus the few other instructions in flight, is the size of the resource the filler uses.

## Generated code
The code is generated at run time (jit_a64.h, encodings checked against objdump on the M1) and disassembled into results/WIN_rob.loop.s (default point) and results/WIN_rob.TAG.loop.s (each sweep point), after loop(), the C wrapper that calls it.

## Counters that matter
cycles per iteration, instructions per iteration (2N + 4.2), l1d_load_misses per iteration (2.0).

## Expected vs measured
| Fillers N | 0-512 | 640 | 1,024 | 1,536 | 2,048 | 3,072 | 3,968 |
|---|---|---|---|---|---|---|---|
| nops: cycles per iteration | 357 | 370 | 395 | 508 | 588 | 817 | 1,040 |
| front-end time, 2N / 8 per cycle | <= 128 | 160 | 256 | 384 | 512 | 768 | 992 |

- **Nops never fill the window:** there is no jump to the serialized level; from about 1,000 nops the time follows the front end (2N/8 + ~50 cycles), so nops are not held in the reorder buffer the way other instructions are (or the window is far larger than 4,000). The ROB size comes from WIN_prf's register moves instead: **about 600-640 instructions**.
- With N integer adds the knee is at 320-384, the integer register limit (WIN_prf).

Measured 2026-12-09 on CPU 7 with run_m1.sh (scrub, priming run, medians of 5 runs; default point with all nine counter groups, sweep points with the groups in sweep.txt), after adding the cache-eviction step (the first sweep, without it, gave the same knees and a 4% lower DRAM latency: the last-written part of the buffer was still in L2). **Use cold runs:** a warm-up pass walks the same nodes, which are then in L2, so the .warm.json files are not memory measurements. Full sweep: results/WIN_rob.sweep.md.

## Verdict
**OK WITH NOTES.**
OK criterion: (1) a few fillers take about one memory latency (<= 1.3 x MLP_chains K = 1); (2) instructions per iteration = 2N + 4; (3) 2 L1D misses per iteration.
- (1) pass: 357 cycles vs 320 (1.12x).
- (2) pass: 4.2 at N = 0, 2N + 4.2 everywhere.
- (3) pass: 2.0.
Note: the default filler (nop) does not measure the reorder buffer on the M1, because nops do not stay in the window; the ROB size is read from WIN_prf's mov fillers (moves take ROB entries but no registers).
