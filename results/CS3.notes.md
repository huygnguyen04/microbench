## Benchmark
Control flow: a `switch(i)` with 30 case values (0..29) grouped into 10 arms of 3 values each, inside a loop where i runs 0..127, so the taken arm changes every third iteration ("Switch Case Statement of Size 10 -- Different case every third time"); i = 30..127 falls through to the (empty) default. On x86 this is a jump table, i.e. one indirect branch whose target changes every third execution.

## Expected (written before measuring)
- Loop iterations per ROI: zero = argc & 10000 = 0 for argc = 1, so the outer loop runs ITERS = 128 times and the inner loop i = 0..127, 128 x 128 = 16,384 executions of the switch. Per-iteration values are per inner iteration (per switch). STEP (30) is defined but not used. Only i = 0..29 (30 of 128 per pass) hit a case; the other 98 go to the empty default.
- How gcc compiles the switch: 30 dense case values (10 distinct arms), above gcc's ARM64 jump-table threshold of 11, so a jump table is expected without any flag: bounds check `cmp i,#29; b.hi` to the default, `ldrb` the offset, `adr; add; br`. Each arm does two different ALU ops on t, so no lookup-table / csel conversion. Risk: gcc's jump threading can prove that once i >= 30 the next i is also >= 30 and give the default range its own tiny loop without the bounds check (or even delete that empty loop, since it does nothing but count i to 128).
- Per iteration, case range (30 per pass): like CS1, ~10 instructions and 3 branches (b.hi not taken, br, b back). Default range (98 per pass): ~4-5 instructions (cmp, b.hi taken, i++, cmp, b.ne) and 2 branches; if threaded, ~3 instructions and 1 branch. Average: ~790 instructions and ~290 branches per pass, about 6 instructions and 2.2 branches per iteration (~100k instructions and ~37k branches per ROI); fewer if gcc threads the default range.
- Mispredicts: the indirect `br` sees 10 targets, each 3 times in a row, a period-30 sequence that a history-based indirect predictor should learn (CS1's period-10 sequence gave 1 mispredict per ROI). The hard branches are the transitions: i = 30 (bounds check flips to taken, but it follows a distinctive `br` history, so probably predicted) and the inner-loop exit at i = 128, after 98 identical default iterations, which needs ~200 branches of global history to see coming. Expect 0-1 mispredicts per pass, i.e. 0-128 per ROI (0-0.008 per iteration); cold adds a first-run learning cost of a few tens, partly remembered across runs.
- Cycles: case iterations about 5 cycles each (CS1 measured 5.17 for the same dispatch); default iterations about 1-2 cycles (one or two taken branches each, no data dependence beyond i++). Per pass ~30 x 5 + 98 x 1.5 = ~300 cycles plus up to one mispredict (~14), so about 2.3-2.8 cycles per iteration, ~40-46k cycles per ROI. IPC about 2-2.5.
- L1D load misses for the whole ROI: about 0-2 (only the jump table in .rodata, 30 bytes, one 128-byte line; no other memory).
- Limit: taken-branch / front-end throughput (indirect dispatch in the case range, the tight default loop in the rest) plus at most one loop-exit mispredict per pass; not memory, and not the 2-cycle t chain (it only runs in 30 of 128 iterations).

## Changes
- CS3/Makefile: added `CFLAGS+=--param case-values-threshold=5` before the include, the same fix as CS1. The expectation above was wrong about the threshold: gcc counts case clusters, not case values, and each `case a:case b:case c:` group is one range cluster, so this switch has 10 clusters, below gcc 16.2's ARM64 threshold of 11 (checked over ssh with `gcc -S`: `--param case-values-threshold=10` gives one `br`, 11 gives none). The first build was a compare-and-branch tree (split at 17, then 14/26, 8/23, ...) with no indirect branch, while x86 gcc (threshold 5) emits a jump table and one indirect `jmp`. The flag restores the x86 form; bench.c (work, sizes, iteration counts) is unchanged. The first build's numbers are kept in the table below.

## Compiled loop
Fixed build: the inner loop is `cmp w1,#29; b.ls` to the dispatch; default iterations (i >= 30) fall through to `add i; cmp #128; b.ne` (5 instructions, 2 branches, 1 taken). Case iterations do `ldrb` from the table in .rodata, `adr; add; br x2`, then `add/sub; add i; orr; b` back to the top (10 instructions, 3 branches, 2 taken). gcc did not thread or delete the empty default range. First build: compare tree; a default iteration walks it (`cmp #17; b.gt; cmp #26; b.gt; sub; cmp; b.hi; add; cmp; b.ne`, 10 instructions, 4 taken branches).
The counted `bl loop` comes right after the two `__ioctl` calls (reset, start) and before the stop `__ioctl`, so it is inside the ROI. It now tests a switch dispatched by one indirect branch whose target changes every third execution, as desc.txt says (plus 98 default iterations per pass that only exercise the bounds check). loop() takes argc by value and writes no memory, so warm measures the same input as cold.

## Counters that matter
- **branch_mispredicts (0xcb)** is the main one: can the predictor follow an indirect branch whose target repeats 3 times and then changes, over a period of 30, and see the inner-loop exit coming after 98 identical default iterations? "Worked" means ~0 per pass. Measured: 1 per ROI (first cold run 47), so both are learned. The first build (no indirect branch) missed ~1 per pass (129 per ROI), almost certainly the loop exit, whose 98 default iterations there are 392 branches long instead of 196 (inferred, not measured per branch).
- **branches (0x8d)**: 2.24 per iteration (36,743 per ROI) confirms the jump-table form (30 x 3 + 98 x 2 per pass); 4.20 was the compare tree. **cycles** show the cost: 2.21 per iteration.
- l1d_load_misses only checks that memory plays no role (2: the 30-byte jump table at 0x4760f4 straddles a 128-byte line boundary).
- Not measured yet, by name only: indirect-branch mispredicts (to separate the `br` from the conditional branches), taken branches, and front-end redirect / fetch-bubble events, which would split the cycles between the dispatch and the default loop.

## Expected vs measured
Medians of 5 runs per counter group, CPU 7 at 2.988 GHz, no multiplexing. Per-iteration values are divided by 16,384 switch executions (inner iterations, 128 x 128). Order: first build cold (its first runs on the M1), first build warm, then the fixed build cold and warm. Warm = one uncounted pass of the ROI first.

| Metric | Expected | First build cold (compare tree) | First build warm | Measured cold | Measured warm |
|---|---|---|---|---|---|
| Loop iterations per ROI | 16,384 | 16,384 | 16,384 | 16,384 | 16,384 |
| Instructions / iteration | ~6 | 10.43 (170,906) | 10.43 (170,906) | 6.20 (101,658) | 6.20 (101,658) |
| Branches / iteration | ~2.2 | 4.20 (68,743) | 4.20 (68,743) | 2.24 (36,743) | 2.24 (36,743) |
| Mispredicts / iteration | 0-0.008 (0-128 per ROI) | 0.0082 (135; runs 368, 142, 135, 130, 129) | 0.0079 (129; runs 129-130) | 0.00006 (1; runs 47, 4, 1, 1, 1) | 0.00006 (1; runs 2, 1, 1, 1, 1) |
| Cycles / iteration | 2.3-2.8 | 4.24 (69,543) | 4.21 (69,017) | 2.21 (36,218) | 2.21 (36,216) |
| L1D load misses per ROI | 0-2 | 0 | 0 | 2 | 2 |
| IPC | 2-2.5 | 2.46 | 2.48 | 2.81 | 2.81 |

- Instructions: per pass 30 x 10 + 98 x 5 = 790, plus 4 for the outer loop, x 128 = 101,632, plus entry code = 101,658. Branches: (30 x 3 + 98 x 2 + 1) x 128 = 36,736 + 7 = 36,743. Both match the expectation and are identical cold and warm.
- Mispredicts: 1 per ROI, the bottom of the expected range; the loop exit at i = 128 is predicted, so the M1's history covers the ~200-branch default stretch. The first cold run (47) shows the learning; later runs start already trained (the predictor keeps what it learned across runs, see PORTING_PROMPT Notes), so cold median equals warm.
- Cycles: 283 per pass. If case iterations cost CS1's 5.17 cycles (155 per pass), the 98 default iterations take ~128, about 1.3 cycles each (one taken branch per iteration); this split is inferred, not measured. Slightly faster than expected, hence IPC 2.8 rather than 2-2.5.
- L1D misses: 2 both cold and warm (CS1 also showed 1 warm); the table spans two lines. Why warm-up does not remove them is not clear (inferred: something between ROI passes, such as the ioctl calls, may evict or the counter may count more than demand misses); it is 2 per ROI and does not matter here.
- Warm-up changed almost nothing for either build: the cold runs after the first were already trained.

## Verdict
OK WITH NOTES. With the x86 jump-table threshold restored (same flag as CS1), the ROI runs a 30-value switch dispatched by one indirect branch inside the ROI; the M1 predicts the every-third-time target change and the loop exit almost perfectly (1 mispredict per ROI after a first-run 47), at 2.21 cycles per iteration. Without the flag gcc's ARM64 default builds a compare tree with no indirect branch, which also mispredicts the inner-loop exit once per pass (first-build columns).
