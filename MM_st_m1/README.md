# MM_st_m1: linked-list walk with stores, from DRAM (192 MB, random order)

**Tests:** M1 version of [MM_st](../MM_st/). Walks a 1,048,577-node list twice in a random link order, storing to each node and loading its `_next` pointer, so every node visit is a dependent load from DRAM plus a store miss; it stresses DRAM latency, address translation and dirty-line writebacks. It walks the same list in the same order as [MM_m1](../MM_m1/).

**OK means:** the scalar dependent chase with one store and one `_next` load per node is in loop() (int_stores, int_loads = 1 per node + ROI code); >= 0.9 L1D load misses per load; warm cycles per node >= 240 (80% of the M1's ~300-cycle DRAM latency).

**Original description:** Non-cache resident linked-list traversal (with stores)

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, branch predictor scrubbed before each run; details in [results/MM_st_m1.notes.md](../results/MM_st_m1.notes.md)):
- Cold: 358.4 cycles/node visit (~120 ns), 0.999 L1D load misses/node; warm: 357.8 and 0.999. Every store misses too: 0.999 L1D store misses and 1.0 dirty 64 B writebacks per node. The original MM_st measured 6.39.
- Limited by DRAM latency of the dependent `_next` chain, plus about 25-30 cycles per node of address translation (0.76 page walks per node); the stores add write traffic but are off the chain.
- **Verdict: OK WITH NOTES.** All three conditions pass; note: it is ~7% faster per node than MM_m1 (same list, same page walks) for a reason the counters do not show.

**Changes for the M1:**
- `LEN` 32768 -> 1048576: the list is 192 MB, about 10x L2 + SLC, instead of 6 MB, which fits in the 12 MB L2.
- main() links the nodes in a fixed-seed random order (Fisher-Yates shuffle, splitmix64) before the ROI, setup identical to MM_m1's, so the pair differs only in the loop body; `loop()`, the node struct, `ITERS` and the build flags are unchanged.
