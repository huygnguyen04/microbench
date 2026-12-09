## Benchmark
M1 version of CCh_st, "Impossible to predict control + interaction with stores": CCh's branch on a random 0/1 byte with a store `arr[i]=t` in the taken arm, here on outcomes that never repeat within a run (CCh_st reread one 256-outcome pattern 32 times and the M1 learned it in two passes), so the stores really sit on mispredicted paths.

## Expected (written before measuring)
- Code (preview build with gcc 16.2 -O3 on the M1, temp folder deleted): the inner loop is CCh_st's, instruction for instruction: `ldrb` r[i], 6t and 4t before the branch, `cbnz`; the 1 arm `add #3; str w1,[x7,x2,lsl #2]` (arr[i]=t), the 0 arm `sub #1`, each arm with its own i++/cmp/loop branch: 10 instructions when the byte is 1, 9 when 0, 2 branches. gcc keeps the branch (it does not if-convert a conditional store). New outside the inner loop: about 12 instructions at entry that pick the segment.
- Loop iterations per ROI: 32 x 256 = 8,192, as CCh_st. Each segment holds exactly 4,096 ones: instructions 8,192 x 9.5 = 77,824 plus about 190 (outer loop, entry, counter code; CCh_st had 185), about 78,020; branches 16,384 plus about 75, about 16,460; identical cold and warm.
- Mispredicts: 0.5 per iteration cold and warm: 4,096 per ROI, give or take about 45, plus up to 32 inner-loop exits, plus about 5-12 warm. CCh_st had 216 cold, 10 warm.
- Stores: int_stores = 4,096 (one per 1 outcome) + 1 (`pass`) + 3 (ROI code) = about 4,100, identical cold and warm (it counts retired stores only, so wrong-path stores are not in it). l1d_store_misses about 0: arr (8 KB) is written by memset right before the ROI, so its 8 lines are in L1D. mem_order_violations 0: nothing in the loop loads arr.
- Cycles: the control (-DPREDICTABLE: 0,1,0,1,..., same code and arm mix, learned) should run like CCh_st warm, about 3.4-3.6 cycles per iteration (the t chain). Each mispredict adds about 14-17 cycles, so about 10.5-12 cycles per iteration, 86K-98K per ROI, IPC about 0.8-0.9.
- Interaction with stores: a squashed store never leaves the store queue, so I expect the store to add nothing to the penalty: the penalty per mispredict with the store (vs -DPREDICTABLE) should equal the one without it (-DNOSTORE vs -DNOSTORE -DPREDICTABLE) and CCh_m1's within about 1 cycle.
- Cold = warm within 1-2%. L1D load misses about 0-64 (the 8 KB segment; the prefetcher should hide most).
- Limit: branch mispredicts.

## Changes
New directory CCh_st_m1, started as a copy of CCh_st (bench.c, Makefile; CCh_st is unchanged). Differences, all in bench.c (comment at its top; Makefile unchanged):
- The outcomes come from `char randArr[8 x 8,192]` (64 KB), filled in main() before ROI_BEGIN(): each 8,192-byte segment gets exactly 4,096 ones, then a Fisher-Yates shuffle driven by splitmix64 from a fixed seed. CCh_st read only randArr[0..255] 32 times, a 256-outcome pattern the M1 learned within two passes (216 mispredicts per ROI cold, 10 warm, against 4,096 for a fair coin).
- loop() reads segment `pass++ % 8` once, in order (`r[iter*STEP + i]`): segment 0 in a cold run, segment 1 in the counted pass of a warm run, so no outcome repeats within a run. Same 8,192 iterations per pass; the store still goes to `arr[i]`, i = 0..255, the same 1 KB as in CCh_st.
- `memset(arr, 0, sizeof arr)` before ROI_BEGIN(): CCh_st's first store to the never-written .bss array took a page fault inside the cold ROI (zero-page rule, PORTING_PROMPT step 3d). `pass` is set to 0 there too.
- Exactly half ones per segment, so cold and warm count the same instructions and the same 4,096 stores.
- rand_arr_args.txt is not copied: randArr.h is no longer used.
- `-DPREDICTABLE` (0,1,0,1,...), `-DNOSTORE` (the store replaced by an empty asm, which keeps gcc from turning the branch into csel) and `-DNSEG=1` are build switches for the controls below; the committed build defines none.

