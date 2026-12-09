## Benchmark
M1 version of CRm, recursive control flow: "Merge sort.". Each ROI pass copies the first 256 ints of randArr (random values 0..16383, never written) into work[] and recursively merge-sorts work[] with temp[] as scratch, so every pass, cold or warm, sorts the same unsorted data; the hardware sees recursive calls and returns plus a data-dependent compare branch in every merge step.

## Expected (written before measuring)
- Code (gcc 16.2.1 -O3 static build of this source on the M1, temp folder deleted): loop() at 0x4016e0 calls memcpy(work, randArr, 1024) through the static binary's PLT stub (an indirect `br`), then tail-calls `mergeSort.constprop.0`, which is CRm's code with work instead of randArr: two recursion levels and the final 256-element merge inlined (its tail and copy-back done by memcpy calls), `m_sort.part.0` called 4 times on 64-element ranges, the other 254 merges real calls of `merge`. In `merge` the compare is still `cmp w5,w7; b.ge` (no csel); tail and copy-back loops vectorized for long runs, scalar for short ones, as in CRm. The copy-back now runs `i < num_elements` (fixed bound).
- Python model of the source on the seeded data: the same **255 merges, 1,724 compare steps (888 go left)** and 324 tail elements as CRm, and the same 1,724-outcome compare sequence; the copy-back moves 2,048 elements instead of 2,303 (one fewer per merge). Per-iteration values below are **per merge**.
- Instructions: CRm's 42,888 minus about 1.3 K for the 255 fewer copy-back elements (most in the 224 small merges, scalar loop of 6 instructions per element), plus about 150 for loop(), the PLT stub and a 1 KB memcpy: **about 41.5-42 K per ROI (~164 per merge)**. Branches: CRm's 8,749 minus ~225 plus ~25: **about 8.5 K (~33 per merge)**.
- Mispredicts cold: the same compare sequence from the same scrubbed predictor as CRm cold: **about 1,250-1,300 (~5 per merge)**, nearly all conditional (cond_mispredicts); return mispredicts about 0 (at most ~8 frames deep); a few indirect mispredicts (PLT `br` to memcpy, cold).
- Mispredicts warm (one uncounted pass first): the counted pass sorts exactly what the warm-up pass sorted, so the predictor has seen the 1,724-outcome sequence once. CRm's old unscrubbed back-to-back cold runs (1,298, then 692 after one previous run of the same data) suggest **about 500-800 warm**, i.e. the M1 predictor partly memorizes one pass of a 1,724-branch random sequence. That is the honest warm number for "sort the same data again"; it is not a different input any more.
- Cycles cold: CRm's 31.5 K minus the fewer copy-back elements (~-0.3 K) plus the copy (8 cold lines of randArr, from L2 or DRAM, ~0.1-0.4 K): **about 31-32 K (~123 per merge), IPC ~1.35**; warm: fewer mispredicts at ~16.7 cycles each (CRm's fit): **about 20-26 K**.
- L1D load misses: cold about 8-20 (the 8 lines of randArr[0..255], read for the first time in the ROI; work, temp and the stack were written just before), warm 0.
- Copy-only control (same source with `-DCOPY_ONLY`: loop() only does the memcpy): about 100-150 instructions, ~15-25 branches, **~150-500 cycles cold, ~50-100 warm**, so the copy is about 1% of the sort.
- What limits the speed: mispredicts of the data-dependent compare branch, as in CRm; not cache misses.

## Changes
New directory CRm_m1, started as a copy of CRm (unchanged, with its results; same rand_arr_args.txt, so the same seeded randArr.h). Differences, all in bench.c (comment at its top; Makefile unchanged):
- The ROI is a new noinline `loop()` that does `memcpy(work, randArr, 1024)` and then `mergeSort(work, temp, 256)`; randArr is never written. CRm sorted randArr in place, so after one warm-up pass its counted pass sorted already-sorted data (1,024 instead of 1,724 compare steps, all going left). Now every pass sorts the same unsorted 256 ints. The copy is inside the ROI because it has to happen before every pass, warm-up passes included; its cost is measured with a control: the same source built with `-DCOPY_ONLY`, where loop() only copies (temporary directory, measured with measure_on_m1.sh, then deleted with its results).
- merge()'s copy-back loop runs `i < num_elements` instead of `i <= num_elements`. The extra iteration copied temp[left-1] to numbers[left-1] in every merge, and for left == 0 wrote randArr[-1] (and read temp[-1]), out of bounds. The Python model shows the same 1,724-outcome compare sequence and a sorted result either way; the copy-back now moves 2,048 elements instead of 2,303.
- main() writes work[] and temp[] (memset) before ROI_BEGIN() (zero-page rule) and reads randArr[2048] and randArr[4095], which maps randArr's pages without loading its first 1 KB, so the ROI takes no page fault but still reads its input cold.
- Unchanged: merge(), m_sort() and mergeSort() otherwise, ASIZE = 256, the data, the build flags (the vectorized copy loops stay, as in CRm).

