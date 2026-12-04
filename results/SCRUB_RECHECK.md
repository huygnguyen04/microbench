# Re-check of every directory with the branch predictor scrub

All 50 directories (the 40 originals and the 10 `_m1` versions) were re-measured cold and warm (1 warm-up pass), 5 runs per counter group, with `run_m1.sh` from commit 7a862ae, which runs `bp_scrub` on CPU 7 before every counted run (see `bp_scrub/REPORT.md`). The raw JSON files of this sweep are in `bp_scrub/recheck/`. "Old" is the committed result before the scrub (git 7a862ae).

How the directories were treated:
- **Replaced, notes updated** (19 directories): the scrub changes a number or a conclusion the notes rely on: cold cycles by more than about 3%, or mispredicts by enough to matter (more than 1% of cycles at about 14 cycles each), or a statement about predictor learning. Their `results/DIR.json`, `.warm.json` and `.loop.s` are the scrubbed ones, and their notes explain what changed.
- **Kept (within tolerance)** (31 directories): cycles within about 3% cold and warm, and mispredict changes too small to matter. Their committed results and notes are unchanged; the scrubbed numbers are in the table below.

What the scrub changes, in general:
- **Branch benchmarks, cold:** the predictor no longer remembers earlier runs, so the learning that used to happen only in the first run of a series now happens in every cold run (CCh 21.7K -> 41.6K mispredicts, CCh_st and CCl about 200 instead of 1-3, CS3 64 instead of 1, CRm 1,267 instead of 273).
- **Cold cycles:** cold runs now start colder (for example STc +7%, DPcvt +5.6%, ML2_BW_ld_m1 +26%). Part of this is the scrub evicting the instruction cache and branch-target state at the benchmarks' addresses. But data the benchmark writes before `ROI_BEGIN()` (a memset) is written after the scrub, inside the benchmark process, so the scrub cannot evict it. For ML2_BW_ld_m1, a check with 0xc1 found the same L1 dTLB and L1D misses with and without the scrub. Without the scrub, cold runs 2-5 followed a run of the same benchmark and were effectively warm for some address-indexed state that persists across processes (branch-target entries, or prefetch or load predictors; an inference). The first unscrubbed run after other code was just as slow (128,852 cycles). One warm-up pass removes the effect.
- **Warm runs:** almost unchanged in cycles. Nearly every directory now shows about 5-12 mispredicts warm instead of 1-2; the likely cause is the uncounted warm-up pass leaving `m1_roi_end` by `longjmp`, so one return is mispredicted after the scrub reset the return predictor (an inference). It costs about 100 cycles or less.
- **Instruction counts:** directories measured before the `m1_roi.h` warm-up fix (81ca23c) show 13 more instructions now (-5 for CF1). That is the counter code, not the scrub.

