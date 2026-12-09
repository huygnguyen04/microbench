## Benchmark
New benchmark. As WIN_rob, with fillers that each write a new register: integer adds (add), FP adds (fadd), register moves (mov).

## Expected (written before the formal sweep)
- Public figures: about 380 integer and 430 FP physical registers; register moves possibly eliminated at rename (then mov behaves like the ROB limit, ~630).

## Design
win_kernel.h: per iteration `ldr x1,[x1]` (chase A), N fillers, `ldr x2,[x2]` (chase B), N fillers, `subs`, `b.ne` (2N + 4 instructions). A and B are two far-apart starting points of one pseudo-random cycle over a 128 MB buffer of 64-byte nodes on 32 MB huge pages (mb_chase_lcg), written before the ROI, then 64 MB of other memory is written (mb_evict_caches) so the chase starts with nothing cached. 256 iterations. Fillers rotate over 22 integer destinations (add, mov) or 30 FP destinations (fadd). Reading the curve: about 357 cycles per iteration (one DRAM latency, A and B overlapped) for small N, about 530 (the two misses largely serialized) past the knee. Each curve has two steps: the first at about half the knee, where one iteration (2N fillers) no longer fits and A of the next iteration cannot start early, and the second, the knee, where N fillers no longer fit between A and B. The knee N, plus the few other instructions in flight, is the size of the resource the filler uses.

## Generated code
The code is generated at run time (jit_a64.h, encodings checked against objdump on the M1) and disassembled into results/WIN_prf.loop.s (default point) and results/WIN_prf.TAG.loop.s (each sweep point), after loop(), the C wrapper that calls it.

## Counters that matter
cycles per iteration, instructions (2N + 4.2), 2 L1D misses per iteration.

## Expected vs measured
| Filler | Overlapped (~355 cycles) up to | First step (~410-440) | Knee: serialized (~530) from |
|---|---|---|---|
| add (integer register) | 96 | 160-192 | **352-384** |
| fadd (FP register) | 128 | 224 | **416** |
| mov (register move) | 256 | 320 | **640** |

- **Integer physical registers: about 350-380 available for renaming** (adds at N = 320: 433, 352: 502, 384: 526 cycles).
- **FP/SIMD physical registers: about 400-420** (fadd at 384: 484, 416: 541).
- **Register moves do not use a new physical register** (eliminated at rename): their knee, 576-640, is far above the register limits and is the **reorder buffer, about 600-640 instructions**.
- A few points past the knee are slower still (add 832/928/1024: 627-691; fadd 896/928: 699-751): one-run outliers in the median, not a trend.

Measured 2026-12-09 on CPU 7 with run_m1.sh (scrub, priming run, medians of 5 runs; default point with all nine counter groups, sweep points with the groups in sweep.txt), after adding the cache-eviction step (the first sweep, without it, gave the same knees and a 4% lower DRAM latency: the last-written part of the buffer was still in L2). **Use cold runs:** a warm-up pass walks the same nodes, which are then in L2, so the .warm.json files are not memory measurements. Full sweep: results/WIN_prf.sweep.md.

## Verdict
**OK.**
OK criterion: (1) one memory latency per iteration with few fillers; (2) instructions = 2N + 4; (3) 2 L1D misses per iteration.
- (1) pass: 351-354 cycles at N <= 96 (1.1x the 320-cycle latency).
- (2) pass.
- (3) pass: 2.0 (default point: 512 per ROI).