## Compiled loop
loop() at 0x4016e0 (results/CRm_m1.loop.s): sets up `work` and `randArr`, `mov x2,#0x400`, `bl` to memcpy's PLT stub, then tail-calls `mergeSort.constprop.0` (b 0x401288). mergeSort.constprop.0, m_sort.part.0 and merge (objdump of the same build on the M1, temp folder deleted) are CRm's code on work[]: two recursion levels and the final merge inlined (its tail and 1,024-byte copy-back as memcpy calls), 4 calls of m_sort.part.0, 254 calls of merge, whose compare is still `cmp w5,w7; b.ge` (no csel); the copy-back's scalar loop now ends one element earlier.
In main(), the two memsets (shown as PLT calls) come before `_setjmp`, and the counted `bl loop` right after the two `__ioctl` calls (reset, start) and right before `m1_roi_end`: copy and sort are inside the ROI, the setup is not. The ROI no longer changes its input, so cold and warm sort the same data. It tests what the description says: a recursive merge sort, on random data every pass.

## Counters that matter
- **cond_mispredicts** (0xc5) and **cycles**: the compare `numbers[left] <= numbers[mid]` on random data. Cold, from the scrubbed predictor: 1,289 conditional mispredicts (0.75 per compare step), return and indirect mispredicts 0, so every miss is a conditional branch, and cycles follow them. Warm, the same data again: 414 (0.24 per compare step).
- instructions and branches (identical cold and warm, 41,373 and 8,516) confirm both passes do the same work; so do int_loads (4,938), int_stores (3,211), simd_loads and simd_stores (322 each) and taken_branches (5,017), identical cold and warm. results/CRm_m1.loop.s has only loop() (the memcpy call and the tail call), so these totals cannot be checked against it line by line. The copy-only control gives the copy's share.
- l1d_load_misses only checks memory: 58 cold, almost all in the copy (the control alone: 57), 0 warm. l1d_store_misses: 53 cold for work[], which main() had just written (see below), 0 warm.
- return_mispredicts 0: the recursion is at most ~8 frames deep, far inside the return stack. mem_order_violations 11 cold, 14 warm: too few to matter.

## Expected vs measured
Medians of 5 runs per counter group, CPU 7 at 2.988 GHz, no multiplexing, branch predictor scrubbed before every run. Per iteration = per merge (255 merges, 1,724 compare steps per pass). Original = results/CRm.json (re-measured the same day, also scrubbed; its warm column sorted already-sorted data). Warm = one uncounted pass first, which here sorts the same input as the counted pass.

| Metric | Original CRm cold (warm: sorted input) | Expected | Measured cold | Measured warm | Copy-only control cold / warm |
|---|---|---|---|---|---|
| Merges (compare steps) per ROI | 255 (1,724; warm 1,024) | 255 (1,724) | 255 (1,724) | 255 (1,724) | 0 |
| Instructions / iteration | 168.2 (42,888; warm 35,618) | ~164 (41.5-42 K) | 162.2 (41,373) | 162.2 (41,373) | 174 per ROI |
| Branches / iteration | 34.3 (8,749; warm 7,444) | ~33 (~8.5 K) | 33.4 (8,516) | 33.4 (8,516) | 26 per ROI |
| Mispredicts / iteration | 4.92 (1,254; warm 89) | ~5 (1,250-1,300); warm ~2-3 (500-800) | **5.14 (1,311)** | **1.60 (409)** | 2 / 6 per ROI |
| of which conditional per ROI | 1,270 (warm 110) | nearly all | 1,289 | 414 | not measured |
| Cycles / iteration | 122.0 (31,114; warm 10,262) | ~123 (31-32 K); warm 20-26 K | **124.1 (31,644)** | **67.2 (17,132)** | 442 / 211 per ROI |
| L1D load / store misses per ROI | 6 / 7 (warm 0 / 0) | 8-20 cold, 0 warm (loads) | 58 / 53 | 0 / 0 | 57 / 0 (loads) |
| IPC | 1.38 (warm 3.47) | ~1.35 | 1.31 | 2.41 | 0.39 / 0.82 |

