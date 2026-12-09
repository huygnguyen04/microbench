# MM_st: linked-list walk with a store to each node, meant to miss in all caches

**Tests:** Walks a 32,769-node malloc'd linked list twice, storing `val = 7` to each node and loading its `_next` pointer; the dependent `_next` loads are meant to expose memory latency, with store traffic added (the store sibling of [MM](../MM/)).

**OK means:** the scalar dependent chase with one store and one `_next` load per node is in loop() (int_stores, int_loads = 1 per node + ROI code); >= 0.9 L1D load misses per load; warm cycles per node >= 240 (80% of the M1's ~300-cycle DRAM latency).

**Original description:** Non-cache resident linked-list traversal (with stores)

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, branch predictor scrubbed before each run; details in [results/MM_st.notes.md](../results/MM_st.notes.md)):
- Cold: 6.39 cycles/node visit, 0.178 L1D load misses/node; warm: 6.34 and 0.177. The stores almost never miss L1D (5 per ROI) but cost ~65K dirty 64 B writebacks per ROI, about 0.55 cycles per node over MM.
- The 6 MB list fits in the 12 MB L2 and 8 MB SLC, and its constant 192-byte stride lets the prefetcher keep 82% of links in L1D, so the chase runs near L1 latency, not DRAM latency.
- **Verdict: PROBLEM.** The miss-rate and latency conditions fail: this is not a non-cache-resident traversal on the M1; even an 8x larger list (probe) costs only ~52 cycles per node, so randomly ordered nodes are needed too. Use [MM_st_m1](../MM_st_m1/) for a DRAM-latency chase with stores.

**Changes for the M1:**
- None in this directory; it builds and runs unchanged. Left unfixed here: the list is too small and too regular for the M1. [MM_st_m1](../MM_st_m1/) fixes both (192 MB list, random link order).
