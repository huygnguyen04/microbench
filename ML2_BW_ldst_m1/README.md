# ML2_BW_ldst_m1: eight parallel LFSR walks loading and storing in a 1 MB array (L2 bandwidth)

**Tests:** M1 version of [ML2_BW_ldst](../ML2_BW_ldst/). Eight interleaved LFSRs access the same 32,768 structs of a 1 MB array (3 loads and 1 store each, no address depends on loaded data), fast enough that the loop is limited by L2 line fills plus dirty writebacks.

**OK means:** >= 80% of the 32,768 structs miss L1D warm (l1d_store_misses, one per missing struct); the 1 MB build >= 10% slower than the same code on a 64 KB L1D-resident window (L2 bandwidth sets the speed); no address depends on a loaded value, all accesses in loop() in the ROI.

**Original description:** L2 Resident linked-list traversal -- B/W Limited (load/stores)

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, branch predictor scrubbed before each run; details in [results/ML2_BW_ldst_m1.notes.md](../results/ML2_BW_ldst_m1.notes.md)):
- Cold: 2.905 cycles/iteration (one struct; runs 2.68-3.11), 29,670 L1D store misses per run (one per missing struct); warm: 2.711 and 29,665 (90.5%). The same code on a 64 KB L1D-resident window runs at 1.720 warm.
- L2 traffic limits the speed: one line filled every 2.99 cycles warm, 42.7 B per cycle of fills (64-85 B per cycle with the 29,542 dirty-half writebacks), slower than loads or stores alone.
- **Verdict: OK WITH NOTES.** Loads and stores now outrun L2; l1d_load_misses counts only about one of the two loads per missing struct here (30.3K warm), so count lines with l1d_store_misses, and cold cycles include a start-up cost, so read bandwidth from warm runs.

**Changes for the M1:**
- Eight independent copies of the original LFSR, seeded 4,096 steps apart so together they access exactly the original's 32,768 structs; the single 4-cycle LFSR chain held the original to about 5.2 cycles per struct on any footprint.
- `memset(arr, 0, sizeof arr)` before ROI_BEGIN() (the original's 126 cold page faults move out of the ROI, the array starts in L2); the loop counts structs directly (4,096 passes x 8); an `IDXMASK` macro (no-op by default) builds the L1D-resident control from the same source.
