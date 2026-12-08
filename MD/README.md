# MD: pointer chase through a linked list that fits in L1D

**Tests:** The loop walks a 2,049-node linked list four times, so each load's address comes from the previous load. It measures the L1D load-to-use latency of a dependent load chain.

**Original description:** Cache resident Linked List Traversal

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs; details in [results/MD.notes.md](../results/MD.notes.md)):
- Cold: 3.29 cycles/node, 250 L1D load misses per ROI; warm: 3.02 cycles/node, 0 misses (8,196 node visits).
- Limited by the 3-cycle L1D load-to-use latency of the `ldr x2,[x2,#8]` chain; cold adds misses on part of the list on the first traversal.
- **Verdict: OK.** Warm, the pointer chase runs at 3.02 cycles per node with 0 L1D misses, the M1's 3-cycle L1D latency; cold adds about 250 misses (about 0.3 cycles per node).

**Changes for the M1:** None.
