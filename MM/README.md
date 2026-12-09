# MM: linked-list walk meant to miss in all caches

**Tests:** Walks a 32,769-node malloc'd linked list twice, adding each node's value; each `_next` load depends on the previous one, so the loop is meant to expose memory latency (L1D, L2 and DRAM misses on a dependent load chain).

**OK means:** the scalar dependent `_next` chase is in loop() (int_loads = 2 per node + ROI code); >= 0.9 L1D load misses per load; warm cycles per node >= 240 (80% of the M1's ~300-cycle DRAM latency).

**Original description:** Non-cache resident linked-list traversal

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, branch predictor scrubbed before each run; details in [results/MM.notes.md](../results/MM.notes.md)):
- Cold: 5.81 cycles/node visit, 13,457 L1D load misses per ROI (0.10 per load); warm: 5.80 and 13,487. Only 0-2 data page-table walks per ROI: the 385 pages fit in the L2 TLB.
- The 6 MB list fits in the 12 MB L2 and 8 MB SLC, and its nodes sit at a constant 192-byte stride that the L1D prefetcher follows, so the walk runs close to L1 latency instead of DRAM latency.
- **Verdict: PROBLEM.** The miss-rate and latency conditions fail: on the M1 this measures a prefetched, L2-resident walk, not a "non-cache resident" one (a temporary 24 MB copy still ran at only 20-23 cycles per node, bandwidth-limited). Use [MM_m1](../MM_m1/) for a DRAM-latency pointer chase.

**Changes for the M1:**
- None in this directory; it builds and runs unchanged. Left unfixed here: the list is too small and too regular for the M1. [MM_m1](../MM_m1/) fixes both (192 MB list, random link order).
