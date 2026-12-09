# CRm_m1: recursive merge sort of the same random data on every pass

**Tests:** M1 version of [CRm](../CRm/). Each ROI pass copies the same 256 random ints (randArr, never written) into a work array and recursively merge-sorts the copy (255 merges, 1,724 compare steps), so cold and warm passes sort identical unsorted input. It tests recursive calls and returns plus a data-dependent compare branch in every merge step.

**OK means:** (1) the compare is a real branch in a recursive sort inside the ROI, counts in the model's range; (2) conditional mispredicts >= 0.4 per compare step from a fresh predictor; (3) the counted pass sorts the random input.

**Original description:** Merge sort.

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, branch predictor scrubbed before each run; details in [results/CRm_m1.notes.md](../results/CRm_m1.notes.md)):
- Cold: 124.1 cycles/merge, 5.14 mispredicts/merge (1,311 per ROI; 1,289 conditional, 0.75 per compare step, 0 return or indirect); warm: 67.2 and 1.60 (409), on the same input.
- Compare-branch mispredicts set the speed, about 16 cycles each; warm shows the predictor memorizing much of one pass's 1,724 outcomes (likely still falling with more warm-up passes). The copy costs 442 cycles cold, 211 warm (~1.3%).
- **Verdict: OK.** All three conditions pass (warm mispredicts are lower by design: the same data again); the out-of-bounds write is gone, and the copy's cost is measured.

**Changes for the M1:**
- The ROI (now a noinline loop()) copies randArr[0..255] into work[] with memcpy and sorts work[]; the original sorted randArr in place, so its warm pass sorted already-sorted data. The copy's cost is measured with a copy-only control (`-DCOPY_ONLY`).
- merge()'s copy-back loop runs `i < num_elements` instead of `<=`, which wrote randArr[-1] out of bounds; work[] and temp[] are written, and randArr's pages mapped, before ROI_BEGIN().
