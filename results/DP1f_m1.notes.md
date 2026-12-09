## Benchmark
Data parallel loop on floats, "Simple Data Parallel Loop -- Float Arithmetic": arrA[i] = arrA[i]*3.2f + arrB[i] over two 8,192-element float arrays, 2 times, with no dependence between elements; M1 version of DP1f with both arrays written before the ROI, so the 64 KB footprint is L1D-resident warm.

## Expected (written before measuring)
- Loop iterations per ROI: ITERS x ASIZE = 2 x 8,192 = 16,384 element updates, as in DP1f. "Per iteration" = one source element.
- Build: unchanged (`OPT=-O2`, --std=c99), so DP1f's 9-instruction scalar inner loop: `lsl`, `add`, `ldr s` x2, `fmul`, `fadd`, `str s`, `cmp`, `b.le`. Only main() changes (two memsets before ROI_BEGIN()). Per element 9 instructions, 1 branch, 2 FP loads, 1 FP store. Per ROI 147,512 instructions as in DP1f's newer builds (16,384 x 9 + 56), and the same cold and warm (no page faults left in the ROI).
- Why the change (found before writing this, with throwaway probe builds of DP1f's loop on the M1, 15 warm runs per variant, scrub before each run; the variants and their numbers are in Changes): with DP1f as shipped, the warm ROI had a median of 81 L1D load misses (0-178) and 32 L1D store misses (0-81); with both arrays memset before the ROI, 0 load misses (0-32) and 0 store misses. So the expectation below is informed by those probes.
- Branches: 16,384 back-edges plus about 10; mispredicts about 1 per inner-loop exit plus 1-3 (3-5 per ROI warm; cold about 5-50 after the scrub).
- Cycles: throughput-bound: 9 instructions per element on the 8-wide front end, about 1.13 cycles per element. Expect about 1.14-1.16 warm (about 18.7-19K cycles; DP1f measured 1.19 before the scrub and the probe's unchanged DP1f 1.19 with it), IPC about 7.8; cold about 1.2-1.3.
- L1D load misses per ROI: warm 0 (a stray 16-32 in some runs); cold a few hundred (the probe: 344-566; the memset does not seem to leave the lines in L1D). L1D store misses: 0 warm. Writebacks: about 0 warm. Data page-table walks: 0.
- FP loads 2 per element (32,768 plus 2), FP stores 16,384; memory-order violations 0; L1I demand misses 0 warm.
- Limit: front-end/issue throughput of independent element updates.

## Changes
New directory DP1f_m1, a copy of DP1f (unchanged, with its results). Differences, all in bench.c (comment at its top; Makefile unchanged, `OPT=-O2`):
- main() writes arrA and arrB (`memset` to 0, the values DP1f's .bss already held, so the arithmetic is unchanged) before ROI_BEGIN(), and `#include <string.h>`. That is the whole fix.
- How the cause was found: throwaway probe builds of DP1f's loop (same flags, built and run on the M1 under the runner lock, deleted afterwards; arrays at the same addresses as in DP1f: arrB 0x4b1ad0, arrA 0x4b9ad0). L1D load misses / store misses per warm ROI, median (range) of 15 runs with the scrub before each run, then 15 without:

| Variant (warm, 1 warm-up pass) | Load misses, scrub | Store misses, scrub | Load misses, no scrub | Cycles (scrub) |
|---|---|---|---|---|
| DP1f as shipped (arrB on the zero page) | 81 (0-178) | 32 (0-81) | 48 (1-147) | 19,469 |
| same, `ITERS` 8 (4x the passes) | 67 (31-159) | 37 | 17 (0-246) | 74,724 (/4 = 18,681) |
| both arrays written before the ROI (this version) | 0 (0-32) | 0 (0-16) | 16 (0-49) | 18,764 |
| written, `ITERS` 8 | 16 (0-50) | 0 | 16 (0-49) | 74,161 |
| written, both arrays 16 KB-aligned | 30 (0-80) | 16 | 17 (0-65) | 18,836 |
| 32 KB footprint (`ASIZE` 4096, `ITERS` 4), not written / written | 0 (0-16) / 0 (0-16) | 0 / 0 | 0 / 0 | 18,728 / 18,727 |

- So: (1) the misses come with the zero page. arrB is only read, so the 16 KB page wholly inside it (0x4b4000-0x4b8000) is the kernel's shared zero page; writing the arrays removes most of the load misses and all the store misses (the stores go to arrA, so arrA's lines were being evicted too). (2) They occur about once per ROI, not per pass: 4x the passes gives the same count. (3) Page alignment does not help, as expected: the L1D index (bits 7-13) lies inside the 16 KB page, so any 32 KB array covers every set exactly twice wherever it sits; set conflicts and page boundaries are not the cause. (4) Why reading the zero page evicts other lines, and only about once per ROI, is not determined (it is a page shared by every process and the kernel; no counter we have shows coherence or kernel activity). (5) A residue of 0-32 misses (0-2 lines; the counter seems to count every load to a missing 64-byte half, 16 floats or 8 doubles, since counts come in steps of 16 here and 8 in DP1d) remains at 64 KB with real pages and goes away at 32 KB; its cause is not determined either. It costs nothing measurable (18,764 vs 18,727 cycles).
- The misses DP1f's notes reported (96 warm) were measured without the scrub; with it, DP1f as shipped gives 81 (15 runs), so this is the same effect.
- `ASIZE`, `ITERS`, loop() and the build flags are unchanged; the 32 KB variant was not adopted because the 64 KB original size is L1D-resident once the cause is removed, and its residue does not affect the cycles.

## Compiled loop
loop() (0x400be0, results/DP1f_m1.loop.s) is DP1f's code: inner loop 0x400c24-0x400c44 = `lsl`, `add`, `ldr s31` arrA[i], `ldr s30` arrB[i], `fmul s31,s31,s29` (x3.2f), `fadd`, `str s31` arrA[i], `cmp w1,w5`, `b.le`: 9 instructions, 1 branch, 2 FP loads, 1 FP store per element; scalar, no `fmadd`. Each of the 2 passes adds a load of arrA[8191], an `fadd` into t1 and the outer `b.ne`.
In main()'s call list the two memsets come before `_setjmp`, then `__ioctl`, `__ioctl`, `bl loop`, `m1_roi_end`: the loop is inside the ROI, the setup is not. Every value stays 0.0, so warm and cold run the same work. It tests independent float multiply-adds over an array, now L1D-resident.

## Counters that matter
- **cycles** with **instructions**: the test is throughput-bound overlap of independent element updates; it works when cycles per element are near 9/8 = 1.125. Measured 1.146 warm (IPC 7.86).
- **l1d_load_misses**, **l1d_store_misses**, **l1d_writebacks**: L1D residency. Warm 0 (runs 0-64) / 0 (0-64) / 0 (0-3), against DP1f's 66 (33-125) / 34 (16-50) / 1 in the same re-measurement (81 load and 32 store misses in the 15-run probe). simd_loads (32,770) and simd_stores (16,384) match results/DP1f_m1.loop.s exactly (2 `ldr s` per element + 2 outer loads; 1 `str s` per element); int_loads 4 and int_stores 3 are the ROI code.
- branches, cond_mispredicts (10 warm: the 2 exits and the ROI code's branches), taken_branches (16,388 = 2 x 8,191 back-edges + 1 outer + the ROI code's 5, exact), mem_order_violations (0), data_table_walks (0), l1i_demand_misses (0 warm) confirm nothing else matters.

## Expected vs measured
Medians of 5 runs per counter group (45 runs per JSON), CPU 7 at 2.988 GHz, no multiplexing, branch predictor scrubbed before each run. Per iteration = one source element, 16,384 per ROI (per-ROI counts in brackets). Warm = one uncounted pass of the ROI first. Original = results/DP1f.json and DP1f.warm.json (re-measured the same day with the scrub and the same counters).

| Metric | Original DP1f cold / warm | Expected | Measured cold | Measured warm |
|---|---|---|---|---|
| Loop iterations per ROI | 16,384 | 16,384 | 16,384 | 16,384 |
| Instructions / iteration | 9.00 (147,517) / 9.00 (147,512) | 9 (147,512) | 9.003 (147,512) | 9.003 (147,512) |
| Branches / iteration | 1.00 (16,394) | ~1 | 1.0006 (16,394) | 1.0006 (16,394) |
| Mispredicts / iteration | 0.0003 (5) / 0.0005 (8) | 3-5 warm, 5-50 cold | 0.0005 (9; runs 5-12) | 0.0007 (11; runs 6-18) |
| Cycles / iteration | 1.34 (21,905) / 1.14 (18,730) | 1.14-1.16 warm, 1.2-1.3 cold | 1.189 (19,478; runs 19,343-20,911) | **1.146** (18,776) |
| L1D load misses per ROI | 779 / 66 (33-125) | 0 warm (a stray 16-32), a few hundred cold | 539 (runs 362-763) | **0** (runs 0-64) |
| L1D store misses per ROI | 489 / 34 (16-50) | 0 warm | 237 (runs 149-440) | 0 (one run 64) |
| L1D writebacks (64 B) per ROI | 165 / 1 | ~0 warm | 170 | 0 (runs 0-3) |
| FP loads / FP stores per ROI | 32,770 / 16,384 | 32,770 / 16,384 | 32,770 / 16,384 | 32,770 / 16,384 |
| IPC | 6.73 / 7.88 | ~7.8 | 7.57 | 7.86 |

Re-measured 2026-12-09 with a priming run, 9 counter groups and the scrub (results/REPEATABILITY.md, results/COUNTERS.md); previous medians: cold 20,347 cycles (and 8 mispredicts, 511 L1D load misses, 234 store misses, 174 writebacks; warm 19,009 cycles, 5 mispredicts). Before that (2026-12-08 line, also scrubbed, same counters): cold 20,323 cycles and 8 mispredicts, warm 18,789 and 12.

- Only cold cycles moved beyond tolerance: 20,347 to 19,478 (-4.3%; runs 19,343-20,911 now, one run well above the rest), the spread of the cold first pass; over three measurements the cold median was 20,323, 20,347 and 19,478. results/REPEATABILITY.md's run-index test found this directory's cold store misses depended on whether the first run after the build was included, which the priming run now excludes; whether that also explains the cycles is not determined. Within tolerance: warm cycles -1.2%, mispredicts 8 to 9 cold and 5 to 11 warm (runs 6-18), cold load, store misses and writebacks within 6%; warm L1D load misses stay 0 in the median (runs 0-64: one run 64, one 16, the residue described in Changes).
- Instructions: 9 x 16,384 = 147,456 plus 56, the same cold and warm (no page fault left in the ROI; DP1f retires 5 more cold, inferred to be its first-touch faults). Branches 16,384 back-edges plus 10.
- Warm: 1.146 cycles per element, 1.9% above the 9/8 bound, with 0 load misses, 0 store misses and 0 writebacks in the median (the runs show the residue described in Changes). DP1f as shipped ran 1.143 in the same re-measurement, with 66 warm load misses (and 1.164 with 33 in the previous measurement); in the earlier probe (81 misses) it was 3.6% slower. So the zero-page misses cost 0-4% depending on the run (inferred from these measurements).
- Cold: 539 load misses and 237 store misses although main() wrote both arrays just before the ROI, as in DP1d_m1 (data written just before ROI_BEGIN() misses in cold runs in other directories too): the memset does not leave most lines in L1D (inferred). 1.189 cycles per element.
- Mispredicts 9 cold (runs 5-12), 11 warm (runs 6-18), all conditional; too few to matter (at most about 0.02 cycles per element).

## Verdict
**OK.**

OK criterion (from "Simple Data Parallel Loop -- Float Arithmetic" and the source, the same as DP1f's): (1) loop() inside the ROI does one float multiply and one add per element with no dependence between elements, with FP loads/stores = 2 / 1 per element (simd_loads and simd_stores match results/DP1f_m1.loop.s); (2) independent elements overlap: warm cycles per element <= 1.3 x the front-end bound of 9/8 = 1.125 (<= 1.46), far below the 7-cycle fmul+fadd latency.
- (1) pass, cold and warm: simd_loads 32,770 and simd_stores 16,384 exact.
- (2) pass: 1.146 warm, 1.189 cold.

OK (unchanged; the primed re-measurement of 2026-12-09 changes no condition). The cause of DP1f's warm L1D misses was arrB lying partly on the kernel's shared zero page (it is never written); with both arrays written before the ROI, the unchanged 64 KB loop is L1D-resident warm (median 0 load misses, 0 store misses, 0 writebacks; a residue in some runs, up to 64 load or store misses this time, that costs nothing measurable) and runs at 1.146 cycles per element (IPC 7.86), within 2% of the front-end bound. Why the zero page triggers the evictions, and the source of the 0-2 line residue (which a 32 KB footprint removes), are not determined.
