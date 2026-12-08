# MIM2_m1: eight independent load streams with two coalescing pairs, missing L1D

**Tests:** M1 version of [MIM2](../MIM2/). Same layout as [MIM_m1](../MIM_m1/) (640 B spacing, 1.25 MB written array, every load misses L1D by capacity), but two pairs of loads share a line, so 8 loads touch 6 lines; comparing with MIM_m1 shows whether the paired loads share one line fill.

**Original description:** 8 Streams independent Memory Access -- 2 coalescing ops per iteration

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs; details in [results/MIM2_m1.notes.md](../results/MIM2_m1.notes.md)):
- Cold: 12.36 cycles/iteration, 65,539 L1D load misses per ROI (100%); warm: 12.31 and 65,533 (8,192 iterations). MIM_m1 with 8 distinct lines: 16.02 warm.
- Limited by L1D miss handling counted in lines, not loads: 2.03 cycles per line, about 8.4 line misses in flight.
- **Verdict: OK.** Every load misses L1D and the coalescing pairs show up as intended: 12.3 vs 16.0 cycles/iteration, a ratio (0.77) that matches 6 vs 8 lines (0.76); visible in cycles only, since l1d_load_misses counts both loads of each pair.

**Changes for the M1:**
- arr is written (memset to 0) before the ROI, so it gets real pages instead of MIM2's shared zero page.
- Stream spacing 160 ints (640 B, 5 lines) instead of 512 B and ASIZE 1.25 MB, as in MIM_m1, so the misses are capacity misses (16 lines in each of 96 sets), not set conflicts.
- arr aligned to 128 B; the coalescing pairs are unchanged (same line in 31 of 32 passes, as in MIM2).
