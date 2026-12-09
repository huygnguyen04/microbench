# MD: pointer chase through a linked list that fits in L1D

**Tests:** The loop walks a 2,049-node linked list four times, so each load's address comes from the previous load. It measures the L1D load-to-use latency of a dependent load chain.

**OK means:** loop() in the ROI is a pointer chase (each load's address from the previous load); <= 1% of node visits miss L1D in warm runs; warm cycles per node within 20% of the 3-cycle L1D latency (3.0-3.6).

**Original description:** Cache resident Linked List Traversal

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, branch predictor scrubbed before each run; details in [results/MD.notes.md](../results/MD.notes.md)):
- Cold: 3.35 cycles/node, 246 L1D load misses per ROI; warm: 3.02 cycles/node, 0 misses (8,196 node visits; int_loads 16,397 = 2 per node plus the ROI code).
- Limited by the 3-cycle L1D load-to-use latency of the `ldr x2,[x2,#8]` chain.
- **Verdict: OK.** All three conditions pass; warm, the chase runs at 3.02 cycles per node with 0 misses (cold adds 246 misses on the freshly written list, a suite-wide cold effect; see results/REPEATABILITY.md).

**Changes for the M1:** None.
