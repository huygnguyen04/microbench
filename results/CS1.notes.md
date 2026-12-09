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
- **indirect_mispredicts (0xc6)** is the main one: it counts the mispredicted `br` dispatches directly (the loop has no `blr`, and return_mispredicts is 0). A predictor that only remembers the last target per branch would miss every dispatch (~640 per ROI); a history-based indirect predictor learns the period-10 sequence, giving ~0. Measured: 15 per ROI cold in every run (the learning, from the same untrained predictor) and 3-4 warm, so the M1 learns the sequence within the first pass or two of the 64. The other mispredicts are conditional (2 cold, 4-7 warm: the pass-loop `b.ne`).
- **taken_branches (0x90)** 1,284 = 64 passes x 20 (10 `br` + 9 `b` back to the dispatch + the pass-loop `b.ne`) - 1 (the last `b.ne` falls through) + 5 in the ROI code, exactly the disassembly; **int_loads** 644 = 640 jump-table `ldrb` + 4. So every iteration runs one indirect dispatch, through a table, as on x86.
- **branches (0x8d)**: 3 per iteration (1,929 per ROI) confirms the jump-table form; 4.8 per iteration (3,079) was the compare tree. **cycles** show what a predicted indirect dispatch costs: about 5 per iteration (5.29 cold, 4.93 warm).
- l1d_load_misses 1 cold (the jump-table line) / 0 warm and l1i_demand_misses 4 cold / 0 warm rule out misses as the reason for the ~5 cycles warm.
- Not recorded, by name only: front-end fetch-bubble / redirect events, which would show where the ~3 cycles per iteration beyond the t chain go; no validated Firestorm event for them is in results/COUNTERS.md.

## Expected vs measured
Medians of 5 runs per counter group, CPU 7 at 2.988 GHz, no multiplexing. Per-iteration values are divided by 640 switch executions (inner iterations). Order: first build cold (its first runs on the M1), first build warm, then the fixed build cold and warm, each fixed-build run preceded by the branch predictor scrub. Warm = one uncounted pass of the ROI first.

| Metric | Expected | First build cold (compare tree, before the scrub) | First build warm (before the scrub) | Measured cold | Measured warm |
|---|---|---|---|---|---|
| Loop iterations per ROI | 640 | 640 | 640 | 640 | 640 |
| Instructions / iteration | 9-11 | 11.64 (7,448) | 11.64 (7,448) | 10.26 (6,567) | 10.26 (6,567) |
| Branches / iteration | 4 (jump table), 4-5 (tree) | 4.81 (3,079) | 4.81 (3,079) | 3.01 (1,929) | 3.01 (1,929) |
| Taken branches per ROI | 2-3 per iteration | - | - | 1,284 | 1,284 |
| Mispredicts / iteration | ~0 (10-40 per ROI cold, 0-10 warm) | 0.009 (6; runs 56, 12, 6, 2, 1) | 0.002 (1; all runs 1) | 0.027 (17; runs 17-19) | 0.011 (7; runs 6-10) |
| Indirect mispredicts per ROI | - | - | - | 15 (all runs 15) | 4 (runs 3-4) |
| Cycles / iteration | ~3 warm, 4-6 cold | 5.01 (3,208) | 4.95 (3,169) | 5.29 (3,385) | 4.93 (3,155) |
| L1D load misses per ROI | 0-2 | 1 | 0 | 1 | 0 |
| IPC | ~3 warm, 2 cold | 2.32 | 2.35 | 1.94 | 2.08 |

Re-measured 2026-12-08 with 9 counter groups and the scrub (results/COUNTERS.md); previous medians (also scrubbed): cold 3,388 cycles, 18 mispredicts; warm 3,153 cycles, 7 mispredicts. All within 0.1% (cycles) and 1 mispredict, run-to-run noise; instructions and branches are identical. The first-build columns were measured before the scrub.

- Instructions: per inner pass, 9 cases x 10 + case 9 (6 dispatch + 5 + 1 `mov` to restart i) = 102; x 64 = 6,528, plus entry and counter code = 6,567. Branches: 30 per pass x 64 = 1,920 + 9 = 1,929. One branch fewer per iteration than expected because gcc folded the inner-loop test into case 9. Identical cold and warm.
- Mispredicts: with the scrub every cold run starts from the same untrained predictor, so the learning of the 10-target sequence shows in every cold run: 15 indirect (the `br`) + 2 conditional, inside the expected 10-40. Warm 7: 3-4 indirect plus a few conditional; the earlier guess that the warm remainder was a return mispredicted after the warm-up pass leaves `m1_roi_end` by longjmp is ruled out (return_mispredicts 0 in every run). The 10-target sequence is far below the ~256-384 targets the M1 was measured to learn.
- Cycles: 5.29 per iteration cold and 4.93 warm, not ~3. The t chain is 2 cycles, and warm there are only 3-4 indirect mispredicts, no L1D misses and no L1I misses, so the remaining ~3 cycles are most likely a front-end cost of the 2 taken branches per iteration, in particular the indirect `br` (inferred: a predicted indirect target may come from a slower predictor than a direct taken branch; not measured). CF1 ran 3 direct taken branches per iteration in about 4.7 cycles, so direct taken branches alone do not explain it. Under the same unscrubbed conditions the compare tree was slightly faster cold than the jump table (5.01 vs 5.23 cycles, IPC 2.3) despite more branches.
- Warm-up saves 230 cycles (3,385 to 3,155, 7%), 11 indirect mispredicts, the L1D miss and 4 L1I misses: the jump-table line and the code are cached and the target sequence is learned.

## Verdict
**OK.** (was OK WITH NOTES), judged against this criterion.

OK criterion: (1) the switch is dispatched by one indirect branch through a jump table in loop() inside the ROI, as x86 gcc emits it: a `br` in results/CS1.loop.s and taken_branches = 2 per dispatch (1,284 per ROI); (2) the target changes every dispatch: 10 distinct case targets in order 0..9, 640 dispatches per ROI (code and instruction count); (3) the changing target is exercised but not mispredicted once learned, so the dispatch cost is what is measured: warm indirect mispredicts <= 0.05 per dispatch (<= 32 per ROI). Assumption: the description does not say whether the authors expected the case sequence to be predicted; (3) assumes it is, since the sequence is deterministic (period 10) and its sibling CS3 ("different case every third time") varies only how often the target changes.
- (1) pass: `ldrb; adr; add; br x1` at 0x400c58-0x400c64; taken_branches 1,284 cold and warm, exactly 2 per dispatch plus the ROI code.
- (2) pass: cases at 10 distinct addresses, 6,567 instructions = 64 passes x 102 + 39, identical cold and warm.
- (3) pass: indirect mispredicts 15 cold (0.023 per dispatch, the learning of the scrubbed predictor) and 4 warm (0.006).

Why OK: every condition passes cold and warm. The previous caveats were the Makefile flag that restores the jump table (a Change, not a caveat) and a speed slower than expected; the new counters show that speed is not mispredicts or cache misses (4 indirect mispredicts, 0 L1D and 0 L1I misses warm), so 4.93 cycles per dispatch is a result for a simulator to match, apparently a front-end cost of the predicted indirect branch (inference), not a defect of the test. Without the flag gcc's ARM64 default builds a compare tree with no indirect branch (first-build column).
