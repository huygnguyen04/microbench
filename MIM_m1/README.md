# MIM_m1: eight independent load streams that miss L1D (capacity, no conflicts)

**Tests:** M1 version of [MIM](../MIM/). Each iteration loads eight ints 640 B apart from a 1.25 MB written array, so every load misses L1D by capacity (lines spread evenly over all sets) and is served by L2; the loads are independent, so it measures memory-level parallelism.

**OK means:** 8 loads per iteration in loop() with no address depending on another load; >= 80% of loads miss L1D warm; <= 4.5 cycles per miss (>= 4 in flight); lines spread over all L1D sets.

**Original description:** 8 Streams independent memory access, no conflicts

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, branch predictor scrubbed before each run; details in [results/MIM_m1.notes.md](../results/MIM_m1.notes.md)):
- Cold: 16.07 cycles/iteration, 65,490 L1D load misses per ROI (99.93%); warm: 16.02 and 65,541 (100.0%) (8,192 iterations, 8 loads each; int_loads 65,543).
- Limited by L1D miss handling: 2.0 cycles per miss, about 8.5 misses in flight, versus about 136 cycles/iteration if they were serialized.
- **Verdict: OK.** (all four conditions pass). The 8 streams miss L1D on 99.9% of loads with no set conflicts and the misses overlap at 2.0 cycles each, the memory-level parallelism the original description describes.

**Changes for the M1:**
- arr is written (memset to 0) before the ROI, so it gets real pages instead of MIM's shared zero page; aligned to 128 B so each stream stays in one line for all 32 passes.
- Stream spacing 160 ints (640 B, 5 lines) instead of 512 B, so the lines fill all 128 L1D sets evenly (16 each) instead of every 4th set; ASIZE 1.25 MB so each pass touches 256 KB of lines, twice the L1D (256 inner trips per pass instead of 64).
