## Benchmark
Control flow: a completely biased branch, `if(i<zero)` inside the loop, which is never taken ("Completely Biased Branch"), so the predictor should never miss it.

## Expected (written before measuring)
- Loop iterations per ROI: ITERS x STEP = 32 x 256 = 8,192 (zero = argc & 10000 = 0 for argc = 1, so the inner loop runs i = 0..255 and `i<zero` is always false; only the else arm t = 6t - 1 runs).
- Per iteration: about 4-6 instructions (2-3 ALU ops for t = 6t - 1, e.g. `add w,w,w,lsl #1` then `lsl`/`sub`, or a `madd`; i++, compare, loop branch), plus 1 compare-and-branch if gcc keeps the biased branch.
- Branches: 1 per iteration if gcc proves `i<zero` can never be true (i starts at zero and only grows, so value-range analysis may delete the branch), 2 per iteration if it keeps it.
- Mispredicts: about 0 per iteration; at most one per inner-loop exit (32 per ROI), fewer once the exit pattern is learned. The biased branch itself should mispredict at most once or twice per ROI.
- Cycles: about 2-4 per iteration, the latency of the t = 6t - 1 chain (one shifted add plus one shift/sub, or a 3-cycle `madd`); loop control runs in parallel.
- IPC: about 1.5-2.5.
- L1D load misses for the whole ROI: about 0 (no memory accesses in the loop; only a few from the call and counter code).
- Limit: the t dependency chain, not branches (the biased branch is free if predicted) and not memory. Risk: gcc deleting the never-taken branch at compile time, in which case the loop no longer contains the branch the benchmark is about.

## Changes
- CCa/bench.c: two empty asm statements, both emitting no instruction; the loop's work, sizes, iteration counts and data are unchanged.
  - `__asm__("" : "+r"(zero));` at the top of the inner loop body. The first build (unchanged source) had no `i<zero` branch at all: gcc 16.2 -O3 proved that i starts at zero and only grows, so `i<zero` is always false, and deleted the branch and the then arm (measured: 1.00 branches and 6.01 instructions per iteration). The asm makes zero look like it may change, so gcc can no longer prove that. Hiding zero only once before the loop was not enough: gcc then split the inner loop on the condition (-fsplit-loops, on at -O3), which again removed the branch (checked with `gcc -S` on the M1).
  - `__asm__ __volatile__("");` at the start of the `if(i<zero)` arm, the CCh fix. With only the first asm, gcc if-converted the branch into `csel`. The comment is CCh's, reworded from "data-dependent ... unpredictable branch" to "biased branch", since this branch is not unpredictable.

## Compiled loop
Inner loop hot path (0x400c50-0x400c6c): `add w2,w0,w0,lsl #2; add w2,w0,w2` (6t), `cmp w3,w1; b.gt` (the biased `i<zero` branch, never taken; its arm at 0x400c3c does t = 4t+3), then `add w1,#1` (i++), `sub w0,w2,#1`, `cmp w1,#256; b.ne`: 8 instructions and 2 branches per iteration. The loop's instructions are the same as in the previous build; only its address moved (by 0x40, from the m1_roi.h warm-up fix).
The counted call to `loop` comes right after the two `__ioctl` calls (reset, start) and right before `m1_roi_end`, which stops the counters, so it is inside the ROI (a warm-up pass runs the same call and `m1_roi_end` longjmps back to `_setjmp` instead of stopping). It tests a real, never-taken conditional branch, as the original description says. loop() takes its input by value and writes no memory, so warm and cold measure the same input.

## Counters that matter
- **branches (0x8d)** confirms the biased branch is in the loop: 2 per iteration (16,487 per ROI) means it is there, 1 per iteration means gcc deleted it (first build).
- **taken_branches (0x90)** shows it is never taken: 8,228 per ROI = 8,192 (per inner pass the entry `b` plus 255 back-edges) + 31 outer back-edges + 5 in the ROI code, exactly the disassembly with the `b.gt` never taken; each taken `i<zero` would add one.
- **branch_mispredicts (0xcb)** and **cycles** show the test worked: mispredicts stay at 35 per ROI warm (all conditional: cond_mispredicts 35, return and indirect 0), the 32 inner-loop exits plus 3, whether or not the biased branch is present, and cycles per iteration are the same with and without it (4.00 vs 4.01), so a completely biased branch costs nothing but an issue slot.
- int_loads 4 and int_stores 3 are exactly the ROI code's (the loop has no memory access); l1d_load_misses 0 and l1i_demand_misses 3 cold / 0-1 warm confirm memory plays no role.
- Not measured, by name only: branch-unit (or issue-slot) usage would show what the extra branch does cost in a wider-bound loop.

