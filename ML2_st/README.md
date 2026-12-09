# ML2_st: dependent-load walk over a 1 MB array, with a store per step

**Tests:** the ML2 LFSR walk (each of 65,535 loads takes its address from the previous load's value, over a 1 MB array) plus a store to another field of the same element on every step; it stresses L2 load latency with dirty lines in the L1D.

**OK means:** >= 80% of the 65,535 loads miss L1D warm (1 MB = 8x the L1D); 20-40 cycles per step (L2 latency on the dependent chain, plus the store); one store per step into the visited element, >= 80% of them missing L1D; each load's address comes from the previous load.

**Original description:** L2 resident linked list traversal (stores)

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, branch predictor scrubbed before each run; details in [results/ML2_st.notes.md](../results/ML2_st.notes.md)):
- Cold: 28.62 cycles/iteration (one load + one store), 59,371 L1D load misses per run; warm: 27.95 and 59,329 (90.5% of loads).
- The dependent load chain with an L2 hit on most steps limits the speed; the stores add about 3.5 cycles/iteration over a load-only walk (24.2). Every missing step also has a store miss and a dirty writeback (warm: 59,327 store misses, 59,217 dirty 64 B halves written back); which of the two costs the cycles is inferred, not measured.
- **Verdict: OK WITH NOTES.** The walk is L2-resident and latency-bound as intended; a cold run takes two page faults per page of arr inside the ROI, so read warm runs.

**Changes for the M1:** None. Unlike ML2, there is no zero-page problem: the ROI's own stores give every page of arr its own physical page.
