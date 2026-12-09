# ML2_BW_ldst: independent loads and stores over a 1 MB array (L2 bandwidth)

**Tests:** a 16-bit LFSR picks 32,768 elements of a 1 MB array; each gets 3 loads and 1 store, and no address depends on loaded data, so the accesses are independent; meant to be limited by L2 load/store bandwidth rather than latency.

**OK means:** >= 80% of the 32,768 structs miss L1D warm (l1d_store_misses, one per missing struct); the 1 MB build >= 10% slower than the same code on a 64 KB L1D-resident window (L2 bandwidth sets the speed); no address depends on a loaded value, all accesses in loop() in the ROI.

**Original description:** L2 Resident linked-list traversal -- B/W Limited (load/stores)

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, branch predictor scrubbed before each run; details in [results/ML2_BW_ldst.notes.md](../results/ML2_BW_ldst.notes.md)):
- Cold: 5.61 cycles/iteration (one struct), 59,217 L1D load misses per run; warm: 5.16 and 59,323, with 29,662 store misses (90.5% of structs miss L1D) and 29,528 dirty-half writebacks.
- The 4-cycle LFSR chain (plus about 1 cycle for the memory instructions) limits the speed: the same loop on a 64 KB L1D-resident window runs at 5.15, so the L2 traffic is fully overlapped.
- **Verdict: PROBLEM.** The walk is L2-resident, but cycles measure the LFSR ALU chain, not L2 load/store bandwidth (the 1 MB build is not slower than the 64 KB control). Use [ML2_BW_ldst_m1](../ML2_BW_ldst_m1/) for L2 load/store bandwidth.

**Changes for the M1:**
- None in this directory; it builds and runs on ARM64 unchanged. The loop runs 32,768 iterations (count is incremented twice per pass), as in the original. No zero-page problem: the store gives arr real pages (a cold run takes two page faults per page).
- The ALU-bound pace is left unfixed here; [ML2_BW_ldst_m1](../ML2_BW_ldst_m1/) issues accesses fast enough to reach the L2 limit and is the version to use for L2 load/store bandwidth.
