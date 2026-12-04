## Benchmark
Control flow: a 10-way `switch(i)` inside a loop where i runs 0..9, so every iteration takes a different case than the one before ("Switch Case Statement of size 10 -- Different Case each time"); on x86 this is normally a jump table, i.e. one indirect branch whose target changes every iteration.

## Expected (written before measuring)
- Loop iterations per ROI: ITERS x STEP = 64 x 10 = 640 executions of the switch (zero = argc & 10000 = 0 for argc = 1, so the inner loop runs i = 0..9). Per-iteration values are per inner iteration (per switch).
- How gcc compiles the switch: 10 dense cases, so on x86 a jump table. On ARM64, gcc's jump-table threshold is about 11 cases at -O2/-O3 with generic tuning, so with 10 cases it may instead emit a compare-and-branch tree (about 3-4 conditional branches to reach a case). Each case does two different ALU ops on t (`t+=c; t|=d`), so a lookup table / csel version is unlikely (the switch-conversion pass only handles constant assignments).
- Per iteration with a jump table: about 9-11 instructions (bounds check `cmp; b.hi`, `ldrb` from the table, `adr`, `add`, `br`, the two ALU ops, `b` to the join, i++, cmp, loop branch), 4 branches (bounds check, `br`, `b`, back-edge). With a compare tree: about 9-12 instructions and 4-5 branches (2-4 compares to the case, its `b` to the join, the back-edge).
- Mispredicts: about 0 per iteration warm. The sequence of cases repeats with period 10 and the inner loop exits every 10 iterations, both patterns a history-based predictor learns quickly (an indirect predictor indexed by global history should learn the 10 targets; the M1 was measured to learn 256-384 targets in sequence). Cold: learning costs perhaps 10-40 mispredicts per ROI (the first pass or two of the 10 targets), partly remembered across runs; warm: ~0-10.
- Cycles: the t chain is 2 single-cycle ops per iteration (2 cycles), but each iteration has 2-3 taken branches (`br`, `b` to the join, back-edge), and Firestorm takes about one taken branch per cycle, so about 3 cycles per iteration warm (~2,000-2,500 per ROI). Cold adds the learning mispredicts (~14 cycles each) and first-fetch misses: maybe 4-6 per iteration.
- IPC: about 3 warm, 2 cold.
- L1D load misses for the whole ROI: about 0-2 (only the jump table in .rodata, one 128-byte line, if gcc emits one; no other memory).
- Limit: taken-branch throughput and the 2-cycle t chain, not mispredicts and not memory (the case sequence is fully predictable). Risks: gcc emitting a compare tree instead of a jump table (still branches, but no indirect branch, so a different test than on x86), or unrolling the inner loop and threading i through the switch so the dispatch disappears (zero comes from argc, so gcc cannot know the trip count, which makes this unlikely).

## Changes
- CS1/Makefile: added `CFLAGS+=--param case-values-threshold=5` before the include. gcc 16.2 -O3 on ARM64 did not build a jump table for the 10-case switch (its ARM64 default threshold is 11: `--param case-values-threshold=10` gives a table, 11 or the default 0 does not). The first build was a compare-and-branch tree split at 5, then 2 / 8, 9, with cases 1 and 6/7 merged by `csel`, so there was no indirect branch at all, while x86 gcc (threshold 5) emits the jump table and one indirect `jmp` per iteration. A switch whose target changes every iteration is a test of indirect-branch prediction, so the flag restores the x86 form. bench.c (work, sizes, iteration counts) is unchanged; the flag only changes how the switch is dispatched. The first build's numbers are kept in the table below.

## Compiled loop
Fixed build (0x400c50-0x400d0c): `cmp w2,#9; b.hi` (bounds check, never taken), `ldrb` the byte offset from the table in .rodata, `adr; add`, `br x1`; each case is `add/sub; add i; orr; b 0x400c50`, so 10 instructions and 3 branches (b.hi, br, b) per iteration, 2 of them taken. gcc dropped the separate i<10 test: it knows i<=9 after every case but 9, and case 9 ends the inner pass itself (outer-loop `cmp; b.ne`). First build: the compare tree described in Changes, 11.6 instructions and 4.8 branches per iteration, no `br`.
The counted `bl loop` comes right after the two `__ioctl` calls (reset, start) and before `m1_roi_end`, which stops the counters, so it is inside the ROI. It now tests a switch dispatched by one indirect branch whose target changes every iteration, as desc.txt says. loop() takes argc by value and writes no memory, so warm measures the same input as cold.

## Counters that matter
- **branch_mispredicts (0xcb)** is the main one: the test asks whether the predictor can follow an indirect branch whose target changes every time. A predictor that only remembers the last target per branch would miss every iteration (~640 per ROI); a history-based indirect predictor learns the period-10 sequence, giving ~0. Measured with the scrub: 18 per ROI cold (the learning, from the same untrained predictor in every run) and 7 warm, so the M1 learns it within the first pass or two of the 64.
- **branches (0x8d)**: 3 per iteration (1,929 per ROI) confirms the jump-table form; 4.8 per iteration (3,079) was the compare tree. **cycles** show what a predicted indirect dispatch costs: about 5 per iteration (5.29 cold, 4.93 warm).
- l1d_load_misses only checks memory plays no role (1 cold: the jump-table line; 0 warm).
- Not measured yet, by name only: indirect-branch mispredicts (to separate the `br` from the other branches), taken branches, and front-end fetch-bubble / redirect events, which would show where the ~3 cycles per iteration beyond the t chain go.

