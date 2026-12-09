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
- branches (1 per iteration) and branch_mispredicts (1 cold) confirm loop control is cheap; taken_branches 4,100 = 4,095 taken `b.ne` + 5 ROI, matching the code: one taken branch per 9 instructions. int_loads 4, int_stores 3 (the ROI's own code) and l1d_load_misses 0: no memory access.
- The integer ALU event 0x97 (validated in results/COUNTERS.md on this benchmark, not recorded by run_m1.sh) counted 32,798 = 32,786 + 12 ROI: 8 per iteration (6 accumulator adds, `add`, `cmp`), so the loop sustains 3.54 integer ALU operations per cycle, well below Firestorm's 6 integer ALUs. EI_m1 (8 accumulators, unrolled 4 times, one taken branch per 38 instructions) reaches 6.0 per cycle, so the cap here comes with the short loop body around one taken branch, not the ALU count (inferred from those two points; the front-end mechanism is not identified by our counters).

## Expected vs measured
Medians of 5 runs per counter group (9 groups, 45 runs per JSON), CPU 7 at 2.988 GHz, no multiplexing, branch predictor scrubbed before each run. Per-iteration values are divided by 4,096 source iterations. "First build" is the vectorized -O3 build before the fix (cold, unscrubbed). Warm = one uncounted pass of the ROI first.

| Metric | Expected | First build, vectorized (cold) | Measured cold | Measured warm |
|---|---|---|---|---|
| Loop iterations per ROI | 4,096 | 2,048 vector passes (2 iterations each) | 4,096 | 4,096 |
| Instructions / iteration | ~19 (16 adds) | 4.52 (18,500) | 9.01 (36,911) | 9.01 (36,911) |
| Branches / iteration | 1 | 0.50 (2,056) | 1.00 (4,104) | 1.00 (4,104) |
| Taken branches / iteration | 1 | not measured | 1.00 (4,100) | 1.00 (4,100) |
| Mispredicts / iteration | ~0 (~1 per ROI) | 0.0007 (3) | 0.0002 (1; runs 3, 3, 1, 1, 1) | 0.0020 (8; runs 5-8) |
| Cycles / iteration | ~3 | 1.21 (4,946) | 2.26 (9,257) | 2.27 (9,279) |
| L1D load misses per ROI | ~0 | 3 | 0 | 0 |
| IPC | ~6 | 3.74 | 3.99 | 3.98 |

Re-measured 2026-12-08 with 9 counter groups and the scrub (results/COUNTERS.md); previous medians (no scrub): cold 9,255 cycles, 1 mispredict; warm 9,253 cycles, 1 mispredict.

- Instructions: 9 per iteration instead of 19 because gcc merged the 16 accumulators into 6 (see Compiled loop); the remaining 47 instructions and 8 branches per ROI are the call, the loop prologue/epilogue and the counter start/stop code (including the out-of-line `m1_roi_end`).
- Cycles and IPC: 2.26 cycles per iteration for 8 integer operations plus the loop branch, IPC 3.99, below the expected ~6. No latency chain explains it (every chain is one 1-cycle add per iteration). Side test (temporary copy on the M1, deleted afterwards, not committed): with empty `__asm__("" : "+r"(t1), ...)` statements to stop the merging, gcc kept all 16 adds (19 instructions per iteration), which ran at 4.02 cycles per iteration, IPC 4.73. EI_m1 later showed that the same kind of adds run at IPC 6.0 when one taken branch covers 38 instructions, so the ~4-4.7 cap belongs to short loop bodies, not to the integer ALUs (inferred).
- Cold vs warm: cold runs 9,136-9,295, warm 9,238-9,323 (medians +0.0% and +0.3% on before). Warm-up changes nothing measurable: no data in memory and one perfectly predictable loop branch; the 3 cold L1I demand misses (0 warm) are loop()'s first fetch.
- Warm mispredicts: 8 instead of 1, all conditional (return and indirect 0). Every warm run of the simple loops shows 8-10 since the scrub (ED1 10, EF 8, EM1 9, EM5 9), against 1-2 before it, so they come with the scrub (inferred; where in the ROI is not determined). They may be the ~20 cycles warm is now slower than cold (inferred).

## Verdict
**PROBLEM.**
OK criterion (from the description "Integer Execution -- 8 Independent computations per iteration" and the code): (1) loop() inside the ROI does 8 distinct, independent scalar integer adds per iteration (results/EI.loop.s; no NEON, no merged accumulators); (2) throughput-bound: >= 5 integer ALU operations per cycle (Firestorm has 6 integer ALUs); (3) loop control and memory do not interfere: <= 0.01 mispredicts per iteration and 0 L1D load misses.
- (1) **fail**: 6 distinct adds per iteration (gcc merged the 16 source accumulators, whose start values repeat, into 6 sums), scalar after `-fno-tree-vectorize`.
- (2) **fail**: 3.54 cold, 3.53 warm integer ALU ops per cycle (8 per iteration, counted by 0x97 in results/COUNTERS.md, / 2.260 and 2.265 cycles); the short loop body (one taken branch per 9 instructions) sets the rate, not the ALUs.
- (3) pass: 0.0002 cold, 0.0020 warm mispredicts per iteration; 0 L1D load misses.

Changed from OK WITH NOTES because the narrow criterion fails on conditions 1 and 2. After turning off vectorization the loop is a scalar loop of independent integer adds inside the ROI, at a steady 2.26 cycles per iteration (IPC 3.99) cold and warm, but it has 6 merged accumulators instead of 8 and runs at 3.5 integer operations per cycle, a limit of its short loop body, so it does not measure integer execution throughput. Use [EI_m1](../EI_m1/) for 8 independent adds per iteration and the integer ALU throughput limit.
Interpretation check: a reading that ignores the exact count ("many independent adds") would let condition 1 pass with 6 chains, but condition 2 still fails: "Integer Execution" with independent computations (the throughput sibling of ED1/EM1's latency chains) cannot reasonably mean a rate set by the loop's taken branch, and EI_m1, with the same kind of adds and a longer body, reaches 6.0 per cycle. The source's 16 accumulators (more than the 8 named) also suggest the authors wanted at least 8 distinct chains. Nothing needs warming, so more warm-up passes are not expected to change it.
