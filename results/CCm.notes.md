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
- **branch_mispredicts (0xcb)** is the main one: the test works when it stays at about 33 per ROI, the same as CCa (whose branch is never taken), i.e. only the 32 inner-loop exits plus one. 65 or more would mean the 32 taken cases at i = 2 are mispredicted.
- **branches (0x8d)**: 2 per iteration (16,423 per ROI) confirms the biased branch is in the loop; 1 per iteration would mean gcc removed it (csel or a split loop). **cycles** then show the biased branch costs nothing: 4.00 cycles per iteration, set by the t chain, as in CCa.
- l1d_load_misses only checks that memory plays no role (0).
- Not measured yet, by name only: a count of taken branches (or of taken conditional branches) would show the biased branch is taken exactly 32 times per ROI; mispredicts split per branch would confirm none of the 33 is the biased branch.

## Expected vs measured
Medians of 5 runs per counter group, CPU 7 at 2.988 GHz, no multiplexing. Per-iteration values are divided by 8,192 iterations. Cold was this program's first run on the M1, warm right after it. Warm = one uncounted pass of the ROI first.

| Metric | Expected | Measured cold | Measured warm |
|---|---|---|---|
| Loop iterations per ROI | 8,192 | 8,192 | 8,192 |
| Instructions / iteration | ~8 | 8.02 (65,663) | 8.02 (65,663) |
| Branches / iteration | 2 | 2.00 (16,423) | 2.00 (16,423) |
| Mispredicts / iteration | ~0 (33-65 per ROI) | 0.004 (33; runs: 38, 33, 33, 33, 33) | 0.004 (33; all runs 33) |
| Cycles / iteration | ~4 | 4.00 (32,787) | 4.00 (32,772) |
| L1D load misses per ROI | ~0 | 0 | 0 |
| IPC | ~2 | 2.00 | 2.00 |

Re-measured after the warm-up fix in m1_roi.h (commit 81ca23c): the earlier warm run skipped the warm-up pass.

- Instructions: 8 x 8,192 = 65,536 in the inner loop, plus 3 per outer iteration (`mov`, `subs`, `b.ne`) = 96, plus entry/return and counter code, gives 65,663. Branches: 2 x 8,192 + 32 outer + ret and counter code = 16,423. Identical cold and warm, as they should be.
- Mispredicts: 33 per ROI, the bottom of the expected range and the same as CCa: the 32 inner-loop exits plus one. The 32 taken cases at i = 2 are predicted (they come at a fixed distance after each loop exit, which a global-history predictor learns). The first cold run had 38, i.e. about 5 taken cases missed while learning; warm runs are 33 every time.
- Cycles: 4.00 per iteration, the t = 6t-1 chain (shifted add 2 + add 1 + sub 1). 17 cycles fewer than CCa (32,804), about what the 32 shorter t = 4t+3 iterations save; the biased branch costs nothing.
- Cold vs warm: practically identical (32,787 vs 32,772 cycles, 0 L1D misses both ways): there is no memory to warm, and the warm-up pass only removes the few learning mispredicts of a first cold run, which do not affect the medians.

## Verdict
OK. The heavily biased branch compiles to a real `cmp; b.eq` inside the ROI with no change needed; it adds no mispredicts beyond the 32 inner-loop exits (33 per ROI, same as the never-taken branch in CCa) and no cycles (4.00 per iteration, limited by the t chain), which is what the benchmark is meant to show.
