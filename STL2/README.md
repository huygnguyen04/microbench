# STL2: random stores over an L2-resident array

**Tests:** A 16-bit LFSR picks which 16-byte struct of a 1 MB array to store into, 4,096 times (one scalar store per iteration over 3,324 distinct lines, 415 KB); it is meant to stress store misses from L1D to L2 (read-for-ownership and writebacks).

**OK means:** 4,096 scalar stores in loop() (int_stores = 4,099); >= 80% of them miss L1D (l1d_store_misses) on a footprint that fits L2, with ~0 warm page walks; and, strictly, warm cycles per store > 10% above an L1D-resident control.

**Original description:** Repeatedly store, L2 Cache Resident

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, branch predictor scrubbed before each run; details in [results/STL2.notes.md](../results/STL2.notes.md)):
- Cold: 5.54 cycles/iteration; warm: 4.17, with 3,703 L1D store misses (0.90 per store) and 3,556 writebacks per ROI. With the stores kept inside the L1D: 4.15; with no stores: 4.01.
- Limited by the 4-cycle LFSR dependency chain; the M1 overlaps the L2 store misses completely (the strict speed condition fails).
- **Verdict: OK WITH NOTES.** The stores do go to L2 as "L2 Cache Resident" says, but the cycles measure the LFSR chain, not store-miss cost. Use [STL2_m1](../STL2_m1/) for store-miss-limited throughput.

**Changes for the M1:**
- None; it builds and runs unchanged (one scalar 32-bit store per iteration, none dropped). [STL2_m1](../STL2_m1/) interleaves eight LFSRs so the misses set the speed.
- Cold counts 63 more instructions and ~5.6K more cycles than warm: first-touch write page faults on the 63 untouched .bss pages of `arr`; warm-up removes them.