## Compiled loop
The inner loop (0x400e7c-0x400e98, the 1 arm at 0x400e68) is CCh_st's instruction for instruction: `ldrb w4,[x5,x2]`, 6t and 4t computed before the branch, `cbnz w4`; the 1 arm `add w1,w1,#3; str w1,[x7,x2,lsl #2]` (arr[i]=t) then i++/cmp/`b.lt`, the 0 arm `sub w1,w3,#1` then i++/cmp/`b.ge`: 10 or 9 instructions, 2 branches. No csel. The entry adds about 12 instructions that pick the segment.
The counted `bl loop` comes right after the two `__ioctl` calls (reset, start) and right before `bl m1_roi_end`, so it is inside the ROI. loop() writes arr but never reads it inside the loop (only arr[zero] after it), so warm and cold do the same work. It is the unpredictable branch with a store in one arm that the original description names, and now the store sits on a mispredicted path every time the 0 outcome is predicted as 1.

## Counters that matter
- **cond_mispredicts / branch_mispredicts**: the test works at 0.5 per iteration (4,096 per ROI) cold and warm: measured 4,113 / 4,144 cold, 4,129 / 4,113 warm (indirect and return mispredicts 0 in every run).
- **cycles** against the predictable control give the penalty per mispredict, and the same pair without the store (-DNOSTORE) shows what the store adds to it: **14.2 cycles with the store (14.1 warm), 14.1 without**.
- **int_stores (0x96)**: 4,100 = 4,096 retired `str` to arr + `pass` + 3 in the counter code, identical cold, warm and in the control; with -DNOSTORE 4. It counts retired stores only, so the wrong-path stores (about one per mispredict that predicted the 1 arm) never appear in it, as expected for squashed stores. **int_loads** 8,198 = 8,192 `ldrb` + `pass` + arr[zero] + 4, exactly the disassembly.
- **l1d_store_misses (0xc0)**: 0-6 per ROI (arr is in L1D after the memset); **mem_order_violations (0xc4)**: 0 in every run, cold and warm (nothing in the loop loads arr, so the memory-dependence predictor never has a decision to make, and its cross-process state does not matter here). l1d_writebacks 46 cold / 31 warm (64 B halves) are dirty data of the fill and memset leaving L1D, too few to matter.
- taken_branches 8,269 cold / 8,263 warm = 8,229 + 2 for each 256-byte block whose last byte is 1 (20 of 32 cold, 17 warm, as the counts imply; the data was not checked).
- Not recorded, by name only: store-unit uops (0xa7, speculative and only approximate in results/COUNTERS.md) would count the squashed wrong-path stores directly.

## Expected vs measured
Medians of 5 runs per counter group, CPU 7 at 2.988 GHz, no multiplexing, branch predictor scrubbed before every run. Per iteration = per execution of the inner loop body, 8,192 per ROI in every column. Original = results/CCh_st.json / CCh_st.warm.json (also scrubbed). The three controls were temporary copies (built with -DPREDICTABLE, -DNOSTORE, and -DNOSTORE -DPREDICTABLE), measured with measure_on_m1.sh before the 9-group re-measurement and deleted with their results; they were not re-measured.

| Metric | Original CCh_st cold / warm | Expected | Measured cold | Measured warm | -DPREDICTABLE cold / warm | -DNOSTORE cold / warm | -DNOSTORE -DPREDICTABLE cold / warm |
|---|---|---|---|---|---|---|---|
| Loop iterations per ROI | 8,192 | 8,192 | 8,192 | 8,192 | 8,192 | 8,192 | 8,192 |
| Instructions / iteration | 9.513 / 9.513 | 9.5 (~78,020) | 9.526 (78,037) | 9.526 (78,037) | 9.526 / 9.526 | 9.026 / 9.026 | 9.026 / 9.026 |
| Branches / iteration | 2.009 / 2.009 | 2.01 | 2.009 (16,456) | 2.009 (16,456) | 2.009 | 2.009 | 2.009 |
| Mispredicts / iteration | 0.027 / 0.0011 | 0.5 (4,096 + up to 32) | 0.506 (4,144; runs 4,128-4,169) | 0.502 (4,113; runs 4,110-4,149) | 0.0063 (52) / 0.0044 (36) | 0.515 (4,218) / 0.503 (4,118) | 0.0096 (79) / 0.0045 (37) |
| Cycles / iteration | 3.755 / 3.417 | 10.5-12 | 10.531 (86,268) | 10.435 (85,481) | 3.415 / 3.400 | 10.607 / 10.438 | 3.465 / 3.402 |
| Penalty per mispredict (cycles) | - | 14-17, the same with and without the store | 14.25 | 14.13 | - | 14.14 / 14.12 | - |
| Stores (int_stores) per ROI | 4,035 / 4,035 | ~4,100 | 4,100 | 4,100 | 4,100 / 4,100 | 4 / 4 | 4 / 4 |
| L1D store misses per ROI | 1 / 0 | ~0 | 4 | 0 | 8 / 0 | 0 / 0 | 0 / 0 |
| Memory-order violations per ROI | 0 / 0 | 0 | 0 | 0 | - | - | - |
| L1D load misses per ROI | 0 / 0 | 0-64 | 23 | 25 | 49 / 157 | 17 / 20 | 131 / 183 |
| IPC | 2.53 / 2.78 | 0.8-0.9 | 0.905 | 0.913 | 2.79 / 2.80 | 0.85 / 0.87 | 2.61 / 2.65 |

