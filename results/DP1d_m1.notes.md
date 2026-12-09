## Benchmark
Data parallel loop on doubles, "Simple Data Parallel Loop - Double Arithmetic": arrA[i] = arrA[i]*3.2 + arrB[i] with no dependence between elements; M1 version of DP1d with a 32 KB working set (2 x 2,048 doubles, 16 passes) that is clearly L1D-resident, instead of DP1d's 126.5 KB at the L1D capacity edge.

## Expected (written before measuring)
- Loop iterations per ROI: ITERS x ASIZE = 16 x 2,048 = 32,768 element updates (DP1d: 4 x 8,096 = 32,384). "Per iteration" = one source element (one `arrA[i]=arrA[i]*3.2+arrB[i]`).
- Build: unchanged `OPT=-O2` (gcc's very-cheap vectorizer does not vectorize this loop, whose start is the run-time `zero`) and --std=c99 (no FP contraction), so the same 9-instruction scalar inner loop as DP1d: `lsl`, `add`, `ldr d` x2, `fmul`, `fadd`, `str d`, `cmp`, `b.le`. Per element 9 instructions, 1 branch (taken), 2 FP loads, 1 FP store, 0 integer loads/stores. Per ROI about 9 x 32,768 = 294,912 plus about 5 per outer pass (16 passes) plus about 50 of call and counter code: about 295,050. These expectations are informed by throwaway probe builds of this exact configuration (same source, built and run on the M1 under the lock, deleted; described in Changes): 295,045 instructions, 37,500 cycles warm, warm L1D load misses 0 in 13 of 15 runs.
- Branches: 32,768 back-edges plus about 2 per pass and about 10 of ROI code: about 32,810; taken branches about the same (every back-edge except the 16 exits is taken).
- Mispredicts: about 1 per inner-loop exit (a 2,048-trip loop is too long for the predictor to learn the exit): about 16-20 per ROI warm; cold about 30-70 more (after the scrub the predictor relearns loop()'s branches and the counter path, as in DP1d's cold 53). All conditional; 0 return or indirect mispredicts.
- Cycles: throughput-bound as in DP1d: 9 instructions per element on the 8-wide front end is about 1.13 cycles; 2 loads + 1 store per element fit the 3 load / 2 store per cycle; the fmul (4) + fadd (3) latency overlaps across independent elements. Expect about 1.13-1.2 cycles per element warm (about 37-39K cycles), IPC about 7.5-8; cold about 5-15% more (cold L1I and predictor after the scrub, first-pass misses). DP1d measured 1.33 warm (IPC 6.8); the difference should come from removing the capacity-edge misses.
- L1D load misses per ROI: the arrays are 2 x 16 KB = 256 lines of 128 B, 2 of the 8 ways of every set. Warm: 0 (a stray 8-16 at most; DP1d had 567). Cold: main() writes both arrays (memset) just before the ROI, but the probe saw several hundred cold misses anyway (424-1,066), so expect a few hundred cold (memset may zero lines without keeping them in L1D; inferred). L1D store misses: 0 warm; writebacks about 0 warm (the dirty arrA lines stay in L1D). Data page-table walks: 0 (4 pages).
- FP loads 2 per element (65,536 plus a few), FP stores 1 per element (32,768); integer loads and stores only the ROI code's few. Memory-order violations: 0 (a store to arrA[i] is read again only on the next pass, long after it executed). L1I demand misses: 0 warm, a few cold.
- Limit: front-end/issue throughput of independent element updates; not cache misses, not FP latency, not branches.

## Changes
New directory DP1d_m1, a copy of DP1d (unchanged, with its results). Differences, all in bench.c (comment at its top; Makefile unchanged, `OPT=-O2`):
- `ASIZE` 8096 -> 2048 and `ITERS` 4 -> 16: two 16 KB arrays (32 KB, 2 of the L1D's 8 ways of 16 KB) instead of two 63.25 KB arrays (126.5 KB, at the 128 KB L1D's capacity edge), and 32,768 element updates per ROI instead of 32,384, so the ROI length and per-element numbers stay comparable. DP1d kept about 140 warm L1D load misses per pass because some sets need more than 8 lines once the stack, libc data and the arrays' partial pages are counted (DP1d's notes).
- main() writes both arrays (`memset` to 0, the values DP1d's .bss already held, so the arithmetic is unchanged) before ROI_BEGIN(), and `#include <string.h>`. In DP1d, arrB is never written, so its inner pages are the kernel's shared zero page, and the first-touch page faults landed in the cold ROI. DP1f_m1 showed that a zero-page arrB alone costs dozens of warm misses per ROI.
- How the size was chosen: throwaway probe builds of this loop (same flags, built and run on the M1 under the runner lock with the scrub, deleted afterwards; 15 warm runs each, L1D load misses / store misses per warm ROI, median and range): DP1d as shipped (126.5 KB) 583 (417-758) / 504; the same size with both arrays written 2,189 (5 runs; real arrB pages fill the last ways); 64 KB (`ASIZE` 4096, `ITERS` 8, written) 8 (0-40) / 8; 32 KB (this version) 0 (0-8) / 0, and 0 in all 5 runs with 3 warm-up passes. Only 32 KB is clean in every run; 64 KB, half the L1D, still loses a line now and then (the same as DP1f_m1; why is not determined).
- loop() source, the arithmetic and the build flags are unchanged.

## Compiled loop
loop() (0x400be0, results/DP1d_m1.loop.s) is DP1d's code with the new bounds: inner loop 0x400c08-0x400c28 = `lsl`, `add`, `ldr d30` arrA[i], `ldr d1` arrB[i], `fmul d30,d30,d31` (x3.2), `fadd`, `str d1` arrA[i], `cmp w1,#0x7ff`, `b.le`: 9 instructions, 1 branch, 2 FP loads, 1 FP store per element; scalar, no NEON, no `fmadd`. Each of the 16 outer passes adds a load of arrA[2047], an `fadd` into t1 and the outer `b.ne`.
In main()'s call list the two memsets (the PLT calls) come before `_setjmp`, then `__ioctl`, `__ioctl`, `bl loop`, `m1_roi_end`: the loop is inside the ROI, the setup is not. loop() writes arrA in place, but every value stays 0.0, so warm and cold run the same work. It tests what the description says: independent double multiply-adds over an array, now all in L1D.

## Counters that matter
- **cycles** with **instructions** (cycles per element, IPC) are the main ones: the test is how many independent element updates the core overlaps. It works when cycles per element are near the front-end bound of 9/8 = 1.125: measured 1.144 warm (IPC 7.87), against 1.30 in DP1d.
- **l1d_load_misses**, **l1d_store_misses** and **l1d_writebacks** show the L1D residency directly: 0 / 0 / 0 warm (one run of five had 8 load misses and 4 writebacks), against DP1d's 508 load misses, 381 store misses and 74 writebacks warm. simd_loads (65,553 = 2 `ldr d` per element + the `ldr d31` constant + 16 outer `ldr d29`) and simd_stores (32,768) match results/DP1d_m1.loop.s exactly; int_loads 4 and int_stores 3 are the ROI code.
- branches (1.0 per element), cond_mispredicts (19 warm: the 16 inner exits plus 3), taken_branches (32,772 = 16 x 2,047 back-edges + 15 outer + the ROI code's 5, exact), mem_order_violations (0), data_table_walks (0) and l1i_demand_misses (1 warm) confirm that nothing but the loop body matters.

## Expected vs measured
Medians of 5 runs per counter group (45 runs per JSON), CPU 7 at 2.988 GHz, no multiplexing, branch predictor scrubbed before each run. Per iteration = one source element: 32,768 per ROI here, 32,384 in DP1d (per-ROI counts in brackets). Warm = one uncounted pass of the ROI first. Original = results/DP1d.json and DP1d.warm.json (re-measured the same day with the same counters).

| Metric | Original DP1d cold / warm | Expected | Measured cold | Measured warm |
|---|---|---|---|---|
| Loop iterations per ROI | 32,384 | 32,768 | 32,768 | 32,768 |
| Instructions / iteration | 9.00 (291,543) / 9.00 (291,532) | 9 (~295,050) | 9.004 (295,045) | 9.004 (295,045) |
| Branches / iteration | 1.00 (32,396) | ~1 (~32,810) | 1.0007 (32,792) | 1.0007 (32,792) |
| Mispredicts / iteration | 0.0023 (75) / 0.0002 (7) | 16-20 per ROI warm, +30-70 cold | 0.0026 (85; runs 17-89) | 0.0006 (19, every run) |
| Cycles / iteration | 1.53 (49,423) / 1.30 (41,953) | 1.13-1.2 warm, 5-15% more cold | 1.219 (39,960; runs 38,781-41,312) | **1.144** (37,501) |
| L1D load misses per ROI | 1,728 / 508 | 0 warm, a few hundred cold | 860 (runs 403-1,148) | **0** (one run 8) |
| L1D store misses per ROI | 1,203 / 381 | 0 warm | 217 (runs 214-471) | 0 |
| L1D writebacks (64 B) per ROI | 574 / 74 | ~0 warm | 78 | 0 |
| FP loads / FP stores per ROI | 64,773 / 32,384 | 65,536+ / 32,768 | 65,553 / 32,768 | 65,553 / 32,768 |
| IPC | 5.90 / 6.95 | 7.5-8 | 7.38 | 7.87 |

Re-measured 2026-12-09 with a priming run, 9 counter groups and the scrub (results/REPEATABILITY.md, results/COUNTERS.md); previous medians: cold 999 L1D load misses (runs 434-1,130), 331 store misses (and 40,682 cycles, 84 mispredicts, 87 writebacks; warm 37,496 cycles, 19 mispredicts). Before that (2026-12-08 line, also scrubbed, same counters): cold 40,207 cycles and 39 mispredicts, warm 37,500 and 19.

- Changes beyond tolerance, both cold L1D miss counts, run-to-run spread of the suite-wide cold-only L1D effect (results/REPEATABILITY.md lists DP1d_m1): load misses 999 to 860 (runs 403-1,148 now, 434-1,130 before, 397-1,035 in the measurement before that), store misses 331 to 217 (runs 214-471). Within tolerance: cold cycles -1.8% (runs 38,781-41,312), mispredicts 84 to 85 (runs 17-89: as before, a cold run either misses ~20 or ~85 times, here four of five group-1 runs landed high; which branches is not determined), writebacks 87 to 78. Warm changed by at most 0.02% except the counts that were already 0 or near it.
- Instructions and branches match the compiled loop exactly: 9 x 32,768 = 294,912 plus 133 (5 per outer pass, the call, and the counter code), the same cold and warm; with the memsets no page fault lands in the ROI (DP1d's cold run retires 11 more instructions than warm for its faults, inferred).
- Warm, the loop is L1D-resident: 0 load misses, 0 store misses, 0 writebacks, and it runs at 1.144 cycles per element, 1.7% above the 9/8 front-end bound and 12% faster than DP1d's 1.30. The difference from DP1d is the capacity-edge misses (508 load and 381 store misses per ROI) and what they cost; instructions per element are the same.
- Mispredicts warm: 19 in every run, all conditional: one per inner-loop exit (16) plus 3. Cold 85 (runs 17-89): the scrub leaves loop()'s branches untrained.
- Cold: 1.219 cycles per element, about 2,500 cycles more than warm, with 860 L1D load misses and 217 store misses, although main() wrote both arrays just before the ROI (data written just before ROI_BEGIN() misses in cold runs in other directories too). So the memset did not leave most of the 256 lines in L1D (likely it zeroes whole lines with `dc zva` without keeping them in L1D; inferred, not measured), and the cold ROI's first pass refills them from L2. The prefetcher hides most of that cost.
- Warm-up changes only cache and predictor state: about 860 fewer load misses, 66 fewer mispredicts, 6% fewer cycles; instructions, branches, loads and stores are identical.

## Verdict
**OK.**

OK criterion (from "Simple Data Parallel Loop - Double Arithmetic" and the source, the same as DP1d's): (1) loop() inside the ROI does one double multiply and one add per element with no dependence between elements, with FP loads/stores = 2 / 1 per element (simd_loads and simd_stores match results/DP1d_m1.loop.s); (2) independent elements overlap: warm cycles per element <= 1.3 x the front-end bound of 9/8 = 1.125 (<= 1.46), far below the 7-cycle fmul+fadd latency.
- (1) pass, cold and warm: simd_loads 65,553 and simd_stores 32,768 exact.
- (2) pass: 1.144 warm, 1.219 cold.

OK (unchanged; the primed re-measurement of 2026-12-09 changes no condition). DP1d_m1 runs the same scalar double multiply-add loop as DP1d (9 instructions per element, -O2, no NEON) with a 32 KB working set that is clearly L1D-resident: 0 L1D load misses, store misses and writebacks per warm ROI, and 1.144 cycles per element (IPC 7.87), within 2% of the front-end bound, so it measures throughput-bound overlap of independent element updates and nothing else. DP1d's 126.5 KB sat at the L1D capacity edge (508 load and 381 store misses warm, 1.30 cycles per element).
