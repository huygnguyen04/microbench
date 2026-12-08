# MC: L1D conflict misses from nine same-set load streams

**Tests:** Each iteration loads one float from each of nine arrays placed a multiple of the cache way size apart, so all nine streams compete for the same L1D sets, and adds them into one float sum. It is meant to stress L1D set conflicts (conflict misses).

**Original description:** Conflict Misses (tune to your cache arch. by adding more streams)

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs; details in [results/MC.notes.md](../results/MC.notes.md)):
- Cold: 1 L1D load miss per ROI (of 73,728 loads), 27.13 cycles/iteration; warm: 0 misses, 27.02 cycles/iteration (8,192 iterations).
- Limited by the serial chain of 9 dependent fadds (3 cycles each), not by the cache: there are no conflict misses.
- **Verdict: PROBLEM.** The never-written arrays all map to the kernel's shared zero page, so the L1D sees only 2 physical lines per set; even with real pages the 9 streams miss only ~14.5% of the time and the fadd chain hides those misses from the cycle count.

**Changes for the M1:**
- None in this directory (it builds and runs unchanged; the "tune to your cache arch" step was not done here).
- Left unfixed here: the zero-page aliasing, too few streams for 8 ways, and the serial fadd chain. All three are fixed in [MC_m1](../MC_m1/).