## Expected vs measured
Medians of 5 runs per counter group, CPU 7 at 2.988 GHz, no multiplexing, branch predictor scrubbed before every run. Per-iteration values are divided by 8,192 iterations. "First build" is the unchanged source (cold, no scrub), in which gcc had deleted the branch; it is not committed. Warm = one uncounted pass of the ROI first.

| Metric | Expected | First build (cold, no branch) | Measured cold | Measured warm |
|---|---|---|---|---|
| Loop iterations per ROI | 8,192 | 8,192 | 8,192 | 8,192 |
| Instructions / iteration | 4-6 (+1 with branch) | 6.01 (49,268) | 8.03 (65,791) | 8.03 (65,791) |
| Branches / iteration | 1 or 2 | 1.00 (8,230) | 2.01 (16,487) | 2.01 (16,487) |
| Taken branches per ROI | - | - | 8,228 | 8,228 |
| Mispredicts / iteration | ~0 (<=32 per ROI) | 0.004 (33) | 0.005 (44; runs 35-49) | 0.004 (35; all runs 35) |
| Cycles / iteration | 2-4 | 4.01 (32,822) | 4.01 (32,836) | 4.00 (32,804) |
| L1D load misses per ROI | ~0 | 0 | 0 | 0 |
| L1I demand misses per ROI | - | - | 3 | 1 |
| IPC | 1.5-2.5 | 1.50 | 2.00 | 2.01 |

Re-measured 2026-12-08 with 9 counter groups and the scrub (results/COUNTERS.md); previous medians (no scrub): cold 32,804 cycles, 33 mispredicts; warm 32,802 cycles, 33 mispredicts. The 13 more instructions (65,791 vs 65,778) and 2 more branches are the out-of-line `m1_roi_end` of the m1_roi.h warm-up fix, which the previous build predated; the loop is unchanged. The mispredict changes (cold +11, warm +2) come from the scrub: cold runs now all start from the untrained scrubbed predictor, and CCm, whose binary did not change, shows the same warm +4.

- Instructions: 8 rather than the expected 5-7 because gcc computes 6t into a temporary before the branch and keeps i++, the cmp and the `sub` separate; branches are exactly 2.
- Cycles: 4.00 per iteration, the top of the expected range: the t chain is a shifted `add` (2 cycles on Firestorm) plus `add` plus `sub` (1 each). Adding the biased branch added 2 instructions and 1 branch per iteration and no cycles (first build 32,822 vs 32,804-32,836), so it is predicted perfectly and fits in spare issue slots; IPC rose from 1.50 to 2.00 for the same time.
- Mispredicts: 35 warm, all conditional: the 32 inner-loop exits (the 256-trip exit is not learned) plus 3; the biased branch adds none (it is never taken, so it cannot be mispredicted once its bias is known). Cold 44 adds about 9 learning mispredicts of the scrubbed predictor, which cost nothing visible (32,836 vs 32,804 cycles).
- Cold vs warm: the same within 0.1% in cycles; nothing to learn beyond the first few iterations, and no data in memory.

## Verdict
**OK.** (was OK WITH NOTES), judged against this criterion.

OK criterion: (1) the `i<zero` branch is in loop() inside the ROI as a real conditional branch, not deleted, split or if-converted: a `b.gt` on i in results/CCa.loop.s and 2 branches per iteration; (2) it is never taken: taken_branches = 8,228, the disassembly's count with that branch never taken; (3) mispredicts <= 0.01 per iteration (the 32 inner-loop exits give 0.004); (4) it costs nothing: cycles per iteration within 5% of the build without the branch (4.01).
- (1) pass: `cmp w3,w1; b.gt` at 0x400c58-0x400c5c; 2.01 branches per iteration cold and warm.
- (2) pass: taken_branches 8,228 cold and warm.
- (3) pass: 0.005 cold (44 per ROI), 0.004 warm (35).
- (4) pass: 4.01 cold, 4.00 warm.

Why OK: every condition passes cold and warm. The only former caveat, that gcc -O3 deleted the never-taken branch and two no-instruction asm statements were needed to keep it, is a Change, not a caveat. The completely biased branch causes no mispredicts and no extra cycles; the loop runs at 4.0 cycles per iteration, limited by the t chain.
