# ML2: dependent-load walk over a 1 MB array (L2 latency)

**Tests:** a 16-bit LFSR picks the next element of a 1 MB array and the loaded value is added back into the LFSR, so each load's address depends on the previous load; 65,535 loads per run, meant to stress L2 load latency.

**Original description:** L2 resident (depending on LFSR settings) linked list traversal

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, no branch-predictor scrub; details in [results/ML2.notes.md](../results/ML2.notes.md)):
- Cold: 19.01 cycles/iteration (one load), 446 L1D load misses per run; warm: 18.79 cycles/iteration, 0 L1D load misses.
- `arr` is never written, so all its pages map to the kernel's single zero page and the walk hits in L1D; the 18.8 cycles are an L1D slowdown from 64 virtual pages aliasing one physical page, not L2 latency. With real pages (temporary memset copy, not committed) it works as intended: 90.5% L1D misses, 24.2 cycles/iteration.
- **Verdict: PROBLEM.** The port is clean, but on Linux the 1 MB walk reads one shared zero page, so it is not an L2-resident traversal.

**Changes for the M1:**
- None in this directory; it builds and runs on ARM64 unchanged.
- Zero-page problem left unfixed here on purpose; [ML2_m1](../ML2_m1/) writes the array before the ROI.
