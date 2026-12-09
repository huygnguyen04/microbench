# CRm: recursive merge sort

**Tests:** mergeSort() recursively sorts 256 random ints of randArr in place (255 merges, 1,724 compare steps). It tests recursive calls and returns plus a data-dependent compare branch in every merge step, which is close to a coin flip on random data.

**OK means:** (1) the compare is a real branch in a recursive sort inside the ROI, counts in the model's range; (2) conditional mispredicts >= 0.4 per compare step from a fresh predictor; (3) the counted pass sorts the random input.

**Original description:** Merge sort.

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, branch predictor scrubbed before each run; details in [results/CRm.notes.md](../results/CRm.notes.md)):
- Cold: 122.0 cycles/merge, 4.92 mispredicts/merge (1,254 per ROI; 1,270 conditional, 0.74 per compare step, 0 return or indirect); warm: 40.2 and 0.35 (89 per ROI), but warm sorts already-sorted data, so it is not comparable.
- Mispredicts on the compare branch set the speed cold, about 16.7 cycles each; memory plays no role.
- **Verdict: OK WITH NOTES.** All conditions pass cold; (3) fails warm, only because our harness runs the ROI twice and the ROI sorts randArr in place (the original ran one pass). Use [CRm_m1](../CRm_m1/) for warm numbers on the same random input.

**Changes for the M1:**
- None. gcc's vectorized copy loops were kept (x86 -O3 vectorizes them too). Left unfixed: merge()'s copy-back loop runs one element too far and writes randArr[-1].
- M1 version: [CRm_m1](../CRm_m1/) sorts a copy of randArr on every pass, so cold and warm sort the same random data, and fixes the copy-back bound.
