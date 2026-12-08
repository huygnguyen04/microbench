# MM_st_m1: linked-list walk with stores, from DRAM (192 MB, random order)

**Tests:** M1 version of [MM_st](../MM_st/). Walks a 1,048,577-node list twice in a random link order, storing to each node and loading its `_next` pointer, so every node visit is a dependent load from DRAM plus a store miss; it stresses DRAM latency, address translation and dirty-line writebacks. It walks the same list in the same order as [MM_m1](../MM_m1/).

**Original description:** Non-cache resident linked-list traversal (with stores)

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, no branch predictor scrub; details in [results/MM_st_m1.notes.md](../results/MM_st_m1.notes.md)):
- Cold: 360.7 cycles/node visit (~121 ns), 0.999 L1D load misses/node; warm: 358.1 and 0.999. The original MM_st measured 6.29.
- Limited by DRAM latency of the dependent `_next` chain, plus about 25-30 cycles per node of address translation; the stores add write traffic but are off the chain.
- **Verdict: OK WITH NOTES.** It is now the non-cache-resident store-and-chase walk the original description describes; notes: cold and warm instruction medians differ by 1 (interrupt noise), and it is ~7% faster per node than MM_m1 for a reason the counters do not show.

**Changes for the M1:**
- `LEN` 32768 -> 1048576: the list is 192 MB, about 10x L2 + SLC, instead of 6 MB, which fits in the 12 MB L2.
- main() links the nodes in a fixed-seed random order (Fisher-Yates shuffle, splitmix64) before the ROI, so the prefetcher cannot follow a constant 192-byte stride. Setup code is identical to MM_m1's, so the pair differs only in the loop body.
- `loop()`, the node struct, `ITERS` and the build flags are unchanged.
