# M_Dyn: loads and stores whose aliasing changes every iteration

**Tests:** Each iteration loads one of 32 int slots and stores to another, both picked by LFSRs, so whether a load aliases a recent store (and can be forwarded from it) changes unpredictably; it stresses store-to-load forwarding and memory disambiguation in the load/store unit.

**Original description:** Load Store Access with Differeing dynmaic dependences.

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, no branch predictor scrub; details in [results/M_Dyn.notes.md](../results/M_Dyn.notes.md)):
- Cold: 18.45 cycles/iteration, 0.78 L1D load misses/iteration (3,189 per ROI); warm: 17.60 and 0.80 (3,270).
- Limited by L1D conflict misses: the 32 slots are 256 KB apart, so all fall in one 8-way L1D set. With the slots spread over different sets, the loop runs at ~6.0 cycles/iteration with or without aliasing, so the dependences themselves cost nothing measurable.
- **Verdict: OK WITH NOTES.** The port is clean and the loop creates the changing dependences the original description describes, but its cycles mostly measure the set conflict, and none of our counters sees forwarding or ordering violations directly.

**Changes for the M1:**
- None; it builds and runs unchanged.
- Left unfixed: the 256 KB slot spacing (AMULT) that puts all 32 slots in one L1D set; it would conflict on the original machine too.
- Cold counts 47 more instructions than warm: page faults on the 32 untouched .bss slot pages (15 read via the zero page first); warm-up moves them out of the ROI.
