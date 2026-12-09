## Benchmark
Control flow: a heavily biased branch, `if(i==zero+2)` inside the loop, which is taken once in every 256 iterations (only at i = 2) ("Heavily Biased Branches"), so the predictor should almost never miss it.

## Expected (written before measuring)
- Loop iterations per ROI: ITERS x STEP = 32 x 256 = 8,192 (zero = argc & 10000 = 0 for argc = 1, so the inner loop runs i = 0..255 and the branch is taken only at i = 2: 32 times per ROI, then t = 4t+3; the other 8,160 iterations run the else arm t = 6t-1).
- Per iteration, if gcc keeps the branch: about 8 instructions, like CCa's fixed loop (6t computed into a temporary, cmp + b.eq/b.ne on i==zero+2, `sub` for 6t-1, i++, cmp, loop branch), and 2 branches (the biased branch and the loop back-edge).
- Mispredicts: about 0 per iteration. The 32 inner-loop exits (256 trips, not learned in CCa) give ~32 per ROI; the taken case at i = 2 comes 3 branches after each loop exit, so a global-history predictor should learn it within a few inner passes. Expect 33-65 per ROI (33 if the taken case is learned at once, up to 65 if every taken case misses), a few more on a first cold run.
- Cycles: about 4 per iteration, the t = 6t-1 chain (shifted add 2 + add 1 + sub 1, as in CCa); the 32 taken iterations (t = 4t+3, ~2 cycles) change nothing visible. A predicted branch is free.
- IPC: about 2.
- L1D load misses for the whole ROI: about 0 (no memory accesses in the loop; CCa measured 0).
- Limit: the t dependency chain, not branches and not memory. Risks: gcc -O3 may if-convert the branch into csel (both arms are cheap, as in CCa/CCe/CCh), or peel/split the inner loop at i = zero+2 so that the 254 other iterations run without the compare; either removes the biased branch the benchmark is about (1 branch per iteration).

## Changes
none. gcc 16.2 -O3 kept the `i==zero+2` branch as a real `cmp; b.eq` (no csel, no loop peeling or splitting), so bench.c and the Makefile are unchanged. Unlike CCa, gcc cannot prove the branch's direction, because zero comes from argc.

## Compiled loop
Inner loop (0x400c30-0x400c4c): `add w2,w0,w0,lsl #2` (5t), `cmp w3,w1; b.eq` (the biased branch, w3 = zero+2), then `add w0,w0,w2` (6t), i++, `sub w0,#1`, `cmp w1,#256; b.ne`: 8 instructions and 2 branches per iteration. The taken case jumps to an out-of-line block (0x400c5c: t = 4t+3, i = zero+3, its own exit check and loop branch), also 8 instructions and 2 branches.
The counted call to `loop` comes right after the two `__ioctl` calls (reset, start) and before `m1_roi_end`, which stops the counters, so it is inside the ROI. It tests a real heavily biased conditional branch, as desc.txt says. loop() takes its input by value and writes no memory, so warm and cold measure the same input.

