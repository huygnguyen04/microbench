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
Inner loop hot path (0x400c10-0x400c2c): `add w2,w0,w0,lsl #2; add w2,w0,w2` (6t), `cmp w3,w1; b.gt` (the biased `i<zero` branch, never taken; its arm at 0x400bfc does t = 4t+3), then `add w1,#1` (i++), `sub w0,w2,#1`, `cmp w1,#256; b.ne`: 8 instructions and 2 branches per iteration.
The counted call to `loop` comes right after the two `__ioctl` calls (reset, start) and before the one that stops the counters, so it is inside the ROI (the copy between `_setjmp` and `__libc_longjmp` is the uncounted warm-up path). It now tests a real, never-taken conditional branch, as desc.txt says. loop() takes its input by value and writes no memory, so warm and cold measure the same input.

## Counters that matter
- **branches (0x8d)** confirms the biased branch is in the loop: 2 per iteration (16,384 per ROI) means it is there, 1 per iteration means gcc deleted it (first build).
- **branch_mispredicts (0xcb)** and **cycles** show the test worked: mispredicts stay at about 33 per ROI (the 32 inner-loop exits plus one) whether or not the biased branch is present, and cycles per iteration are the same with and without it (4.00 vs 4.01), so a completely biased branch costs nothing but an issue slot.
- l1d_load_misses only checks that memory plays no role (0).
- Not measured yet, by name only: a count of taken branches would show the biased branch is never taken, and a count of branch-unit (or issue-slot) usage would show what the extra branch does cost in a wider-bound loop.

## Expected vs measured
Medians of 5 runs per counter group, CPU 7 at 2.988 GHz, no multiplexing. Per-iteration values are divided by 8,192 iterations. "First build" is the unchanged source (cold), in which gcc had deleted the branch; it is not committed (results/CCa.json was overwritten by the fixed build). Warm = one uncounted pass of the ROI first.

| Metric | Expected | First build (cold, no branch) | Measured cold | Measured warm |
|---|---|---|---|---|
| Loop iterations per ROI | 8,192 | 8,192 | 8,192 | 8,192 |
| Instructions / iteration | 4-6 (+1 with branch) | 6.01 (49,268) | 8.03 (65,778) | 8.03 (65,778) |
| Branches / iteration | 1 or 2 | 1.00 (8,230) | 2.01 (16,485) | 2.01 (16,485) |
| Mispredicts / iteration | ~0 (<=32 per ROI) | 0.004 (33) | 0.004 (33) | 0.004 (33) |
| Cycles / iteration | 2-4 | 4.01 (32,822) | 4.00 (32,804) | 4.00 (32,802) |
| L1D load misses per ROI | ~0 | 0 | 0 | 0 |
| IPC | 1.5-2.5 | 1.50 | 2.01 | 2.01 |

- Instructions: 8 rather than the expected 5-7 because gcc computes 6t into a temporary before the branch and keeps i++, the cmp and the `sub` separate; branches are exactly 2.
- Cycles: 4.00 per iteration, the top of the expected range: the t chain is a shifted `add` (2 cycles on Firestorm) plus `add` plus `sub` (1 each). Adding the biased branch added 2 instructions and 1 branch per iteration and no cycles (32,822 vs 32,804), so it is predicted perfectly and fits in spare issue slots; IPC rose from 1.50 to 2.01 for the same time.
- Mispredicts: 33 per ROI in all three builds/columns, i.e. the 32 inner-loop exits (the 256-trip exit is not learned) plus one; the biased branch itself adds none. Only the first cold run of each group shows extra mispredicts (92 and 67) and ~700 extra cycles; the median is unaffected.
- Cold vs warm: identical (cycles 32,804 vs 32,802, all else equal). Nothing to learn beyond what the first few iterations teach, and no data in memory.

## Verdict
OK WITH NOTES. gcc -O3 deleted the never-taken branch at compile time, so two no-instruction asm statements were needed to keep it; with them, the loop has the completely biased branch inside the ROI, it causes no mispredicts and no extra cycles (4.0 cycles/iteration with or without it, limited by the t chain), which is what the benchmark is meant to show.
