## Benchmark
Random control flow: a branch on a random 0/1 byte (randArr, 16384 entries) that no predictor can learn ("Random Control Flow -- Impossible to predict").

## Expected (written before measuring)
- Loop iterations per ROI: ITERS x STEP = 8 x 16384 = 131,072 (zero = argc & 10000 = 0 for argc = 1).
- Per iteration, if gcc keeps the branch: about 6-7 instructions (ldrb of randArr[i], cbz/cbnz on it, 1-2 ALU ops for t = 4t+3 or t = 6t-1, an unconditional branch or fall-through to join, i++, compare, loop branch), so about 2-2.5 branches (the data branch, the loop back-edge, maybe a jump over the else arm).
- Mispredicts: about 0.5 per iteration (the data branch is a fair coin; the loop branch mispredicts only 8 times per ROI).
- Cycles: about 7-8 per iteration. 0.5 mispredicts x ~13-14 cycles M1 mispredict penalty = ~7 cycles, plus a little for the t dependency chain (shift+add or mul, 2-3 cycles) that cannot overlap across a flush.
- IPC: about 0.8-1.
- L1D load misses for the whole ROI: about 128 (16 KB of chars = 128 lines of 128 B, missed once on the first pass; the array then stays in the 128 KB L1D). Prefetching may hide some, so anywhere from ~0 to ~200.
- Limit: branch mispredicts. Risk: gcc -O3 may if-convert the branch into csel (both arms are cheap), which would remove the mispredicts and make it ~4 cycles/iteration limited by the t latency chain; that would defeat the test.

## Changes
- CCh/bench.c: added an empty `__asm__ __volatile__("");` (emits no instruction) at the start of the `if(randArr[i])` arm. Without it, gcc 16.2 -O3 on ARM64 if-converted the data branch into `csel` (first measurement: 1 branch and 10 mispredicts per whole ROI, IPC 1.98), which removed the unpredictable branch the benchmark exists to test. The loop's work, sizes, iteration counts and data are unchanged.

## Compiled loop
Inner loop (0x400b70-0x400ba0): `ldrb` randArr[i], computes 6t before the branch (`add w1,w0,w0,lsl #2; add w1,w0,w1`; the 0 arm then subtracts 1), then `cbnz w3` on the random byte; the taken arm does t = 4t+3 (`lsl; add`), each arm has its own i++/cmp/loop branch, so 9 instructions when the byte is 1, 8 when it is 0, and 2 branches either way.
`loop` is called between `m1_roi_begin` and `__ioctl`, so it is inside the ROI. It again tests a real data-dependent branch on random data, as desc.txt says (before the change it was branch-free `csel`).

## Expected vs measured
Medians of 5 runs per counter group, CPU 7 at 2.988 GHz, no multiplexing. Per-iteration values are divided by 131,072 iterations.

| Metric | Expected | Measured |
|---|---|---|
| Loop iterations per ROI | 131,072 | 131,072 (instructions match 8 x (9 x 8155 ones + 8 x 8229 zeros) to within 66) |
| Instructions / iteration | 6-7 | 8.50 |
| Branches / iteration | 2-2.5 | 2.00 |
| Mispredicts / iteration | 0.5 | 0.32 (42,061 per ROI) |
| Cycles / iteration | 7-8 | 7.37 |
| L1D load misses per ROI | ~128 (0-200) | 2 |
| IPC | 0.8-1 | 1.15 |

Notes on the differences:
- Instructions: gcc duplicated the i++/cmp/loop-branch into both arms and computes 6t before the branch, so 8.5 rather than 6-7; branches stay at 2.
- Mispredicts: randArr is balanced (8155 ones out of 16384), so a fair coin gives 0.5/iteration = 65,536 per ROI. The measured 42,061 is 64% of that. The same 16,384-outcome sequence repeats 8 times, so the M1's long-history predictor most likely learns part of it on later passes (inferred, not measured per pass). The first run of the 4-event group (49,852 mispredicts, 1.095 M cycles) is a cold-start outlier; the median is unaffected.
- Cycles: 7.37/iteration with 0.32 mispredicts/iteration means roughly (7.37 - ~2 cycles of base work) / 0.32 = ~16-17 cycles lost per mispredict, consistent with the M1's ~13-14 cycle minimum penalty plus refilling the t chain.
- L1D: only 2 misses. The array is read sequentially (16 KB, fits in the 128 KB L1D), so the hardware prefetcher most likely hides the first-pass misses and later passes hit.

## Verdict
OK WITH NOTES. After blocking gcc's if-conversion, the loop is a real random branch inside the ROI and branch mispredicts limit the speed (7.4 cycles/iteration, IPC 1.15); but the mispredict rate is 0.32 rather than 0.5 per iteration, most likely because the predictor partly learns the 16K-long pattern that repeats 8 times, so "impossible to predict" holds only partly on the M1.
