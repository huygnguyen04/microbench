# ML2_BW_ld: independent loads over a 1 MB array (L2 load bandwidth)

**Tests:** a 16-bit LFSR picks 32,768 elements of a 1 MB array and three fields of each are summed, but the loaded values never feed the address, so the loads are independent; meant to be limited by L2 load bandwidth rather than latency.

**OK means:** >= 0.8 L1D load misses per struct read warm (L2-resident); the 1 MB build >= 10% slower than the same code on a 64 KB L1D-resident window (L2 bandwidth sets the speed); no address depends on a loaded value, all loads in loop() in the ROI.

**Original description:** L2 Resident linked list traversal -- B/W limited (loads)

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, branch predictor scrubbed before each run; details in [results/ML2_BW_ld.notes.md](../results/ML2_BW_ld.notes.md)):
- Cold: 5.27 cycles/iteration (one struct read), 724 L1D load misses per run; warm: 5.07 cycles/iteration, 0 misses (65,540 integer loads, as compiled).
- The 4-cycle LFSR chain (plus about 1 cycle) limits the speed. `arr` is never written, so it maps to the zero page and stays in L1D; with real pages (temporary copy) 59.4K misses still give 5.00 cycles/iteration, so L2 bandwidth is never reached.
- **Verdict: PROBLEM.** The committed benchmark is not L2-resident on Linux (zero page), and even with real pages the loop is bound by its LFSR chain, not by L2 bandwidth. Use [ML2_BW_ld_m1](../ML2_BW_ld_m1/) for L2 load bandwidth.

**Changes for the M1:**
- None in this directory; it builds and runs on ARM64 unchanged. The loop runs 32,768 iterations (count is incremented twice per pass), as in the original.
- Zero-page problem left unfixed here; [ML2_BW_ld_m1](../ML2_BW_ld_m1/) fixes it, removes the LFSR limit, and is the version to use for L2 load bandwidth.