## Expected vs measured
Medians of 5 runs per counter group, CPU 7 at 2.988 GHz, no multiplexing. Per-iteration values are divided by 640 switch executions (inner iterations). Order: first build cold (its first runs on the M1), first build warm, then the fixed build cold and warm. Warm = one uncounted pass of the ROI first.

| Metric | Expected | First build cold (compare tree, before the scrub) | First build warm (before the scrub) | Measured cold | Measured warm |
|---|---|---|---|---|---|
| Loop iterations per ROI | 640 | 640 | 640 | 640 | 640 |
| Instructions / iteration | 9-11 | 11.64 (7,448) | 11.64 (7,448) | 10.26 (6,567) | 10.26 (6,567) |
| Branches / iteration | 4 (jump table), 4-5 (tree) | 4.81 (3,079) | 4.81 (3,079) | 3.01 (1,929) | 3.01 (1,929) |
| Mispredicts / iteration | ~0 (10-40 per ROI cold, 0-10 warm) | 0.009 (6; runs 56, 12, 6, 2, 1) | 0.002 (1; all runs 1) | 0.028 (18; runs 19, 18, 17, 18, 17) | 0.011 (7; runs 7, 7, 7, 7, 9) |
| Cycles / iteration | ~3 warm, 4-6 cold | 5.01 (3,208) | 4.95 (3,169) | 5.29 (3,388) | 4.93 (3,153) |
| L1D load misses per ROI | 0-2 | 1 | 0 | 1 | 0 |
| IPC | ~3 warm, 2 cold | 2.32 | 2.35 | 1.94 | 2.08 |

Re-measured with the branch predictor scrub before every run (bp_scrub/REPORT.md, commit 7a862ae); the previous unscrubbed medians were: cold 3,344 cycles and 1 mispredict (runs 18, 5, 1, 1, 1), warm 3,188 cycles and 2 mispredicts; L1D misses 1 cold and 0 warm, unchanged. The first-build columns were measured before the scrub.

Re-measured after the warm-up fix in m1_roi.h (commit 81ca23c): the earlier warm run skipped the warm-up pass.

- Instructions: per inner pass, 9 cases x 10 + case 9 (6 dispatch + 5 + 1 `mov` to restart i) = 102; x 64 = 6,528, plus entry and counter code = 6,567. Branches: 30 per pass x 64 = 1,920 + 9 = 1,929. One branch fewer per iteration than expected because gcc folded the inner-loop test into case 9. Identical cold and warm.
- Mispredicts: with the scrub every cold run starts from the same untrained predictor, so the learning of the 10-target sequence now shows in every cold run: 17-19 mispredicts, inside the expected 10-40 and the same as the old first cold run (18). Before the scrub, later cold runs started already trained by the runs before them, so the cold median was 1. Warm 7 (old 2): the sequence is learned in the warm-up pass, and the 7 that remain are likely the 5-12 mispredicts warm runs show in almost every directory with the scrub (inferred: the uncounted pass leaves `m1_roi_end` by longjmp, so a return is mispredicted after the scrub reset the return predictor). The 10-target sequence is far below the ~256-384 targets the M1 was measured to learn.
- Cycles: 5.29 per iteration cold and 4.93 warm, not ~3. The t chain is 2 cycles and almost nothing is mispredicted or missed, so the remaining ~3 cycles are most likely front-end cost of the 2 taken branches per iteration, in particular the indirect `br` (inferred: a predicted indirect target may come from a slower predictor than a direct taken branch; not measured). CF1 ran 3 direct taken branches per iteration in about 4.8 cycles, so direct taken branches alone do not explain it. Under the same unscrubbed conditions the compare tree was slightly faster cold than the jump table (5.01 vs 5.23 cycles, IPC 2.3) despite more branches.
- The 17 learning mispredicts are cheap: cold cycles rose only 44 (3,344 to 3,388, 1%) with the scrub, and the old first cold run (18 mispredicts) took 3,378 against ~3,340 for the trained ones (cause not determined).
- Warm-up saves 235 cycles (3,388 to 3,153, 7%), 11 mispredicts and the one L1D miss: the jump-table line and the code are cached and the target sequence is learned. The first-build warm column was measured before the warm-up fix, so it is effectively another cold run.

## Verdict
OK WITH NOTES (unchanged by the scrub re-measurement). With the x86 jump-table threshold restored, the ROI runs a real 10-way switch dispatched by one indirect branch inside the ROI; the M1 learns the changing target within a pass or two and then predicts it almost perfectly (18 mispredicts per ROI cold from the scrubbed predictor, 7 warm, out of 640 dispatches), so "different case each time" costs almost no mispredicts. Speed is about 5 cycles per iteration (5.29 cold, 4.93 warm) rather than the expected ~3, apparently a front-end cost of the predicted indirect branch; without the Makefile flag gcc's ARM64 default builds a compare tree with no indirect branch (first-build column).
