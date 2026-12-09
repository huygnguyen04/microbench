# MCS: L1D conflict misses from nine same-set store streams

**Tests:** Each iteration stores one float to each of nine arrays placed a multiple of the cache way size apart, so their lines compete for the same L1D sets. It is the store-only sibling of [MC](../MC/) and stresses L1D set conflicts on stores.

**OK means:** loop3 in the ROI stores to more same-set lines than the 8 L1D ways, on distinct memory; >= 10% of stores miss L1D warm; warm cycles >= 10% above the same stores without the conflict.

**Original description:** Confict Misses with Stores (tune to your cache arch)

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, branch predictor scrubbed before each run; details in [results/MCS.notes.md](../results/MCS.notes.md)):
- Cold: 16.79 cycles/iteration, IPC 0.83; warm: 16.70 and 0.84 (8,192 iterations). The same stores spread over different sets run at 5.0 cycles/iteration.
- 10,724 L1D store misses per ROI warm (14.5% of 73,728 stores, 1.31 per iteration), about 8.9 cycles each: limited by store conflict misses (9 lines per 8-way set); without the conflict the limit would be 2 stores per cycle.
- **Verdict: OK.** (all three conditions pass). The nine store streams really conflict in the L1D, now counted directly (l1d_store_misses) as well as seen in cycles (16.7 vs 5.0 cycles/iteration).

**Changes for the M1:**
- None. The "tune to your cache arch" step was not needed: 32 KB spacing is a multiple of the 16 KB way size, and the stores give each array its own physical page.
- A cold ROI takes 8 first-touch page faults (8 extra instructions); warm-up moves them out of the counted pass.
