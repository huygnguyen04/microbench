# MC: L1D conflict misses from nine same-set load streams

**Tests:** Each iteration loads one float from each of nine arrays placed a multiple of the cache way size apart, so all nine streams compete for the same L1D sets, and adds them into one float sum. It is meant to stress L1D set conflicts (conflict misses).

**OK means:** loop() in the ROI reads more same-set lines than the 8 L1D ways, on distinct memory; >= 10% of loads miss L1D warm; warm cycles >= 10% above the same code without the conflict.

**Original description:** Conflict Misses (tune to your cache arch. by adding more streams)

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, branch predictor scrubbed before each run; details in [results/MC.notes.md](../results/MC.notes.md)):
- Cold: 1 L1D load miss per ROI, 27.14 cycles/iteration; warm: 0 misses, 27.02 cycles/iteration (8,192 iterations). simd_loads counts all 73,728 loads, so the loads run; they just hit.
- Limited by the serial chain of 9 dependent fadds (3 cycles each), not by the cache: there are no conflict misses.
- **Verdict: PROBLEM.** (all three conditions fail). The never-written arrays all map to the kernel's shared zero page, so the L1D sees only 2 physical lines per set; even with real pages the fadd chain hides the misses. Use [MC_m1](../MC_m1/) for conflict misses that show in cycles.

**Changes for the M1:**
- None here (builds and runs unchanged; "tune to your cache arch" not done). Left unfixed: the zero-page aliasing, too few streams for 8 ways, the serial fadd chain.
- M1 version: [MC_m1](../MC_m1/) fixes all three (written arrays, 16 same-set streams, one accumulator per stream).