## Counters that matter
- **branch_mispredicts (0xcb)** is the main one: the test works when it stays at the CCa level (whose branch is never taken), i.e. only the 32 inner-loop exits plus a few. Measured warm: 37, all conditional (cond_mispredicts 37, return and indirect 0), against CCa's 35; 65 or more would mean the 32 taken cases at i = 2 are mispredicted.
- **taken_branches (0x90)** shows the biased branch is taken exactly 32 times per ROI: 8,228 = 32 x 256 inner-loop taken branches (254 back-edges, plus the `b.eq` at i = 2 and the out-of-line block's `b.ne` back) + 31 outer back-edges + 5 in the ROI code, the disassembly exactly; without the taken case it would be 8,196.
- **branches (0x8d)**: 2 per iteration (16,423 per ROI) confirms the biased branch is in the loop; 1 per iteration would mean gcc removed it (csel or a split loop). **cycles** then show the biased branch costs nothing: 4.00 cycles per iteration, set by the t chain, as in CCa.
- int_loads 4 and int_stores 3 are the ROI code's; l1d_load_misses 0 and l1i_demand_misses 3 cold / 0 warm confirm memory plays no role.

## Expected vs measured
Medians of 5 runs per counter group, CPU 7 at 2.988 GHz, no multiplexing, branch predictor scrubbed before every run. Per-iteration values are divided by 8,192 iterations. Warm = one uncounted pass of the ROI first.

| Metric | Expected | Measured cold | Measured warm |
|---|---|---|---|
| Loop iterations per ROI | 8,192 | 8,192 | 8,192 |
| Instructions / iteration | ~8 | 8.02 (65,663) | 8.02 (65,663) |
| Branches / iteration | 2 | 2.00 (16,423) | 2.00 (16,423) |
| Taken branches per ROI | 32 taken cases | 8,228 | 8,228 |
| Mispredicts / iteration | ~0 (33-65 per ROI) | 0.006 (49; runs 38-54) | 0.0045 (37; runs 36-37) |
| Cycles / iteration | ~4 | 4.01 (32,813) | 4.00 (32,794) |
| L1D load misses per ROI | ~0 | 0 | 0 |
| IPC | ~2 | 2.00 | 2.00 |

Re-measured 2026-12-08 with 9 counter groups and the scrub (results/COUNTERS.md); previous medians (no scrub): cold 32,787 cycles, 33 mispredicts; warm 32,772 cycles, 33 mispredicts. The binary is unchanged (same results/CCm.loop.s, same 65,663 instructions), so the mispredict changes (cold +16, warm +4) come from the scrub alone: cold runs all start from the untrained scrubbed predictor, and even after one warm-up pass a few more conditional mispredicts remain than when the previous runs had trained it (cause beyond that not determined). Cycles changed by under 0.1%.

- Instructions: 8 x 8,192 = 65,536 in the inner loop, plus 3 per outer iteration (`mov`, `subs`, `b.ne`) = 96, plus entry/return and counter code, gives 65,663. Branches: 2 x 8,192 + 32 outer + ret and counter code = 16,423. Identical cold and warm, as they should be.
- Mispredicts: 37 warm, the bottom of the expected range and 2 above CCa (35): the 32 inner-loop exits plus a few. The 32 taken cases at i = 2 are predicted (they come at a fixed distance after each loop exit, which a global-history predictor learns). Cold 49 includes about 12 learning mispredicts of the scrubbed predictor, worth about 20 cycles in total (32,813 vs 32,794).
- Cycles: 4.00 per iteration, the t = 6t-1 chain (shifted add 2 + add 1 + sub 1). About 10 cycles fewer than CCa warm (32,804), about what the 32 shorter t = 4t+3 iterations save; the biased branch costs nothing.
- Cold vs warm: practically identical (32,813 vs 32,794 cycles, 0 L1D misses both ways): there is no memory to warm.

## Verdict
**OK.** (unchanged), judged against this criterion.

OK criterion: (1) the `i==zero+2` branch is in loop() inside the ROI as a real conditional branch, not if-converted, peeled or split: a `b.eq` in results/CCm.loop.s and 2 branches per iteration; (2) it is heavily biased: taken exactly 32 times per ROI (once per inner pass), i.e. taken_branches = 8,228 against 8,196 if it were never taken; (3) mispredicts <= 0.01 per iteration (the 32 inner-loop exits give 0.004); (4) it costs nothing: cycles per iteration within 5% of CCa's (the same t chain with a never-taken branch, 4.01 cold / 4.00 warm).
- (1) pass: `cmp w3,w1; b.eq` at 0x400c34-0x400c38; 2.00 branches per iteration cold and warm.
- (2) pass: taken_branches 8,228 cold and warm.
- (3) pass: 0.006 cold (49 per ROI), 0.0045 warm (37).
- (4) pass: 4.01 cold, 4.00 warm.

Why OK: every condition passes cold and warm, with no change to the source. The rare taken case is predicted (37 mispredicts per ROI warm against CCa's 35), and the loop runs at 4.00 cycles per iteration, limited by the t chain.
