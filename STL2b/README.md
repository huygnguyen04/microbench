# STL2b: strided stores that conflict in a few L1D sets

**Tests:** A strided store sweep over a 512 KB int array (2 KB stride, 256 x 256 stores); each outer pass puts 32 lines into each of 8 L1D sets, so every line is evicted before it is stored again and the stores miss to L2. It stresses L1D store-miss throughput (read-for-ownership plus dirty writebacks).

**Original description:** Repeatedly Store, L2 Resident (occasional stores)

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, branch predictor scrubbed before each run; details in [results/STL2b.notes.md](../results/STL2b.notes.md)):
- Cold: 8.20 cycles/store; warm: 7.22 (versus 1.17 for the same loop with the stores spread over all sets). Mispredicts: 271 cold, 259 warm per ROI (every 256-trip inner-loop exit).
- Limited by store misses to L2: about 6 cycles per store over the ~1-cycle floor, with only ~2.4 misses overlapping on average (inferred); `l1d_load_misses` (12-13) counts loads only and cannot see them.
- **Verdict: OK WITH NOTES.** The port is clean and the stores do miss, but none of our counters counts the ~65K store misses; their cost shows only in cycles.

**Changes for the M1:**
- None; it builds and runs unchanged (one scalar store per inner iteration, none dropped).
- Cold counts 31 more instructions than warm: first-touch write page faults on 31 untouched .bss pages of `arr`.
- Warm cycles vary 6.9-7.3 per store between 5-run blocks; the scrub raised cold by ~7% (mechanism not identified).
