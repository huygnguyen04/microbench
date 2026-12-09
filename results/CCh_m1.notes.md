## Benchmark
M1 version of CCh, "Random Control Flow -- Impossible to predict": a branch on a random 0/1 byte, here from a seeded array whose outcomes never repeat within a run (CCh reread one 16K pattern 8 times and the M1 partly learned it), so the branch really is a fair coin to the predictor; also gives the mispredict penalty.

## Expected (written before measuring)
- Code (preview build with gcc 16.2 -O3 on the M1, temp folder deleted): loop()'s inner loop is CCh's, instruction for instruction: `ldrb` r[i], 6t computed before the branch (`add w1,w0,w0,lsl #2; add w1,w0,w1`), `cbnz`; the 1 arm `lsl; add #3`, the 0 arm `sub #1`, each arm with its own i++/cmp/loop branch. 9 instructions when the byte is 1, 8 when 0, 2 branches either way, 1 taken branch per iteration. New outside the inner loop: about 12 instructions at entry that pick the segment (`pass++ % 8`, a load and a store of `pass`).
- Loop iterations per ROI: 8 x 16,384 = 131,072, as CCh. Each segment holds exactly 65,536 ones, so instructions are 131,072 x 8.5 = 1,114,112 plus about 60-80 for the outer loop, entry and counter code (about 1,114,180), and branches 262,144 plus about 20 (about 262,165), identical cold and warm.
- Mispredicts: 0.5 per iteration, cold and warm alike: 65,536 per ROI, give or take about 180 (the binomial spread of a fair coin over 131,072 outcomes), plus up to 8 inner-loop exits, plus about 5-12 warm (seen in every warm run with the scrub). cond_mispredicts holds all but those few; return_mispredicts 0 cold, a few warm. Nothing to learn: the warm counted pass reads segment 1, which the warm-up pass never saw.
- Cycles: the control build (-DPREDICTABLE: 0,1,0,1,..., the same code and the same arm mix, a branch the predictor learns) should run at about 2.5-3.5 cycles per iteration (the t chain: 2 cycles in the 1 arm, 3 in the 0 arm, and one taken branch per iteration). Each mispredict adds about 14-17 cycles (CCh: 16.8), so about 10-11.5 cycles per iteration, 1.3M-1.5M per ROI, IPC about 0.75-0.85. The penalty per mispredict = (cycles - control cycles) / (mispredicts - control mispredicts): about 14-17 cycles.
- Cold = warm within 1-2% (cold also pays the scrub's cold L1I and L1D, a few thousand cycles at most).
- L1D load misses: the measured segment (128 KB, 1,024 lines) was written early in main() and evicted by the rest of the 1 MB fill, so it comes from L2, read sequentially at one line every ~1,300 cycles; the prefetcher should hide nearly all of it: 0-200 per ROI, cold and warm. l1d_store_misses about 0 (one store, `pass`), mem_order_violations 0 (the only store is `pass`), data_table_walks about 0 (1 MB is 64 pages). int_loads about 131,080, int_stores about 4.
- Diagnostic (temporary -DNSEG=1 copy, warm): the counted pass rereads the 131,072 outcomes the warm-up pass just saw. CCh's second pass over a 16K pattern fell to 0.38; a pattern 8 times longer should leave far less learned, about 0.45-0.5.
- Limit: branch mispredicts.

## Changes
New directory CCh_m1, started as a copy of CCh (bench.c, Makefile; CCh is unchanged). Differences, all in bench.c (comment at its top; Makefile unchanged):
- The outcomes come from `char randArr[8 x 131,072]` (1 MB), filled in main() before ROI_BEGIN(): each 131,072-byte segment gets exactly 65,536 ones, then a Fisher-Yates shuffle driven by splitmix64 from a fixed seed. CCh read the 16,384-entry randArr.h 8 times, and the M1 predictor learned part of that repeated pattern (0.32 mispredicts per iteration cold, 0.24 warm).
- loop() reads segment `pass++ % 8` once, in order (`r[iter*STEP + i]`), so a cold run reads segment 0 and the counted pass of a warm run (`5 1`) reads segment 1, which the warm-up pass never saw: no outcome repeats within a run (for up to 8 passes). The global `pass` is set to 0 in main() before the ROI. Same 131,072 iterations (ITERS x STEP) per pass.
- Exactly half ones per segment (instead of a free coin per byte), so cold and warm count the same instructions and the same mix of the two arms.
- rand_arr_args.txt is not copied: randArr.h is no longer used.
- `-DPREDICTABLE` (0,1,0,1,... instead of the shuffle) and `-DNSEG=1` (every pass rereads segment 0) are build switches for the controls below; the committed build defines neither.
- Unchanged: the nested loops, the branch, both arms (t = 4t+3 / t = 6t-1), and the empty asm that stops gcc's if-conversion.

## Compiled loop
The inner loop (0x400e5c-0x400e78, the 1 arm at 0x400e48) is CCh's instruction for instruction: `ldrb w3,[x4,x2]`, `add w1,w0,w0,lsl #2; add w1,w0,w1` (6t), `cbnz w3`; the 1 arm `lsl; add x2 #1; add #3; cmp; b.lt`, the 0 arm `add x2 #1; sub #1; cmp; b.ge`: 9 or 8 instructions, 2 branches, 1 taken branch per iteration (taken_branches 131,092 per ROI). No csel, no vectorization. The entry adds 12 instructions that pick the segment (`ldr`/`str` of `pass`, `% 8`, base address); the outer loop advances the pointer by 16 KB.
The counted `bl loop` comes right after the two `__ioctl` calls (reset, start) and right before `bl m1_roi_end`, so it is inside the ROI. It is the random data branch of the original description, now on outcomes the predictor has never seen.

## Counters that matter
- **cond_mispredicts (0xc5) / branch_mispredicts (0xcb)**: the test works when they are 0.5 per iteration (65,536 per ROI) cold and warm. Measured 65,442 / 65,471 cold, 65,202 / 65,153 warm; indirect and return mispredicts 0 in every run, so every mispredict is the data branch (plus the inner-loop exits).
- **cycles** against the predictable control (same instructions, 42 mispredicts cold, 11 warm) give the penalty per mispredict: (cycles - control cycles) / (mispredicts - control mispredicts) = **13.8 cycles**, cold and warm.
- branches (2.000 per iteration) confirm the branch is in the loop. **taken_branches** 131,092 cold / 131,094 warm: one per iteration on either path, per inner pass the entry `b` instead of the last iteration's, + 7 outer back-edges + 5 in the ROI code = 131,084, plus 2 for each 16K block whose last byte is 1 (4 of 8 cold, 5 warm, as the counts imply; the data was not checked). **int_loads** 131,077 = one `ldrb` per iteration + the `ldr` of `pass` + 4; **int_stores** 4 = the `str` of `pass` + 3: both exactly the disassembly.
- l1d_load_misses (502 cold, 484 warm; the 128 KB segment comes from L2 and the prefetcher hides most of it), l1d_store_misses (1 / 4), mem_order_violations (0), data_table_walks (0) only confirm memory plays no part. The memory-dependence predictor caveat does not apply: the only store in the ROI is `pass`, and the violations are 0 in every run.

## Expected vs measured
Medians of 5 runs per counter group, CPU 7 at 2.988 GHz, no multiplexing, branch predictor scrubbed before every run. Per iteration = per execution of the inner loop body, 131,072 per ROI in every column. Original = results/CCh.json / CCh.warm.json (also scrubbed). The control and the diagnostic were temporary copies (CCh_m1_pred built with -DPREDICTABLE, CCh_m1_nseg1 with -DNSEG=1), measured once with measure_on_m1.sh (before the 9-group re-measurement) and deleted with their results.

| Metric | Original CCh cold / warm | Expected | Measured cold | Measured warm | Control -DPREDICTABLE cold / warm | -DNSEG=1 warm |
|---|---|---|---|---|---|---|
| Loop iterations per ROI | 131,072 | 131,072 | 131,072 | 131,072 | 131,072 | 131,072 |
| Instructions / iteration | 8.498 / 8.498 | 8.5 (~1,114,180) | 8.501 (1,114,212) | 8.501 (1,114,212) | 8.501 / 8.501 | 8.501 (1,114,204) |
| Branches / iteration | 2.000 / 2.000 | 2.0 | 2.000 (262,168) | 2.000 (262,168) | 2.000 / 2.000 | 2.000 |
| Mispredicts / iteration | 0.317 / 0.245 | 0.5 (65,536 +- 180) | 0.500 (65,471; runs 65,271-65,530) | 0.497 (65,153; runs 65,034-65,303) | 0.0003 (42) / 0.0001 (11) | 0.493 (64,572) |
| Cycles / iteration | 7.307 / 6.096 | 10-11.5 | 10.350 (1,356,636) | 10.301 (1,350,184) | 3.469 / 3.465 | 10.234 |
| Penalty per mispredict (cycles) | (16.8 in CCh's notes, assumed base) | 14-17 | 13.79 | 13.76 | - | - |
| L1D load misses per ROI | 60 / 0 | 0-200 | 502 | 484 | 3,115 / 3,281 | 450 |
| L1D writebacks (64 B halves) per ROI | 47 / 0 | - | 1,237 | 152 | - | - |
| IPC | 1.16 / 1.39 | 0.75-0.85 | 0.821 | 0.825 | 2.45 / 2.45 | 0.831 |

Re-measured 2026-12-08 with 9 counter groups and the scrub (results/COUNTERS.md); previous medians (agent-measured, also scrubbed): cold 1,355,294 cycles, 65,417 mispredicts; warm 1,350,999 cycles, 65,175 mispredicts. All within 0.1%; L1D load misses 478 to 502 cold and 455 to 484 warm (+5-6%) is run-to-run spread (previous runs 286-544). The control and diagnostic columns were not re-measured.

- Mispredicts: 0.500 cold and 0.497 warm, a fair coin. The excess over 65,536 seen in other directories (loop exits) is within the coin's spread here (+-180); return_mispredicts is 0 in every run.
- Cycles and the penalty: the control runs the same 1,114,212 instructions in 3.47 cycles per iteration (the t chain: 2 cycles in the 1 arm, about 3-4 in the 0 arm with its shifted add); the random build adds 6.88 cycles per iteration for 0.5 mispredicts, **13.8 cycles per mispredict**, the same cold and warm, at the M1's ~14-cycle minimum. CCh's notes gave 16.8 by assuming a base of ~2 cycles per iteration; the control shows the base is 3.47, so 13.8 is the better figure.
- Cold vs warm: the same within 0.5% (cycles) and 0.5% (mispredicts). Nothing is learned between passes because the counted pass reads new outcomes; warm only refills L1I (l1i_demand_misses 4 cold, 0 warm).
- -DNSEG=1 (counted pass rereads exactly the outcomes of the warm-up pass): 64,572 mispredicts, 1.5% below a fair coin, against 0.38 per iteration for CCh's second pass over 16K. So the predictor keeps almost nothing of a 131K-long pattern after one pass; fresh segments remove even that.
- L1D load misses: about 490 per ROI, from streaming the segment out of L2 (one line every ~1,300 cycles, mostly prefetched); the control has more (3,100, its loop crosses a line every ~440 cycles, so more loads find their line still in flight) and is still 3.47 cycles per iteration, so these misses cost nothing measurable. l1d_writebacks 1,237 cold / 152 warm are dirty halves of the 1 MB fill leaving L1D (the measured ROI stores only `pass`).
- Instructions: 1,114,112 in the inner loops plus 100 for the outer loop, entry (segment choice) and counter code; identical cold and warm (the original: 1,113,886, its 16K segment had 8,155 ones per 16,384, not exactly half).

## Verdict
**OK.** (unchanged), judged against this criterion.

OK criterion (the same as CCh's, from the same description): (1) the data branch on the random byte is in loop() inside the ROI, not if-converted: a `cbnz` on the loaded byte in results/CCh_m1.loop.s and 2 branches per iteration; (2) it is impossible to predict: conditional mispredicts >= 0.45 per iteration cold and warm (a fair coin gives 0.5); (3) mispredicts set the speed: cycles per iteration >= 9 (the ~3-cycle t chain plus 0.45 x the M1's ~13-14-cycle minimum mispredict penalty).
- (1) pass: `cbnz w3` at 0x400e68; 2.00 branches per iteration cold and warm.
- (2) pass: 0.499 cold (cond_mispredicts 65,442), 0.497 warm (65,202).
- (3) pass: 10.35 cold, 10.30 warm.

Why OK: every condition passes cold and warm. With outcomes that never repeat within a run, the branch is a fair coin to the M1's predictor (CCh: 0.32 and 0.24), all mispredicts are conditional, and against the same code on a learned 0,1,0,1 pattern (3.47 cycles per iteration) each mispredict costs 13.8 cycles. Nothing is learned between passes, so the warm result does not depend on the number of warm-up passes. "Random control flow -- impossible to predict" holds on the M1.
