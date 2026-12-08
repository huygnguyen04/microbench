# MM_m1: linked-list walk from DRAM (192 MB, random order)

**Tests:** M1 version of [MM](../MM/). Walks a 1,048,577-node linked list twice in a random link order, so every node visit is a dependent `_next` load served from DRAM; it stresses DRAM load latency and address translation (L1 dTLB, L2 TLB, page walks).

**Original description:** Non-cache resident linked-list traversal

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, no branch predictor scrub; details in [results/MM_m1.notes.md](../results/MM_m1.notes.md)):
- Cold: 386.3 cycles/node visit (~129 ns), 1.998 L1D load misses/node; warm: 385.7 and 1.998. The original MM measured 5.90.
- Limited by DRAM latency of a dependent chain with one miss in flight; about 25-30 cycles per node of that is address translation (nearly every node misses the ~160-entry L1 dTLB).
- **Verdict: OK.** It is now the non-cache-resident pointer chase the original description describes, cold and warm alike.

**Changes for the M1:**
- `LEN` 32768 -> 1048576: the list is 192 MB, about 10x L2 + SLC, instead of 6 MB, which fits in the 12 MB L2.
- main() links the nodes in a fixed-seed random order (Fisher-Yates shuffle, splitmix64) before the ROI, so the prefetcher cannot follow a constant 192-byte stride as it does in MM.
- `loop()`, the node struct, `ITERS` and the build flags are unchanged.
