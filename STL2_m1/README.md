# STL2_m1: random stores over an L2-resident array, store-miss-limited

**Tests:** M1 version of [STL2](../STL2/). Eight interleaved copies of the original LFSR store to the same 4,096 structs of a 1 MB array (3.3K distinct lines, 415 KB, 3x the L1D), fast enough that the L1D store misses to L2 (line fills and dirty writebacks), not the LFSR, limit the loop.

**OK means:** 4,096 scalar stores in loop() (int_stores = 4,099); >= 80% of them miss L1D (l1d_store_misses) on a footprint that fits L2, ~0 warm page walks; warm cycles per store > 10% above the L1D-resident control.

**Original description:** Repeatedly store, L2 Cache Resident

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, branch predictor scrubbed before each run; details in [results/STL2_m1.notes.md](../results/STL2_m1.notes.md)):
- Cold: 2.48 cycles/store (noisy); warm: 1.922, 3,703 L1D store misses and 3,539 writebacks (64 B halves) per ROI. The same code on a 64 KB L1D-resident window: 1.108 warm, 4 store misses. The original STL2 ran 4.17.
- Limited by L1D store misses to L2: one line filled every 2.16 cycles warm.
- **Verdict: OK.** All three conditions pass: the store misses, counted directly, set the speed; read it from warm runs (cold has a start-up cost).

**Changes for the M1:**
- Eight independent copies of the original LFSR, seeded 512 steps apart so together they store to exactly the original's 4,096 structs; the single 4-cycle LFSR chain hid one L2 store miss per step completely.
- `memset(arr, 0, sizeof arr)` before ROI_BEGIN() (no page faults in the ROI, the array starts in L2); an `IDXMASK` macro (no-op by default) builds the L1D-resident control (64 KB window) from the same source.
