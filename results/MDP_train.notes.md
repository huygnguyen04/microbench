## Benchmark
New benchmark (Karu's suggestion: isolate memory dependence prediction). One static store-load pair per iteration: the store's address waits for 8 dependent multiplies (24 cycles); the younger load reads the same 8 bytes with an address that is ready at once. An untrained core runs the load early, reads stale data and flushes when the store address resolves (a memory-order violation, event 0xc4). The code sits at a fresh random address in every process, so every cold run is untrained.

## Expected (written before the formal sweep)
- From store-set-style predictors: a few violations while learning, then about 0. The smoke tests (same day) had shown 1 violation cold and 0 warm.
- Cycles per iteration: the multiply chain, 8 x 3 = 24, whatever the aliasing, because the load is off the critical path (MB_CP=0).
- With MB_CP=1 (the loaded value feeds the next chain), a load that waits for the store address adds roughly the forwarding latency (~4-5 cycles) per iteration.

## Design
Kernel A of mdp_kernel.h: per iteration `ldr` of a per-iteration offset, 8 x `mul x5,x5,x4` (x4 = 1), `and x7,x5,x3` (x3 = 0, so the address is base but waits for the chain), two `add`s, `str x0,[x7]`, `ldr x8,[x1]`, `subs`, `b.ne`: 17 instructions. Controls from the same generator: alias0 (store to the next line), late0 (store address not tied to the chain), cp1 (load on the critical path). Sweep: MB_ITERS 1 to 4,096, so the violations needed to learn show up as a total that stops growing.

## Generated code
The code is generated at run time (jit_a64.h, encodings checked against objdump on the M1) and disassembled into results/MDP_train.loop.s (default point) and results/MDP_train.TAG.loop.s (each sweep point), after loop(), the C wrapper that calls it.

## Counters that matter
mem_order_violations (0xc4), cycles, int_loads/int_stores (2 and 1 per iteration plus ROI code: 8,198 and 4,099 at 4,096 iterations, as generated).

## Expected vs measured
| Point | Cold cycles/iter | Cold violations per ROI | Warm cycles/iter | Warm violations |
|---|---|---|---|---|
| 1 to 4,096 iterations | 177 (1 iter) ... 24.0 | **1 at every length** | 71 ... 24.0 | 0 (one run in two points: 1) |
| alias0 (never aliases) | 24.0 | 0 | 24.0 | 0 |
| cp1 (load on the critical path), aliasing | 34.6 | 1 | 34.6 | 0 |
| cp1, not aliasing | 25.3 | 0 | 25.3 | 0 |
| chain2 / chain32 | 6.07 / 96.0 | 1 | 6.04 / 96.0 | 0 |

- **One violation is enough to learn the pair**: cold runs show exactly 1 violation (all 5 runs) whether the ROI is 1 or 4,096 iterations, and warm runs (same code, run once before) show 0.
- With the load off the critical path, waiting costs nothing: 24.0 cycles per iteration aliasing or not.
- With the load on the critical path, a held-back aliasing load costs 34.6 - 25.3 = **9.3 cycles per iteration**: it waits for the store address (end of the chain), then takes the forwarded value. With the store address known early (MDP_false alias1_late0) the same aliasing loop runs at 25.0, so forwarding itself is not the cost; waiting for the address is.

Measured 2026-12-09 on CPU 7 with run_m1.sh (scrub, priming run, medians of 5 runs; default point with all nine counter groups, sweep points with the groups in sweep.txt). Full sweep: results/MDP_train.sweep.md.

## Verdict
**OK.**
OK criterion: (1) 1 store (address from the multiply chain) and 1 load (address ready) per iteration; (2) alias0 has 0 violations; (3) untrained cold runs with aliasing show >= 1 violation; (4) the 5 cold runs agree within 1 violation.
- (1) pass: results/MDP_train.loop.s shows the 17-instruction loop above; int_loads 8,198 = 2 x 4,096 + 6, int_stores 4,099 = 4,096 + 3.
- (2) pass: 0 in every run, cold and warm.
- (3) pass: 1 in every cold run at every length.
- (4) pass: cold runs 1,1,1,1,1.