Re-measured 2026-12-08 with 9 counter groups and the scrub (results/COUNTERS.md); previous medians (agent-measured, also scrubbed): cold 85,951 cycles, 4,134 mispredicts; warm 85,850 cycles, 4,137 mispredicts. All within 0.5%; L1D load misses 35 to 23 cold and 29 to 25 warm are run-to-run spread of a small count (runs 13-32). Instructions and branches are identical.

- Mispredicts: 0.506 cold and 0.502 warm, a fair coin plus up to ~40 (the 32 inner-loop exits). CCh_st had 225 and 9.
- Penalty: with the store, 86,268 - 27,972 = 58,296 cycles for 4,092 extra mispredicts, 14.25 cycles each (warm 14.13); without it, 14.14 (warm 14.12). **The store in the mispredicted arm adds nothing measurable to the penalty** (at most ~0.1 cycle, inside the run-to-run spread of about 1% in cycles), and the predictable versions with and without the store run at the same 3.40 cycles per iteration warm, so the 4,096 stores themselves cost nothing either. The penalty is about 0.4 cycle above CCh_m1's 13.8, consistent with CCh_st's slightly different arms (4t computed before the branch; inference).
- Stores: retired stores are exactly the 4,096 of the 1 arm; store misses 0-6; memory-order violations 0. On the M1 a squashed store dies in the store queue: nothing in these counters, and nothing in the cycles, shows the wrong-path stores.
- Cold vs warm: the same within 1% (cycles) and 1% (mispredicts): the counted pass reads new outcomes either way.
- Instructions: 77,824 in the inner loops plus 213 (outer loop, entry with the segment choice, counter code); identical cold and warm (CCh_st: 77,927, with 126 ones in its 256 outcomes, not exactly half).
- L1D load misses: 17-183 across builds, from the 8 KB segment; they track nothing in the cycles.

## Verdict
**OK.** (unchanged), judged against this criterion.

OK criterion (the same as CCh_st's, from the same description): (1) the data branch is in loop() inside the ROI with the store `arr[i]=t` in its taken arm, not if-converted: `cbnz` and the arm's `str` in results/CCh_st_m1.loop.s, 2 branches per iteration; (2) it is impossible to predict: conditional mispredicts >= 0.45 per iteration cold and warm, so the store often sits on a wrong path; (3) the stores retire: int_stores = the number of 1 outcomes (4,096) + `pass` + the ROI code's 3; (4) the store's interaction is measured: a same-code control without the store gives the store's share of the mispredict cost.
- (1) pass: `cbnz w4` at 0x400e8c, `str w1,[x7,x2,lsl #2]` at 0x400e6c; 2.01 branches per iteration cold and warm.
- (2) pass: 0.502 cold (cond_mispredicts 4,113), 0.504 warm (4,129).
- (3) pass: int_stores 4,100 cold and warm.
- (4) pass: -DNOSTORE pair, 14.1 cycles per mispredict without the store against 14.2 cold / 14.1 warm with it.

Why OK: every condition passes cold and warm. The store `arr[i]=t` sits on a mispredicted path about 2,000 times per ROI, and on the M1 that interaction costs nothing measurable: each mispredict costs 14.2 cycles with the store and 14.1 without it, the 4,096 retired stores almost never miss L1D (0-6 per ROI), and no memory-order violations occur. Nothing is learned between passes, so the warm result does not depend on the number of warm-up passes.
