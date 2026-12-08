# STL2: random stores over an L2-resident array

**Tests:** A 16-bit LFSR picks which 16-byte struct of a 1 MB array to store into, 4,096 times (one scalar store per iteration over 3,324 distinct lines, 415 KB); it is meant to stress store misses from L1D to L2 (read-for-ownership and writebacks).

**Original description:** Repeatedly store, L2 Cache Resident

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, no branch predictor scrub; details in [results/STL2.notes.md](../results/STL2.notes.md)):
- Cold: 5.52 cycles/iteration; warm: 4.16 (4.15 with the stores kept inside the L1D, 4.01 with no stores at all).
- Limited by the 4-cycle LFSR dependency chain; the M1 overlaps the L2 store misses completely, and `l1d_load_misses` (4-5 per ROI) cannot count store misses.
- **Verdict: OK WITH NOTES.** The port is clean and the stores cover the intended 415 KB footprint, but on the M1 the loop measures the LFSR chain, not store misses, and none of our counters sees the store misses.

**Changes for the M1:**
- None; it builds and runs unchanged (one scalar 32-bit store per iteration, none dropped).
- Cold counts 63 more instructions and ~5.6K more cycles than warm: first-touch write page faults on the 63 untouched .bss pages of `arr`; warm-up removes them.
