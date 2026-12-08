# CRm: recursive merge sort

**Tests:** mergeSort() recursively sorts 256 random ints of randArr in place (255 merges, 1,724 compare steps). It tests recursive calls and returns plus a data-dependent compare branch in every merge step, which is close to a coin flip on random data.

**Original description:** Merge sort.

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, branch predictor scrubbed before each run; details in [results/CRm.notes.md](../results/CRm.notes.md)):
- Cold: 123.4 cycles/merge, 4.97 mispredicts/merge (1,267 per ROI, 0.73 per compare step); warm: 40.2 and 0.36 (91 per ROI), but warm sorts already-sorted data, so it is not comparable.
- Mispredicts on the compare branch set the speed cold, about 16.7 cycles each; memory plays no role.
- **Verdict: OK WITH NOTES.** The compare branch and recursion are intact and mispredict as expected; the warm run measures sorted input, and the source writes randArr[-1] out of bounds (also on x86).

**Changes for the M1:**
- None. gcc's vectorized copy loops were kept (x86 -O3 vectorizes them too).
- Left unfixed: merge()'s copy-back loop runs one element too far and writes randArr[-1].
