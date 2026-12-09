## Benchmark
New benchmark. 16 always-aliasing pairs (MDP_capacity's kernel) at a fixed address. Before the ROI: train them (or not), then optionally run other pairs (flush), system calls, file reads, or sleep. Violations in the ROI: ~16 = forgotten, ~0 = kept. Also: does training carry over between processes at the same address? 9 runs per point.

## Expected (written before the formal sweep)
- NEW_BENCHMARK_IDEAS.md had said the predictor keeps its state across processes (a first run of new code showed many violations, later runs few). If so, cold runs of the suite would depend on what ran before, and we would need a scrub for it, like bp_scrub.
- Smoke tests: no carry-over between processes; a 1 ms sleep erased everything; opening the counters between training and the ROI erased most of it (so the counters are now opened first).

## Design
Target: kernel B, 16 pairs, ring, 256 iterations, fixed code address (0x0800000000). The flush pairs are generated at a fresh address with their own data. The counters are opened (m1roi_open) before training.

## Generated code
The code is generated at run time (jit_a64.h, encodings checked against objdump on the M1) and disassembled into results/MDP_persist.loop.s (default point) and results/MDP_persist.TAG.loop.s (each sweep point), after loop(), the C wrapper that calls it.

## Counters that matter
mem_order_violations per ROI (median and range of 9 runs).

## Expected vs measured
| Before the ROI | Violations (median, range of 9) |
|---|---|
| fresh address, no training | 16 (15-16) |
| fixed address, no training (earlier processes ran the same code) | 16 (14-16) |
| the same without the branch predictor scrub | 16 (15-16) |
| trained in-process (256 / 4,096 iterations) | **1** (0-1 / 0-2) |
| trained, then 1 / 10 / 100 / 1,000 getppid() system calls | 1 (0-4) |
| trained, then 1 / 10 file open+read+close | 1 (0-2) / 6 (2-9) |
| trained, then 32 / 64 / 128 / 1,024 other pairs | 9 / 9 / 7 / 9 (4-13) |
| trained, then sleep 1 / 10 / 100 ms | 16 / 16 / 15 (15-16) |

- **Nothing carries over between processes** (fixed address untrained = fresh = 16), with or without the scrub. This disagrees with an earlier observation (results/COUNTERS.md: a new code layout's first run had ~2,048 violations and later runs 0), made with different code (2,048 aliasing pairs from one layout); the difference is not explained.
- **Any sleep of 1 ms or more erases it all**; system calls do not; file reads partly do.
- Flushing with other pairs evicts about half the target (7-9 of 16), and 1,024 pairs evict no more than 32: the table does not behave like a fully associative LRU of ~50 entries; its organization is not determined.
- Consequence for the suite, for code like this: cold runs start with an untrained memory dependence predictor (each run is a new process after a 45 ms scrub), so no extra reset is needed for repeatability.

Measured 2026-12-09 on CPU 7 with run_m1.sh (scrub, priming run, medians of 5 runs; default point with all nine counter groups, sweep points with the groups in sweep.txt). Full sweep: results/MDP_persist.sweep.md.

## Verdict
**OK.**
OK criterion: (1) the untrained reference has a median >= 12 violations; (2) in-process training gives fewer than the untrained reference; (3) 9 runs per point with the range given.
- (1) pass: 16 (15-16).
- (2) pass: 1 (0-1).
- (3) pass: every point has 9 runs; ranges in the table.
