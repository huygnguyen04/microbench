## Benchmark
Random control flow with stores: CCh's branch on a random 0/1 byte, but the taken arm also stores `arr[i]=t` ("Impossible to predict control + interaction with stores").

## Expected (written before measuring)
- Loop iterations per ROI: ITERS x STEP = 32 x 256 = 8,192 (zero = argc & 10000 = 0 for argc = 1). Only randArr[0..255] is read (the array has 16,384 char entries; 126 of the first 256 are 1), so the same 256-outcome pattern repeats 32 times, and 126 x 32 = 4,032 stores per ROI.
- Per iteration, if gcc keeps the branch: about 9 instructions, like CCh's compiled loop (ldrb, 6t before the branch, cbz/cbnz on the byte, 4t+3 or 6t-1, i++/cmp/loop branch) plus one `str` in the 1 arm (about half the iterations), and 2 branches (the data branch and the loop back-edge). The store makes it less likely than in CCh that gcc if-converts the branch into csel (it would have to store on both paths), but gcc might still do it, or sink the store into a conditional form; checked in step 3b.
- Mispredicts: the design intent is 0.5 per iteration (4,096 per ROI) for a fair coin. On the M1 I expect much less: the pattern is only 256 outcomes long and repeats 32 times, and CCh showed the M1 predictor learns a repeated 16K pattern after about two passes. So roughly the first pass or two mispredict (~128-250) plus the 32 inner-loop exits, then almost none: about 300 per ROI (0.04 per iteration), anywhere from ~150 to ~1,000; cold runs may be lower still, since the predictor keeps some of what it learned in the previous run.
- Cycles: about 4-4.5 per iteration. The t chain gives ~3-3.5 (CCe, the same arithmetic on predictable data, ran at 3.48), plus ~300 mispredicts x ~16 cycles / 8,192 = ~0.6. If the pattern were not learned (0.5 per iteration) it would be ~8-10 cycles. The stores should add little: they depend on t but nothing loads them back inside the loop (only `arr[zero]` after it), so they just drain from the store queue at 1 per 2 iterations; squashed wrong-path stores never reach the cache.
- IPC: about 2 (about 0.9-1.1 if the branch stays unpredictable).
- L1D load misses for the whole ROI: about 2-15 cold (the 256 bytes of randArr are 2 lines of 128 B; stores to arr are not loads; the rest from call and counter code, as in CCe), 0 warm.
- Limit: the t latency chain, plus mispredicts during the first pass or two. Risks: gcc if-converts the branch (defeats the test), or the M1 learns the short pattern so well that "impossible to predict" does not hold (not a porting problem, but it means the benchmark does not test what desc.txt says on this machine).

## Changes
none. The source builds and runs on ARM64 as it is. gcc 16.2 -O3 kept the data branch (`cbnz`), so the CCh empty-asm fix was not needed: unlike CCh and CCe, the 1 arm stores to `arr[i]`, and gcc does not if-convert a conditional store (it would have to store on both paths).

## Compiled loop
Inner loop (0x400c80-0x400ca0, 1 arm at 0x400c6c): `ldrb` randArr[i], 6t and 4t computed before the branch (`add w3,w1,w1,lsl #2; add w3,w1,w3; lsl w1,w1,#2`), then `cbnz w4`; the 1 arm does `add #3` and `str w1,[x7,x2,lsl #2]` (arr[i]=t), the 0 arm `sub w1,w3,#1`, each arm with its own i++/cmp/loop branch: 10 instructions when the byte is 1, 9 when it is 0, 2 branches either way. No vectorization, no csel.
The counted call to `loop` comes right after the two `__ioctl` calls (reset, start) and right before `m1_roi_end`, which stops the counters, so it is inside the ROI (a warm-up pass runs the same call and `m1_roi_end` longjmps back to `_setjmp` instead of stopping). The loop's instructions are the same as in the first build; only the address moved (by 0x40, from the m1_roi.h warm-up fix). It is the data-dependent branch with a store in one arm that desc.txt describes. loop() only reads randArr and writes arr (nothing in the loop reads arr), so warm and cold do the same work.

## Counters that matter
- **branch_mispredicts (0xcb)** is the main one: the test works ("impossible to predict") when it is near 0.5 per iteration (about 4,096 per ROI). Measured: 225 per ROI cold (a scrubbed, untrained predictor) and 9 warm, all conditional (cond_mispredicts 214 / 9, indirect and return 0), so on the M1 the test does not work as intended either way (see below).
- **int_stores (0x96)**: 4,035 = the 4,032 `str` of the 1 arm (126 ones x 32 passes) + 3 in the ROI code, cold and warm, exactly the disassembly; it counts retired stores only. **l1d_store_misses (0xc0)** 1 cold / 0 warm and **mem_order_violations (0xc4)** 0 show the stores themselves cause nothing: arr's 1 KB stays in L1D and nothing in the loop loads it back. So the "interaction with stores" has nothing to interact with once the branch is predicted.
- **branches (0x8d)**: 2 per iteration (16,456 per ROI) confirms the data branch is in the loop. **taken_branches (0x90)** 8,293 = the entry `b.ge` + 32 x 258 (one per iteration on either path, plus per pass the entry `b` and the 1 arm's exit `b.lt`; randArr[255] = 1) + 31 outer back-edges + 5 in the ROI code, and **int_loads** 8,197 = 8,192 `ldrb` + the `ldr` of arr[zero] + 4: both exactly the disassembly. **cycles** then show what the stores cost on top of CCe-like arithmetic: nothing measurable (warm 3.42 cycles per iteration vs CCe's 3.47).
- l1d_load_misses only checks that randArr's 2 lines stay in L1D (0); l1i_demand_misses 3 cold, 0 warm.
- Not recorded, by name only: store-unit uops (0xa7, only approximate in results/COUNTERS.md) would count squashed wrong-path stores, but with 9-225 mispredicts per ROI there are almost none to count.

