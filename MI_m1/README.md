# MI_m1: eight scalar, independent load streams, all in L1D

**Tests:** M1 version of [MI](../MI/). Sums the same 8 KB int array 32 times, eight elements per source iteration, each element loaded by its own scalar `ldr` into its own accumulator, so the eight load streams are independent and all hit in L1D; it stresses the number of loads the core can issue per cycle.

**OK means:** loop() in the ROI loads every element, no load address depending on another load; <= 1% of loads miss L1D warm; <= 4 cycles per 8 loads (a dependent chain would take 24).

**Original description:** 8 Streams of independent memory access, all cache resident.

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, branch predictor scrubbed before each run; details in [results/MI_m1.notes.md](../results/MI_m1.notes.md)):
- Cold: 2.75 cycles per source iteration (8 loads), 490 L1D load misses per ROI (runs 316-580); warm: 2.68, 0 misses. The original MI ran 2.35 warm as a vector loop.
- Limited by the three load ports: 2.98 loads per cycle warm (int_loads 65,546 = 65,536 `ldr w` + 10), about 3.0 after mispredicts, and the same without the unroll.
- **Verdict: OK.** All three conditions pass, at the load-port limit (cold adds ~490 misses on the freshly written array, a suite-wide cold effect; see results/REPEATABILITY.md).

**Changes for the M1:**
- Eight accumulators, one per load stream, instead of one `t`: a single `t` made gcc vectorize the loop, and a scalar build was bound by `t`'s 9-add serial chain.
- Makefile: `-fno-tree-vectorize` and `--param=aarch64-ldp-policy=never` (one 4-byte `ldr` per element); inner loop unrolled 4 times; `arr` filled before ROI_BEGIN() (real pages); sizes, passes and the loads themselves unchanged.
