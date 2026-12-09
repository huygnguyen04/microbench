# STc_m1: consecutive stores to an L1-resident block, store-limited

**Tests:** M1 version of [STc](../STc/). Stores `arr[i] = i` to the same 4 KB block (arr[0..1023]) in consecutive order, 16 times, one 4-byte `str` per element, with the loop unrolled so that the L1D store rate, not the loop branch, sets the speed.

**OK means:** 16,384 scalar one-int stores in loop() (int_stores = 16,387, simd_stores = 0); warm L1D writebacks and store misses <= 0.01 per store; warm stores per cycle within 10% of the M1's 2 per cycle.

**Original description:** Repeatedly Store in consecutive access - L1 Cache

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, branch predictor scrubbed before each run; details in [results/STc_m1.notes.md](../results/STc_m1.notes.md)):
- Cold: 0.533 cycles/store, 497 L1D store misses per ROI; warm: 0.506, 0 store misses, 0 writebacks. The original STc ran 1.048 warm.
- Limited by the L1D store rate: 1.98 stores per cycle warm (16,387 `str w`, one taken branch per 8 stores).
- **Verdict: OK.** All three conditions pass: consecutive scalar stores hitting L1D at 2 per cycle; read the rate from warm runs (cold adds misses on the freshly written block, cause not determined).

**Changes for the M1:**
- Store loop unrolled 8 times (`#pragma GCC unroll 8`): STc's 4-instruction loop ran at one taken branch per cycle, so it showed 1 store per cycle.
- Makefile: `-fno-tree-vectorize` (as in STc) and `--param=aarch64-stp-policy=never`, so each element is still one 4-byte `str`; `arr` written (memset) before ROI_BEGIN(); the block, the values and the 16,384 stores are unchanged.
