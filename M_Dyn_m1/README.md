# M_Dyn_m1: loads and stores whose aliasing changes every iteration, without set conflicts

**Tests:** M1 version of [M_Dyn](../M_Dyn/). Each iteration loads one of 32 int slots and stores to another, both picked by the original's two LFSRs, so whether a load aliases a recent store changes unpredictably; the slots are now one L1D line apart, so every access hits L1D and only the store-to-load dependences (forwarding, memory disambiguation, ordering violations) are left to cost anything.

**OK means:** one load and one store per iteration in loop() (int_loads = int_stores = 4,096 + ROI code); warm L1D misses <= 0.01 per iteration; the dependence cost measured directly (mem_order_violations, and cycles within 10% of the no-aliasing control or explained by violations).

**Original description:** Load Store Access with Differeing dynmaic dependences.

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, branch predictor scrubbed before each run; details in [results/M_Dyn_m1.notes.md](../results/M_Dyn_m1.notes.md)):
- Cold: 4.73 cycles/iteration; warm: 4.68, 0 L1D misses, 0 memory-order violations (M_Dyn: 324). No-aliasing control: 4.66 warm; no load or store at all: 4.87, so the two LFSR chains set the speed.
- **Verdict: OK.** All four conditions pass: the changing dependences are kept and cost nothing measurable on the M1. Forwarding latency stays off the critical path, as in the original.

**Changes for the M1:**
- `AMULT` 65536 -> 32: slots 128 B (one line) apart instead of 256 KB, which put all 32 slots in one 8-way L1D set; arrays aligned to a line.
- `arr1` and `arr2` written (memset) before ROI_BEGIN(): no page faults or zero-page reads in the ROI.
- `STARR` macro (default `arr1`, as the original) builds the no-aliasing control from the same source (`-DSTARR=arr2`); the LFSRs, the 4,096 iterations and the load/store pattern are unchanged.
