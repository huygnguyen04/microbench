# ML2_BW_st_m1: eight parallel LFSR walks storing into a 1 MB array (L2 store bandwidth)

**Tests:** M1 version of [ML2_BW_st](../ML2_BW_st/). Eight interleaved LFSRs store to the same 32,768 structs of a 1 MB array (no loads), fast enough that the loop is limited by how fast L1D can take store-miss lines from L2 and write dirty lines back.

**Original description:** L2 resident linked list traversal -- B/W limited (stores)

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, branch predictor scrubbed before each run; details in [results/ML2_BW_st_m1.notes.md](../results/ML2_BW_st_m1.notes.md)):
- Cold: 2.03 cycles/iteration (one store); warm: 1.884. The same code on a 64 KB L1D-resident window runs at 1.222 warm.
- L2 line fills limit the speed: one line every 2.08 cycles warm, about 61.5 B per cycle of fills (about 123 B per cycle with writebacks), the same ceiling as the load version.
- **Verdict: OK WITH NOTES.** The stores now outrun L2; no counter sees the store misses or writebacks (their count is borrowed from ML2_BW_ld_m1), and cold cycles include a start-up cost, so read bandwidth from warm runs.

**Changes for the M1:**
- Eight independent copies of the original LFSR, seeded 4,096 steps apart so together they store to exactly the original's 32,768 structs; the single 4-cycle LFSR chain held the original to one store per 4.5 cycles on any footprint.
- `memset(arr, 0, sizeof arr)` before ROI_BEGIN(), so no page faults land in the ROI and the array starts in L2.
- The loop counts stores directly (4,096 passes x 8); an `IDXMASK` macro (no-op by default) builds the L1D-resident control from the same source.
