# ML2_st: dependent-load walk over a 1 MB array, with a store per step

**Tests:** the ML2 LFSR walk (each of 65,535 loads takes its address from the previous load's value, over a 1 MB array) plus a store to another field of the same element on every step; it stresses L2 load latency with dirty lines in the L1D.

**Original description:** L2 resident linked list traversal (stores)

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, no branch-predictor scrub; details in [results/ML2_st.notes.md](../results/ML2_st.notes.md)):
- Cold: 28.35 cycles/iteration (one load + one store), 59,364 L1D load misses per run; warm: 27.96 and 59,329 (90.5% of loads).
- The dependent load chain with an L2 hit on most steps limits the speed; the stores add about 3.5 cycles/iteration over a load-only walk (24.2), likely from dirty-line writebacks or the store's miss (inferred).
- **Verdict: OK WITH NOTES.** The walk is L2-resident and latency-bound as intended; a cold run takes two page faults per page of arr, and the stores' cost shows only in cycles.

**Changes for the M1:** None. Unlike ML2, there is no zero-page problem: the ROI's own stores give every page of arr its own physical page.
