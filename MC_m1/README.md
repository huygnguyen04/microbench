# MC_m1: L1D conflict misses from 16 same-set load streams

**Tests:** M1 version of [MC](../MC/). Each iteration loads one float from each of 16 arrays aligned to the 16 KB way size, so 16 lines compete for each 8-way L1D set, and adds each into its own accumulator so the misses show in cycles.

**Original description:** Conflict Misses (tune to your cache arch. by adding more streams)

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs; details in [results/MC_m1.notes.md](../results/MC_m1.notes.md)):
- Cold: 83,900 L1D load misses per ROI (64% of 131,072 loads), 14.72 cycles/iteration; warm: 83,968 and 14.74 (8,192 iterations).
- Limited by L1D conflict misses refilled from L2: the same machine code with the streams spread over different sets runs at 6.61 cycles/iteration with 119 misses.
- **Verdict: OK.** With 16 same-set streams on real pages, 64% of loads miss (versus 1 for MC) and the loop is about twice as slow as the identical code with the streams fitted into the ways.

**Changes for the M1:**
- Arrays are written (memset to 0) before the ROI, so they get real pages instead of the shared zero page that made MC's streams the same physical lines.
- 16 streams instead of 9 (2x the 8 ways), each aligned to 16 KB so all land in sets 0-3 regardless of linker order.
- One accumulator per stream instead of MC's serial 9-fadd chain, which hid every miss.
- Measured function renamed `loop` (MC: `loop3`) so run_m1.sh disassembles it.
