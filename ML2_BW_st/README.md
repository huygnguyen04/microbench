# ML2_BW_st: independent stores over a 1 MB array (L2 store bandwidth)

**Tests:** a 16-bit LFSR picks 32,768 elements of a 1 MB array and stores to one field of each; no loads, no address depends on memory. Meant to be limited by how fast L1D can absorb store misses from L2.

**Original description:** L2 resident linked list traversal -- B/W limited (stores)

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, no branch-predictor scrub; details in [results/ML2_BW_st.notes.md](../results/ML2_BW_st.notes.md)):
- Cold: 4.67 cycles/iteration (one store); warm: 4.50. The same loop on a 64 KB L1D-resident footprint also runs at 4.50 warm.
- The 4-cycle LFSR chain (plus 0.5 for the store) limits the speed; one store per 4.5 cycles is too slow to stress L2. Cold differs from warm only by 63 page faults.
- **Verdict: PROBLEM.** The loop measures the LFSR ALU chain, not L2 store bandwidth, and none of the five counters can show the store misses.

**Changes for the M1:**
- None in this directory; it builds and runs on ARM64 unchanged. The loop runs 32,768 iterations (count is incremented twice per pass), as in the original. No zero-page problem: the stores give arr real pages.
- The ALU-bound pace is left unfixed here; [ML2_BW_st_m1](../ML2_BW_st_m1/) issues stores fast enough to reach the L2 limit.
