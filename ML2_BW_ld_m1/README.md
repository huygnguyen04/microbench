# ML2_BW_ld_m1: eight parallel LFSR walks loading from a 1 MB array (L2 load bandwidth)

**Tests:** M1 version of [ML2_BW_ld](../ML2_BW_ld/). Eight interleaved LFSRs read the same 32,768 structs of a 1 MB array (3 fields summed per struct, no address depends on loaded data), fast enough that the loop is limited by how fast L2 delivers lines to the L1D.

**OK means:** >= 0.8 L1D load misses per struct read warm (L2-resident); the 1 MB build >= 10% slower than the same code on a 64 KB L1D-resident window (L2 bandwidth sets the speed); no address depends on a loaded value, all loads in loop() in the ROI.

**Original description:** L2 Resident linked list traversal -- B/W limited (loads)

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, branch predictor scrubbed before each run; details in [results/ML2_BW_ld_m1.notes.md](../results/ML2_BW_ld_m1.notes.md)):
- Cold: 2.46 cycles/iteration (one struct read), 59,251 L1D load misses per run; warm: 2.02 and 59,243. The same code on a 64 KB L1D-resident window runs at 1.72 warm.
- L2 delivery limits the speed: 57.4 B per cycle from L2 warm (63.6 B per cycle, one line per 2 cycles, with one load per struct); the evicted lines are clean (90 writebacks warm). Cold includes a start-up cost after the scrub that one pass removes.
- **Verdict: OK WITH NOTES.** The walk is L2-resident and its cycles now depend on L2; it is only 17% above its core-only rate, the bandwidth-vs-miss-parallelism question is open, and cold cycles should not be read as bandwidth.

**Changes for the M1:**
- Eight independent copies of the original LFSR, seeded 4,096 steps apart so together they read exactly the original's 32,768 structs; the single LFSR was a 4-cycle chain that kept the original far below L2 bandwidth.
- `memset(arr, 0, sizeof arr)` before ROI_BEGIN(), so the array has real pages instead of the shared zero page; the loop counts struct reads directly (4,096 passes x 8); an `IDXMASK` macro (no-op by default) builds the L1D-resident control from the same source.
