# ML2_BW_ld: independent loads over a 1 MB array (L2 load bandwidth)

**Tests:** a 16-bit LFSR picks 32,768 elements of a 1 MB array and three fields of each are summed, but the loaded values never feed the address, so the loads are independent; meant to be limited by L2 load bandwidth rather than latency.

**Original description:** L2 Resident linked list traversal -- B/W limited (loads)

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, no branch-predictor scrub; details in [results/ML2_BW_ld.notes.md](../results/ML2_BW_ld.notes.md)):
- Cold: 5.27 cycles/iteration (one struct read), 726 L1D load misses per run; warm: 5.07 cycles/iteration, 0 misses.
- The 4-cycle LFSR chain (plus about 1 cycle) limits the speed. `arr` is never written, so it maps to the zero page and stays in L1D; with real pages (temporary copy) 59.4K misses still give 5.00 cycles/iteration, so L2 bandwidth is never reached.
- **Verdict: PROBLEM.** The committed benchmark is not L2-resident on Linux (zero page), and even with real pages the loop is bound by its LFSR chain, not by L2 bandwidth.

**Changes for the M1:**
- None in this directory; it builds and runs on ARM64 unchanged. The loop runs 32,768 iterations (count is incremented twice per pass), as in the original.
- Zero-page problem left unfixed here; [ML2_BW_ld_m1](../ML2_BW_ld_m1/) fixes it and removes the LFSR limit.