## Expected vs measured
Medians of 5 runs per counter group, CPU 7 at 2.988 GHz, no multiplexing. Per-iteration values are divided by 8,192 iterations. Each counted run is preceded by the branch predictor scrub, so cold runs start from the same untrained predictor state and the order of the runs does not matter; warm has one uncounted pass first.

| Metric | Expected | Measured cold | Measured warm |
|---|---|---|---|
| Loop iterations per ROI | 8,192 | 8,192 | 8,192 |
| Instructions / iteration | ~9 | 9.51 (77,927) | 9.51 (77,927) |
| Branches / iteration | 2 | 2.01 (16,456) | 2.01 (16,456) |
| Mispredicts / iteration | 0.04 (~300 per ROI, 150-1,000); 0.5 by design | 0.027 (225; runs 201-229) | 0.0011 (9; runs 7-10) |
| Cycles / iteration | 4-4.5 | 3.75 (30,760) | 3.42 (27,990) |
| Stores retired (int_stores) per ROI | 4,032 + ROI code | 4,035 | 4,035 |
| L1D store misses per ROI | - | 1 | 0 |
| Memory-order violations per ROI | - | 0 | 0 |
| L1D load misses per ROI | 2-15 cold, 0 warm | 0 (runs 0-4) | 0 |
| IPC | ~2 | 2.53 | 2.78 |

Re-measured 2026-12-08 with 9 counter groups and the scrub (results/COUNTERS.md); previous medians (also scrubbed): cold 30,734 cycles, 216 mispredicts; warm 28,030 cycles, 10 mispredicts. Cycles within 0.2%; mispredicts +9 cold (+4%, runs 201-229 against 192-228 before) and -1 warm are run-to-run spread. Instructions and branches are identical. (Before the scrub: cold 27,944 cycles and 1 mispredict, the predictor remembering earlier runs.)

- Instructions: 9 + 126/256 (the 1 arm is one instruction longer) = 9.49 per iteration, plus ~170 for the outer loop, entry and counter code, gives exactly 77,927; identical cold and warm, as are branches and stores.
- Mispredicts: a truly cold (scrubbed) predictor mispredicts 225 per ROI, close to my expectation (~300). Per-pass check with the scrub (ITERS changed in a temporary copy on the M1, cold, medians of 5, earlier measurement): 1 pass 135 (about the 128 a fair coin gives on 256 outcomes), 2 passes 184, 4 passes 176, 32 passes 216. So the M1 learns the 256-long pattern within about two passes; the remaining ~30 over passes 3-32 (about 1 per pass) are most likely some of the 32 inner-loop exits (inference). Warm, after a 32-pass uncounted warm-up, the pattern and the exits are learned: 9, all conditional. The earlier guess that these few warm mispredicts were a return after the warm-up pass leaves `m1_roi_end` by longjmp is ruled out: return_mispredicts is 0 in every run. Even cold, 225 is 5% of the design intent (4,096 per ROI).
- Cycles: warm 3.42 per iteration, the t chain (1 arm: lsl + add, 2 cycles; 0 arm: shifted add + add + sub, ~4 cycles; ~3 on average; CCe 3.47). Cold takes 2,770 more cycles for 216 more mispredicts, about 13 cycles each, consistent with the M1's ~14-cycle penalty (an upper bound: part of the difference is the cold instruction cache after the scrub, 3 L1I demand misses). The 4,032 stores drain without stalling: no store misses, no ordering violations.
- L1D load misses: 0 cold (median) and 0 warm; randArr's 2 lines are most likely prefetched (not measured); they cost nothing measurable.

## Verdict
**PROBLEM.** (was OK WITH NOTES), judged against this criterion.

OK criterion: (1) the data branch is in loop() inside the ROI with the store `arr[i]=t` in its taken arm, not if-converted: `cbnz` and the arm's `str` in results/CCh_st.loop.s, 2 branches per iteration; (2) it is impossible to predict: conditional mispredicts >= 0.45 per iteration cold and warm, so the store often sits on a wrong path; (3) the stores retire: int_stores = the number of 1 outcomes (126 x 32 = 4,032) + the ROI code's 3; (4) the store's interaction is measured: a same-code control without the store gives the store's share of the mispredict cost.
- (1) pass: `cbnz w4` at 0x400c90, `str w1,[x7,x2,lsl #2]` at 0x400c70; 2.01 branches per iteration cold and warm.
- (2) fail: 0.026 cold (cond_mispredicts 214), 0.0011 warm (9).
- (3) pass: int_stores 4,035 cold and warm.
- (4) fail: no such control here, and with 9-225 mispredicts per ROI there is almost no wrong-path store to measure.

Why PROBLEM: conditions (2) and (4) fail. The 256-outcome pattern repeats 32 times and the M1 learns it within about two passes, so the stores sit on a mispredicted path only during the first two passes (cold) or almost never (warm); what remains is the t chain with predictable stores (3.42 cycles per iteration warm, no store misses, no ordering violations). The warm result is steady: the uncounted warm-up pass is itself 32 passes over the pattern.

Interpretation check: a reading that passes would need "impossible to predict" to mean only "branch on random data", or "interaction with stores" to mean only "a store in one arm"; but the description names the outcome, and a store can only interact with a mispredict if mispredicts happen. Using 256 of the 16,384 entries looks like the authors' choice of a short loop, not a request for a learnable pattern (inference: STEP = 256 also in CCa, CCe, CCm and CCl). Our reading is the only reasonable one. Use [CCh_st_m1](../CCh_st_m1/) for stores on mispredicted paths (0.5 mispredicts per iteration cold and warm, with a no-store control).
