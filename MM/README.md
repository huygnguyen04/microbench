# MM: linked-list walk meant to miss in all caches

**Tests:** Walks a 32,769-node malloc'd linked list twice, adding each node's value; each `_next` load depends on the previous one, so the loop is meant to expose memory latency (L1D, L2 and DRAM misses on a dependent load chain).

**Original description:** Non-cache resident linked-list traversal

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, no branch predictor scrub; details in [results/MM.notes.md](../results/MM.notes.md)):
- Cold: 5.90 cycles/node visit, 13,512 L1D load misses per ROI (about 14% of the ~98K lines touched); warm: 5.81 and 13,499.
- The 6 MB list fits in the 12 MB L2 and 8 MB SLC, and its nodes sit at a constant 192-byte stride that the L1D prefetcher follows, so the walk runs close to L1 latency instead of DRAM latency.
- **Verdict: PROBLEM.** The port is clean, but on the M1 this measures a prefetched, L2-resident walk, not a "non-cache resident" one (a temporary 24 MB copy still ran at only 20-23 cycles per node, bandwidth-limited).

**Changes for the M1:**
- None in this directory; it builds and runs unchanged.
- Left unfixed here: the list is too small and too regular for the M1. [MM_m1](../MM_m1/) fixes both (192 MB list, random link order).
