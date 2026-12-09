# STc: consecutive stores to an L1-resident block

**Tests:** Stores `arr[i] = i` to the same 4 KB block (arr[0..1023]) in consecutive order, 16 times, so after the first pass every store hits L1D; it stresses the scalar store path and L1D store throughput.

**OK means:** 16,384 scalar one-int stores in loop() (int_stores = 16,387, simd_stores = 0); warm L1D writebacks and store misses <= 0.01 per store; warm cycles per store within 10% of the loop's issue limit (1.0, one taken branch per cycle).

**Original description:** Repeatedly Store in consecutive access - L1 Cache

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, branch predictor scrubbed before each run; details in [results/STc.notes.md](../results/STc.notes.md)):
- Cold: 1.111 cycles/store, 86 mispredicts per ROI; warm: 1.048 and 20 (1.03 after mispredicts), 0 writebacks. Limited by one taken branch per cycle (16,391 taken branches per ROI), not by the L1D, which sustains 2 stores per cycle when unrolled.
- 0xc0 reports 6,400 L1D store misses per warm ROI (0.39 per store), which nothing else supports (0 writebacks, cycles at the branch limit, 0 in STc_m1); cause not determined.
- **Verdict: OK WITH NOTES.** The stores hit L1D and run at the loop's issue rate, but the loop is branch-limited at 1 store per cycle, and its 0xc0 count is unexplained. Use [STc_m1](../STc_m1/) for the L1D store rate (2 stores per cycle).

**Changes for the M1:**
- Makefile: added `-fno-tree-vectorize`. gcc -O3 had turned the loop into one 16-byte NEON store per 4 elements (1.76 cycles per vector store), not the one-int stores the source and the original description describe.
- Left unchanged here: the 4-instruction loop that is branch-limited on the M1. [STc_m1](../STc_m1/) unrolls it 8x.
