# STc: consecutive stores to an L1-resident block

**Tests:** Stores `arr[i] = i` to the same 4 KB block (arr[0..1023]) in consecutive order, 16 times, so after the first pass every store hits L1D; it stresses the scalar store path and L1D store throughput.

**Original description:** Repeatedly Store in consecutive access - L1 Cache

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, branch predictor scrubbed before each run; details in [results/STc.notes.md](../results/STc.notes.md)):
- Cold: 1.113 cycles/store, 78 mispredicts per ROI; warm: 1.047 and 20 (about 1.03 per store after removing mispredicts).
- Limited by one taken branch per cycle (this 4-instruction loop issues 1 store per cycle), not by the L1D, which sustains 2 stores per cycle in an unrolled temporary copy.
- **Verdict: OK WITH NOTES.** After the fix the stores all run at the loop's issue rate, i.e. they hit L1D, but the loop is branch-limited and none of our counters counts stores or store misses.

**Changes for the M1:**
- Makefile: added `-fno-tree-vectorize`. gcc -O3 had turned the loop into one 16-byte NEON store per 4 elements (1.76 cycles per vector store), not the one-int stores the source and the original description describe.
- With the scrub, cold is 6.4% slower than warm (mispredicts and cold instruction cache, not the stores).
