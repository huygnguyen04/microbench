## Benchmark
Integer execution: many independent integer additions per iteration, so ALU throughput (not latency) limits speed ("Integer Execution -- 8 Independent computations per iteration"; the source actually has 16 accumulators t1..t16, each doing t += i).

## Expected (written before measuring)
- Loop iterations per ROI: ITERS - zero = 4096 (zero = argc & 10000 = 0 for argc = 1).
- Per iteration, if gcc keeps the scalar loop as written: 16 independent 32-bit `add`s (t_k += i) plus i++, compare and the loop branch, so about 19 instructions (18 if gcc fuses the counter into a down-count with `subs`/`b.ne`).
- Branches: 1 per iteration (the loop back-edge).
- Mispredicts: about 0 per iteration (only the loop exit, about 1 per ROI).
- Cycles: about 3 per iteration. The 16 adds are independent (each chain is 1 add long per iteration, 1-cycle latency), so the limit is integer ALU throughput: about 18 ALU ops / 6 integer ALUs on Firestorm = 3 cycles, with the 8-wide decode (19/8 = 2.4 cycles) close behind.
- IPC: about 6 (near the machine's width).
- L1D load misses for the whole ROI: about 0 (no loads in the loop; 16 accumulators plus i fit in registers).
- Limit: integer ALU issue throughput (and front-end width), not a latency chain, branches or memory.
- Risk: this loop is very easy for gcc -O3 to defeat. Each t_k after the loop is t_k0 + sum of i from zero to 4095, a closed form, so gcc's final-value replacement may delete the loop entirely (then only ~20-40 instructions per ROI and no loop at all). Failing that, it may vectorize the 16 adds into 4 NEON `add v.4s` per iteration (about 6-7 instructions and ~1-2 cycles per iteration), which no longer tests scalar integer ALUs. Either would defeat the test.

## Changes
- EI/Makefile: added `CFLAGS+=-fno-tree-vectorize` (before `include ../make.rules`), with a comment. In the first build, gcc 16.2 -O3 vectorized the loop: it packed the accumulators into three NEON `add v.4s` registers and ran 2 source iterations per pass (2,048 passes of 9 instructions, 0.5 branches per source iteration, 1.21 cycles per iteration), so the loop no longer did scalar integer additions, which is what desc.txt says EI tests. The flag only stops vectorization; bench.c, the loop's work, sizes, iteration count and data are unchanged.

## Compiled loop
Inner loop (0x400c40-0x400c60, after the fix): 6 independent scalar `add wK,wK,w0` (one per distinct accumulator), `add w0,w0,#1`, `cmp w0,#4096`, `b.ne` back: 9 instructions and 1 branch per iteration, no loads, no NEON.
gcc merged the 16 source accumulators into 6, legally: t9..t16 start with the same values as t1..t8 and get the same updates, and t3=t8=3 and t5=t7=2 also start equal, so only 6 distinct sums exist (1, 89, 3, 21, 2, 7). That is why the loop has 6 adds, not the 16 in the source nor the 8 in desc.txt; the original x86 build very likely merged them the same way (this is ordinary value numbering, not new in gcc 16), so it was left as is.
The counted call to `loop` comes right after the two `__ioctl` calls (reset, start) and before `m1_roi_end`, which stops the counters, so it is inside the ROI. No folding into a closed form. loop() takes its input by value and writes no memory, so the warm pass measures the same input as the cold one.

## Counters that matter
- **cycles**, together with **instructions** (IPC), is the main one: the test is about how many independent integer operations the core completes per cycle, so the result is cycles per iteration (or IPC), and "the test worked" means a steady IPC far above the 1 of a dependent chain (ED1: 0.57), here about 4.
- **instructions** per iteration also checks what gcc did: 9 means the scalar 6-add loop, about 4.5 means the vectorized one (see Changes), about 0.01 would mean the loop was folded away.
- branches (1 per iteration) and branch_mispredicts (about 1 per ROI) confirm loop control is cheap; l1d_load_misses only checks that memory plays no role (0).
- Not measured yet, by name only: the number of integer ALU uops issued per cycle, and dispatch or rename stall cycles by cause, would show which part of the core caps the rate at about 4 instructions per cycle (see below), instead of inferring it from cycles.

## Expected vs measured
Medians of 5 runs per counter group, CPU 7 at 2.988 GHz, no multiplexing. Per-iteration values are divided by 4,096 source iterations. "First build" is the vectorized -O3 build before the fix (cold). Warm = one uncounted pass of the ROI first.

| Metric | Expected | First build, vectorized (cold) | Measured cold | Measured warm |
|---|---|---|---|---|
| Loop iterations per ROI | 4,096 | 2,048 vector passes (2 iterations each) | 4,096 | 4,096 |
| Instructions / iteration | ~19 (16 adds) | 4.52 (18,500) | 9.01 (36,911) | 9.01 (36,911) |
| Branches / iteration | 1 | 0.50 (2,056) | 1.00 (4,104) | 1.00 (4,104) |
| Mispredicts / iteration | ~0 (~1 per ROI) | 0.0007 (3) | 0.0002 (1; runs 1, 1, 1, 1, 4) | 0.0002 (1; all runs 1) |
| Cycles / iteration | ~3 | 1.21 (4,946) | 2.26 (9,255) | 2.26 (9,253) |
| L1D load misses per ROI | ~0 | 3 | 0 | 0 |
| IPC | ~6 | 3.74 | 3.99 | 3.99 |

Re-measured after the warm-up fix in m1_roi.h (commit 81ca23c): the earlier warm run skipped the warm-up pass.

- Instructions: 9 per iteration instead of 19 because gcc merged the 16 accumulators into 6 (see Compiled loop); the remaining 47 instructions and 8 branches per ROI are the call, the loop prologue/epilogue and the counter start/stop code (13 instructions and 2 branches more than before the warm-up fix, from the out-of-line `m1_roi_end`). The first-build column was measured cold only, before the fix; cold runs were not affected by it.
- Cycles and IPC: 2.26 cycles per iteration for 8 integer operations plus the loop branch, IPC 3.99, below the expected ~6. No latency chain explains it (every chain is one 1-cycle add per iteration). Side test (temporary copy on the M1, deleted afterwards, not committed): with empty `__asm__("" : "+r"(t1), ...)` statements to stop the merging, gcc kept all 16 adds (19 instructions per iteration), which ran at 4.02 cycles per iteration, IPC 4.73. So the M1 sustains about 4-4.7 instructions per cycle on this kind of loop, not the 6 integer ALUs x 1 add each; which limit applies (ALU issue, rename or front-end fetch around the taken branch) cannot be told from the five counters we measure.
- Cold vs warm: the same (medians 9,255 vs 9,253; cycles 9,174-9,262 over all 10 runs), now with a real warm-up pass. Warm-up changes nothing because there is nothing to learn: no data in memory and one perfectly predictable loop branch whose single exit mispredict happens either way (one cold run showed 4, the rest 1). The earlier measurement (9,275 cold, 9,226 warm, both effectively cold) agrees within 0.5%.

## Verdict
OK WITH NOTES. After turning off vectorization, the loop is a scalar loop of independent integer adds inside the ROI, running at a steady 2.26 cycles per iteration (IPC 3.99) cold and warm, so it measures integer throughput as intended; but gcc legally merges the 16 source accumulators into 6 (not the 8 desc.txt names), and the M1 reaches about 4 instructions per cycle here, not the ~6 expected.
