# MCS: L1D conflict misses from nine same-set store streams

**Tests:** Each iteration stores one float to each of nine arrays placed a multiple of the cache way size apart, so their lines compete for the same L1D sets. It is the store-only sibling of [MC](../MC/) and stresses L1D set conflicts on stores.

**Original description:** Confict Misses with Stores (tune to your cache arch)

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs; details in [results/MCS.notes.md](../results/MCS.notes.md)):
- Cold: 16.78 cycles/iteration, IPC 0.83; warm: 16.65 and 0.84 (8,192 iterations). The same stores spread over different sets run at 5.0 cycles/iteration.
- Limited by store conflict misses draining from the store queue (9 lines per 8-way set); without the conflict the limit would be 2 stores per cycle.
- **Verdict: OK WITH NOTES.** The nine store streams really conflict in the L1D (16.7 vs 5.0 cycles/iteration), but none of the five counters counts store misses (l1d_load_misses reads 0), so the conflict is visible only in cycles.

**Changes for the M1:**
- None. The "tune to your cache arch" step was not needed: 32 KB spacing is a multiple of the 16 KB way size, and the stores give each array its own physical page.
- A cold ROI takes 8 first-touch page faults (8 extra instructions); warm-up moves them out of the counted pass.
