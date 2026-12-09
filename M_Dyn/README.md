# M_Dyn: loads and stores whose aliasing changes every iteration

**Tests:** Each iteration loads one of 32 int slots and stores to another, both picked by LFSRs, so whether a load aliases a recent store (and can be forwarded from it) changes unpredictably; it stresses store-to-load forwarding and memory disambiguation in the load/store unit.

**OK means:** one load and one store per iteration in loop() (int_loads = int_stores = 4,096 + ROI code); warm L1D misses <= 0.01 per iteration; the dependence cost measured directly (mem_order_violations, and cycles within 10% of a no-aliasing control or explained by violations).

**Original description:** Load Store Access with Differeing dynmaic dependences.

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, branch predictor scrubbed before each run; details in [results/M_Dyn.notes.md](../results/M_Dyn.notes.md)):
- Cold: 18.56 cycles/iteration, 0.78 L1D load misses/iteration (3,213 per ROI); warm: 17.44 and 0.79 (3,232), with as many store misses (3,191) and 312 memory-order violations per ROI.
- Limited by L1D conflict misses: the 32 slots are 256 KB apart, so all fall in one 8-way L1D set. The ~300-310 violations per ROI come with that conflict: with the slots spread over different sets ([M_Dyn_m1](../M_Dyn_m1/)) there are none.
- **Verdict: PROBLEM.** (was OK WITH NOTES). The loop has the changing dependences, but the cache-miss condition fails: its cycles measure a set conflict nothing in the description asks for. Use [M_Dyn_m1](../M_Dyn_m1/) for the cost of the dependences alone.

**Changes for the M1:**
- None; it builds and runs unchanged. Left unfixed: the 256 KB slot spacing (AMULT) that puts all 32 slots in one L1D set (it would conflict on the original machine too); [M_Dyn_m1](../M_Dyn_m1/) puts the slots one line apart.
- Cold counts 47 more instructions than warm: page faults on the 32 untouched .bss slot pages (15 read via the zero page first); warm-up moves them out of the ROI.
