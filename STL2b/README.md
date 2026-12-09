# STL2b: strided stores that conflict in a few L1D sets

**Tests:** A strided store sweep over a 512 KB int array (2 KB stride, 256 x 256 stores); each outer pass puts 32 lines into each of 8 L1D sets, so every line is evicted before it is stored again and the stores miss to L2. It stresses L1D store-miss throughput (read-for-ownership plus dirty writebacks).

**OK means:** 65,536 scalar stores in loop() (int_stores = 65,539); >= 80% of them miss L1D (l1d_store_misses) with the stored lines fitting L2 and ~0 warm page walks; warm cycles per store > 10% above the same stores spread over all sets (1.17).

**Original description:** Repeatedly Store, L2 Resident (occasional stores)

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, branch predictor scrubbed before each run; details in [results/STL2b.notes.md](../results/STL2b.notes.md)):
- Cold: 8.12 cycles/store (runs 7.93-8.71); warm: 7.02 (runs 6.47-7.50; versus 1.17 for the same loop with the stores spread over all sets), with 65,537 L1D store misses (1.00 per store) and 65,441 writebacks per ROI.
- Limited by store misses to L2: about 5.5-6 cycles per store over the ~1-cycle floor, with only ~2.4-2.6 misses overlapping on average (inferred).
- **Verdict: OK WITH NOTES.** All three conditions pass, but cycles vary about +-7% between 5-run blocks (warm 6.6-7.3 per store) with identical counts.

**Changes for the M1:**
- None; it builds and runs unchanged (one scalar store per inner iteration, none dropped).
- Cold counts 31 more instructions than warm (first-touch write page faults on 31 untouched .bss pages of `arr`); the scrub raised cold by ~7% (mechanism not identified).