Re-measured 2026-12-08 with 9 counter groups and the scrub (results/COUNTERS.md); previous medians (also scrubbed, same counters): cold 31,768 cycles and 1,271 mispredicts, warm 17,134 and 413. The copy-only control was measured with the previous build and not re-measured.

- Every median is within 3% of the previous measurement except cold mispredicts, +3.1% (1,271 to 1,311): the runs span 1,261-1,340 now and 1,253-1,307 before, and the conditional count from the other counter group is 1,289 against 1,291 before, so this is run-to-run noise. Small counts moved more (L1D writebacks 7 to 4, memory-order violations 10 to 11 cold and 17 to 14 warm).
- Instructions and branches are identical cold and warm, as intended (CRm's differ: 42,888 vs 35,618). They are 1,515 and 233 lower than CRm's: the 255 shorter copy-back loops minus the copy (the control's 174 instructions and 26 branches include the ~40 instructions of ROI code that every build has, so the copy itself is about 135 instructions).
- Cold: 1,311 mispredicts and 31.6 K cycles, close to CRm cold (1,254, 31.1 K): the sort is unchanged, and the scrubbed predictor starts from the same state.
- **The copy costs 442 cycles cold (runs 255-804) and 211 warm, 1.4% and 1.2% of the ROI**, so copy-subtracted the sort itself takes about 31.2 K cycles cold and 16.9 K warm. Its cold cost is the 8 lines of randArr arriving from beyond L1D: the control shows 57 L1D load misses for 33 `ldp q` loads, so each load of a line still in flight counts again (inferred, as COUNTERS.md found for stores). Both the control and the full build also show ~45-53 L1D store misses cold for work[], although main() had just memset it; the cause is not determined (data written just before ROI_BEGIN() misses in cold runs in other directories too; a guess: glibc's memset zeroes with `dc zva` without leaving the lines in L1D). Either way the copy is small and measured.
- **Warm: the M1 predictor memorizes one pass of the 1,724-outcome sequence.** After a single uncounted pass over the same data, mispredicts fall to 409 (383-439; 414 conditional, 0.24 per compare step, below my 500-800 guess) and cycles to 17.1 K. That is what "sort the same data again" does on this predictor, not a different input as in CRm's warm run. From cold to warm, (31,644 - 17,132) / (1,311 - 409) = **16.1 cycles per mispredict** (16.6 with the conditional counts), about CRm's 16.7 fit.
- L1D: 58 cold (all but ~1 from the copy), 0 warm. L1I demand misses 12 cold, 0 warm.

## Verdict
**OK.**

OK criterion (from "Merge sort." and the source, the same as CRm's): (1) a recursive merge sort runs inside the ROI with the compare `numbers[left] <= numbers[mid]` as a real branch (no csel), and instructions and branches fall in the model's range (33-50 K and 7-10 K per ROI); (2) the compare on random data is hard to predict: conditional mispredicts >= 0.4 per compare step from a fresh (scrubbed) predictor; (3) the counted pass sorts the random, unsorted input.
- (1) pass: `cmp w5,w7; b.ge` in merge (objdump); 41,373 instructions and 8,516 branches, cold and warm.
- (2) pass cold: 1,289 conditional mispredicts, 0.75 per compare step. Warm 0.24 per step, lower as expected and explained above: the warm pass repeats the same 1,724-outcome sequence and the predictor memorizes part of it.
- (3) pass, cold and warm: randArr is never written, and instructions and branches are identical cold and warm.

Warm is probably not settled after one pass: CRm's old unscrubbed back-to-back runs of the same data kept falling (1,298, 692, 273, 137, 92 mispredicts), so more warm-up passes would likely lower the warm mispredicts further (inferred; REPEATABILITY.md measures it).

OK (unchanged). CRm_m1 sorts the same 256 random ints on every pass, cold and warm, with CRm's merge sort (compare branch intact, recursion as before), the out-of-bounds copy-back fixed, and the per-pass copy of the input measured by a control (442 cycles cold, 211 warm, about 1.3% of the ROI). Cold: 1,311 mispredicts, all conditional (return and indirect mispredicts 0), 124.1 cycles per merge, as CRm; warm, the predictor has memorized much of the same sequence after one pass (409 mispredicts, 67 cycles per merge), about 16 cycles saved per avoided mispredict.