| Directory | Cold cycles old -> new (change) | Cold mispredicts old -> new | Warm cycles old -> new (change) | Warm mispredicts old -> new | Results and notes |
|---|---|---|---|---|---|
| CCa | 32,804 -> 32,834 (+0.1%) | 33 -> 44 | 32,802 -> 32,804 (+0.0%) | 33 -> 35 | kept (within tolerance) |
| CCe | 28,484 -> 28,619 (+0.5%) | 33 -> 59 | 28,477 -> 28,432 (-0.2%) | 33 -> 36 | kept (within tolerance) |
| CCh | 627,654 -> 960,082 (+53.0%) | 21,678 -> 41,604 | 740,467 -> 798,040 (+7.8%) | 28,466 -> 31,949 | **replaced, notes updated** |
| CCh_st | 27,944 -> 30,734 (+10.0%) | 1 -> 216 | 27,936 -> 28,030 (+0.3%) | 1 -> 10 | **replaced, notes updated** |
| CCl | 38,732 -> 38,742 (+0.0%) | 3 -> 185 | 38,746 -> 38,756 (+0.0%) | 1 -> 8 | **replaced, notes updated** |
| CCm | 32,787 -> 32,812 (+0.1%) | 33 -> 46 | 32,772 -> 32,781 (+0.0%) | 33 -> 36 | kept (within tolerance) |
| CF1 | 2,701 -> 2,435 (-9.8%) | 5 -> 11 | 2,471 -> 2,459 (-0.5%) | 3 -> 9 | **replaced, notes updated** |
| CRd | 20,617,814 -> 20,600,664 (-0.1%) | 110,730 -> 108,106 | 20,629,624 -> 20,586,834 (-0.2%) | 111,559 -> 107,958 | kept (within tolerance) |
| CRf | 43,308 -> 44,536 (+2.8%) | 125 -> 194 | 43,225 -> 43,479 (+0.6%) | 122 -> 135 | **replaced, notes updated** |
| CRm | 15,863 -> 31,469 (+98.4%) | 273 -> 1,267 | 8,958 -> 10,241 (+14.3%) | 16 -> 91 | **replaced, notes updated** |
| CS1 | 3,344 -> 3,388 (+1.3%) | 1 -> 18 | 3,188 -> 3,153 (-1.1%) | 2 -> 7 | **replaced, notes updated** |
| CS3 | 34,289 -> 35,383 (+3.2%) | 1 -> 64 | 33,887 -> 35,864 (+5.8%) | 1 -> 8 | **replaced, notes updated** |
| DP1d | 47,769 -> 49,875 (+4.4%) | 5 -> 53 | 42,739 -> 43,143 (+0.9%) | 5 -> 7 | **replaced, notes updated** |
| DP1f | 21,801 -> 22,086 (+1.3%) | 3 -> 7 | 19,536 -> 19,353 (-0.9%) | 3 -> 8 | kept (within tolerance) |
| DPT | 28,918 -> 29,195 (+1.0%) | 5 -> 21 | 28,869 -> 28,904 (+0.1%) | 5 -> 7 | kept (within tolerance) |
| DPTd | 14,730 -> 14,975 (+1.7%) | 17 -> 34 | 14,712 -> 14,748 (+0.2%) | 17 -> 19 | **replaced, notes updated** |
| DPcvt | 5,038 -> 5,321 (+5.6%) | 6 -> 23 | 4,862 -> 4,900 (+0.8%) | 5 -> 7 | **replaced, notes updated** |
| ED1 | 28,712 -> 28,740 (+0.1%) | 1 -> 2 | 28,712 -> 28,724 (+0.0%) | 2 -> 12 | kept (within tolerance) |
| EF | 16,776 -> 16,776 (+0.0%) | 1 -> 1 | 16,538 -> 16,588 (+0.3%) | 2 -> 8 | kept (within tolerance) |
| EI | 9,255 -> 9,262 (+0.1%) | 1 -> 1 | 9,253 -> 9,303 (+0.5%) | 1 -> 8 | kept (within tolerance) |
| EM1 | 12,345 -> 12,344 (-0.0%) | 1 -> 1 | 12,326 -> 12,383 (+0.5%) | 1 -> 10 | kept (within tolerance) |
| EM5 | 15,413 -> 15,422 (+0.1%) | 1 -> 1 | 15,402 -> 15,464 (+0.4%) | 2 -> 9 | kept (within tolerance) |
| MC | 222,234 -> 222,233 (-0.0%) | 1 -> 1 | 221,320 -> 221,322 (+0.0%) | 2 -> 7 | kept (within tolerance) |
| MCS | 137,469 -> 137,270 (-0.1%) | 1 -> 1 | 136,423 -> 136,360 (-0.0%) | 1 -> 7 | kept (within tolerance) |
| MC_m1 | 120,587 -> 120,632 (+0.0%) | 4 -> 2 | 120,783 -> 120,822 (+0.0%) | 2 -> 6 | kept (within tolerance) |
| MD | 27,000 -> 27,630 (+2.3%) | 5 -> 21 | 24,755 -> 24,805 (+0.2%) | 5 -> 8 | kept (within tolerance) |
| MI | 19,459 -> 19,469 (+0.1%) | 33 -> 41 | 19,193 -> 19,220 (+0.1%) | 32 -> 35 | kept (within tolerance) |
| MIM | 19,639 -> 20,030 (+2.0%) | 33 -> 12 | 17,874 -> 17,833 (-0.2%) | 34 -> 6 | **replaced, notes updated** |
| MIM2 | 18,624 -> 18,630 (+0.0%) | 33 -> 14 | 16,805 -> 16,793 (-0.1%) | 34 -> 5 | **replaced, notes updated** |
| MIM2_m1 | 101,229 -> 102,216 (+1.0%) | 33 -> 37 | 100,855 -> 100,874 (+0.0%) | 33 -> 35 | kept (within tolerance) |
| MIM_m1 | 137,771 -> 132,517 (-3.8%) | 33 -> 37 | 131,210 -> 131,238 (+0.0%) | 34 -> 35 | **replaced, notes updated** |
| MIP | 99,063 -> 99,063 (+0.0%) | 0 -> 2 | 99,044 -> 99,044 (+0.0%) | 0 -> 3 | kept (within tolerance) |
| MIP_m1 | 251,900 -> 251,937 (+0.0%) | 0 -> 1 | 251,463 -> 251,479 (+0.0%) | 0 -> 3 | kept (within tolerance) |
| ML2 | 1,246,122 -> 1,245,932 (-0.0%) | 3 -> 1 | 1,231,228 -> 1,231,850 (+0.1%) | 1 -> 6 | kept (within tolerance) |
| ML2_BW_ld | 172,803 -> 173,181 (+0.2%) | 1 -> 1 | 166,272 -> 166,150 (-0.1%) | 2 -> 9 | kept (within tolerance) |
| ML2_BW_ld_m1 | 66,660 -> 83,917 (+25.9%) | 1 -> 1 | 65,981 -> 66,082 (+0.2%) | 1 -> 6 | **replaced, notes updated** |
| ML2_BW_ldst | 182,183 -> 181,686 (-0.3%) | 1 -> 1 | 169,109 -> 169,287 (+0.1%) | 2 -> 9 | kept (within tolerance) |
| ML2_BW_ldst_m1 | 90,951 -> 94,315 (+3.7%) | 1 -> 4 | 88,675 -> 89,934 (+1.4%) | 1 -> 6 | **replaced, notes updated** |
| ML2_BW_st | 153,142 -> 153,389 (+0.2%) | 1 -> 1 | 147,550 -> 147,453 (-0.1%) | 1 -> 10 | kept (within tolerance) |
| ML2_BW_st_m1 | 62,100 -> 66,492 (+7.1%) | 1 -> 1 | 61,780 -> 61,730 (-0.1%) | 1 -> 7 | **replaced, notes updated** |
| ML2_m1 | 1,584,472 -> 1,605,654 (+1.3%) | 1 -> 1 | 1,582,433 -> 1,592,425 (+0.6%) | 1 -> 6 | kept (within tolerance) |
| ML2_st | 1,858,133 -> 1,852,400 (-0.3%) | 1 -> 1 | 1,832,077 -> 1,832,661 (+0.0%) | 2 -> 6 | kept (within tolerance) |
| MM | 386,404 -> 380,759 (-1.5%) | 2 -> 5 | 380,841 -> 380,622 (-0.1%) | 2 -> 11 | kept (within tolerance) |
| MM_m1 | 810,021,863 -> 809,841,117 (-0.0%) | 2 -> 2 | 808,948,234 -> 808,807,190 (-0.0%) | 2 -> 11 | kept (within tolerance) |
| MM_st | 412,145 -> 412,114 (-0.0%) | 2 -> 3 | 411,742 -> 410,321 (-0.3%) | 2 -> 11 | kept (within tolerance) |
| MM_st_m1 | 756,448,827 -> 751,722,622 (-0.6%) | 2 -> 6 | 750,880,136 -> 750,497,340 (-0.1%) | 3 -> 11 | kept (within tolerance) |
| M_Dyn | 75,569 -> 75,743 (+0.2%) | 1 -> 1 | 72,093 -> 71,665 (-0.6%) | 2 -> 5 | kept (within tolerance) |
| STL2 | 22,616 -> 22,613 (-0.0%) | 1 -> 1 | 17,023 -> 17,049 (+0.2%) | 2 -> 9 | kept (within tolerance) |
| STL2b | 501,306 -> 537,159 (+7.2%) | 257 -> 271 | 452,205 -> 473,215 (+4.6%) | 257 -> 259 | **replaced, notes updated** |
| STc | 17,047 -> 18,243 (+7.0%) | 17 -> 78 | 17,013 -> 17,146 (+0.8%) | 17 -> 20 | **replaced, notes updated** |
