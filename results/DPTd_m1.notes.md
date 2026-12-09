## Benchmark
Data parallel loop that calls the C library's sin() on doubles, "Simple Data Parallel Loop -- double sin() computation": arrB[i] = sin(arrA[i]) over a 128-element double array, 16 times, with no dependence between elements; M1 version of DPTd whose input is 128 seeded values uniform in [-pi, pi), so every call computes a real sine instead of taking sin(0.0)'s fast path.

## Expected (written before measuring)
- Loop iterations per ROI: 16 x 128 = 2,048 sin() calls. "Per iteration" = one source element, including everything inside sin().
- Build: unchanged (-O3, --std=c99). loop() as in DPTd (`ldr d0`, `bl __sin`, `str d0`, `add`, `cmp`, `b.le`, 6 instructions), except that the store goes to arrB. sin() is glibc 2.44's static ARM64 `__sin`; not vectorized (a library call; no -ffast-math, so no vector sin).
- glibc's paths, by |x| (range limits checked in the binary's `__sin`, see DPT_m1's notes): |x| < 2^-26 returns x (the only path DPTd ever took); |x| < 0.855469 `do_sin` (Taylor polynomial below 0.126, else table plus polynomial); |x| < 2.426265 `do_cos(pi/2 - |x|)`; |x| < 105414350 `reduce_sincos` then `do_sin`/`do_cos`. For the 128 seeded inputs (computed offline with the same generator, scratch script not committed): 35 calls take `do_sin` (8 of them the Taylor branch), 63 `do_cos`, 30 the range-reduction path (all n = 2, `do_sin` of |x| - pi; 1 Taylor); none tiny, none large.
- Expectations informed by a throwaway probe on the M1 (same loop, same flags, 128 inputs uniform in [-pi, pi] from a slightly different mapping of the same generator; built, run and deleted): 90.8 instructions, 9.96 branches, 6.5 taken branches per element; warm 12.5 cycles per element and 8 mispredicts per ROI; cold 14.5 cycles and 168 mispredicts. Per-path probes (same loop, 2,048 calls, warm): `do_sin` inputs 83 instructions and 12.0 cycles per element, `do_cos` inputs 88 and 11.7, range-reduction inputs 109 and 15.4; the original all-zero input 41 and 7.2 (DPTd measured 41.09 and 7.20).
- So, per element: instructions about 90-92 (6 in loop() + about 85 in sin; the exact mix of the 128 inputs decides); branches about 10, about 6.5 taken; cycles about 12-13 warm, 14-15 cold; IPC about 7.
- Mispredicts: the path of each call depends on its random input, but the same 128 inputs repeat 16 times per ROI, a pattern short enough for the predictor to learn within a few passes: about 150-200 per ROI cold, under about 20 warm (the inner-loop exit is learned too, unlike in DPTd, whose 19 warm mispredicts were mostly exits; here the exit follows a learned 128-call pattern; uncertain). All conditional; return mispredicts about 0.
- L1D load misses: arrA and arrB are 1 KB each (16 lines), plus sin's tables (about 3.5 KB) and constants: about 100 cold (the probe: 104), 0 warm. Store misses 0 warm. Data page-table walks 0.
- Loads: sin's table and constant loads are FP loads; integer loads about 3-5 per call (canary, saved frame). Memory-order violations about 0.
- Limit: throughput of independent sin() calls (about 91 instructions and 6.5 taken branches per element, with short dependent `fmadd` chains inside each call that overlap across calls); cold also the path mispredicts of the first passes.

## Changes
New directory DPTd_m1, a copy of DPTd (unchanged, with its results). Differences, all in bench.c (comment at its top; Makefile unchanged):
- main() fills arrA before ROI_BEGIN() with 128 values uniform in [-pi, pi): `u = (splitmix64() >> 11) * 2^-53`, `arrA[i] = -pi + 2 pi u`, fixed seed (the generator and seed of MM_m1; the first 128 values of DPT_m1's sequence, in double precision). Added `#include <stdint.h>` and a local `PI` constant (--std=c99 hides `M_PI`). DPTd's arrA was all-zero .bss, so every call took sin(0.0)'s 35-instruction fast path.
- loop() stores to `arrB[i]` (declared but unused in DPTd) instead of `arrA[i]`, and t1 adds `arrB[ASIZE-1]`. In place, each of the 16 passes would feed sin its previous output (after one pass |x| <= 1, so nearly every call takes `do_sin`, with shrinking arguments), and the warm-up pass would change the counted pass's input. A throwaway in-place probe confirmed it: 299 mispredicts cold vs 122 warm, and 170,501 vs 168,909 instructions. Out of place, every pass computes sin of the same 128 values. main() also zeroes arrB.
- `ASIZE`, `ITERS` and the build flags are unchanged.
- Throwaway per-path probes behind the expectation (same loop and flags, every input in one glibc path, 2,048 calls, warm, per element): `do_sin` 83.0 instructions and 12.02 cycles, `do_cos` 88.1 and 11.74, range reduction 108.7 and 15.44, all-zero input 41.1 and 7.22 (details in DPT_m1's notes).

## Compiled loop
loop() (0x400ce0, results/DPTd_m1.loop.s): inner loop 0x400d24-0x400d38 = `ldr d0,[x21,x19,lsl #3]` arrA[i], `bl __sin`, `str d0,[x20,x19,lsl #3]` arrB[i], `add`, `cmp w19,#0x7f`, `b.le`: 6 instructions, 2 branches per element in loop(), as in DPTd, with the store now to arrB. Each of the 16 passes adds a load of arrB[127], an `fadd` into t1 and the outer `b.ne`. Scalar, no vector sin.
In main()'s call list `_setjmp`, `__ioctl`, `__ioctl`, `bl loop`, `m1_roi_end`: the loop is inside the ROI; the input fill is before it (inlined; the one PLT call before `_setjmp` is most likely the memset gcc made of the arrB zeroing loop). loop() no longer changes its input, so cold and warm compute the same 2,048 sines. It tests a data-parallel loop of independent double sin() computations on real arguments (85.2 instructions inside sin per call, against 35 for sin(0.0)).

## Counters that matter
- **instructions** per element checks that sin really computes: 91.2 (6 in loop() + 85.2 in sin), against DPTd's 41.1; it matches the path mix of the 128 inputs (35 `do_sin`, 63 `do_cos`, 30 range reduction) weighted by the per-path probes: 91.5.
- **cycles** with instructions: 12.58 cycles per element warm (IPC 7.26), against 11.4 for 91.2 instructions at 8 per cycle: independent calls overlap, and the dependent `fmadd` chains inside each call stay hidden. The per-path probes predict 12.68 for this mix.
- **cond_mispredicts**: the path of each call depends on its random input; branch_mispredicts 167 per ROI cold (runs 162-192; cond_mispredicts 158 in its own group), 10 warm, because the 128-input pattern repeats 16 times per ROI and the predictor learns it within the first passes (it also learns the 128-trip inner-loop exit: DPTd has 19 warm mispredicts, mostly exits). return_mispredicts 0, indirect_mispredicts 0.
- l1d_load_misses (112 cold, 0 warm), l1d_store_misses (3 cold, 0 warm), data_table_walks (0), mem_order_violations (0): memory does not matter warm.
- Exact counts against the disassembly: int_stores 4,103 = 2,048 x 2 (sin's frame and canary) + 4 in loop()'s prologue (3 `stp`, `str x23`) + 3 ROI; simd_stores 2,049 = 2,048 `str d0` + `str d15`. Inside sin, from the totals minus loop() and the ROI (path-dependent): 6.93 integer loads per call (14,200 - 8), 7.91 FP loads per call (18,273 - 2,065 in loop()), 4.55 taken branches per call (13,412 - 5 - 4,095 in loop()): the same mix as DPT_m1 (6.93, 7.86, 4.52). taken_branches 6.55 per element in all.

## Expected vs measured
Medians of 5 runs per counter group (45 runs per JSON), CPU 7 at 2.988 GHz, no multiplexing, branch predictor scrubbed before each run. Per iteration = one source element (one sin() call, including the instructions inside sin), 2,048 per ROI (per-ROI counts in brackets). Warm = one uncounted pass of the ROI first. Original = results/DPTd.json and DPTd.warm.json, re-measured the same way.

| Metric | Original DPTd cold / warm (input 0.0) | Expected | Measured cold | Measured warm |
|---|---|---|---|---|
| Loop iterations per ROI | 2,048 | 2,048 | 2,048 | 2,048 |
| Instructions / iteration | 41.09 (84,157) | ~90-92 | 91.24 (186,866) | 91.24 (186,866) |
| Branches / iteration | 8.01 (16,408) | ~10 | 10.07 (20,632) | 10.07 (20,632) |
| Taken branches / iteration | 5.00 (10,244) | ~6.5 | 6.55 (13,412) | 6.55 (13,412) |
| Mispredicts / iteration | 0.016 (33) / 0.009 (19) | 150-200 cold, under ~20 warm per ROI | 0.082 (167) | 0.0049 (10) |
| Cycles / iteration | 7.32 (14,989) / 7.20 (14,747) | 12-13 warm, 14-15 cold | 14.43 (29,561) | **12.58** (25,757) |
| L1D load misses per ROI | 6 / 0 | ~100 cold, 0 warm | 112 | 0 |
| Integer loads / stores per iteration | 6.00 / 2.00 | 3-5 / ~2 | 6.93 / 2.00 | 6.93 / 2.00 |
| FP loads / stores per iteration | 1.01 / 1.00 | - | 8.92 / 1.00 | 8.92 / 1.00 |
| IPC | 5.61 / 5.71 | ~7 | 6.32 | 7.26 |

Re-measured 2026-12-08 with 9 counter groups and the scrub (results/COUNTERS.md); previous medians (agent-measured, also scrubbed): cold 29,299 cycles, 157 mispredicts; warm 25,713 cycles, 9 mispredicts. Changes are within run-to-run noise (cycles +0.9% cold, +0.2% warm; cold mispredicts +6%, runs 162-192).

- sin now computes: 85.2 instructions per call inside sin, 2.4x the 35 of sin(0.0); instructions and branches are identical cold and warm. Per path (probes): (35 x 83.0 + 63 x 88.1 + 30 x 108.7) / 128 = 91.5 predicted, 91.24 measured.
- Warm: 12.58 cycles per element, 1.7x DPTd's 7.20, at IPC 7.26, within 10% of the 8-wide front end's 11.4 cycles; the mix-weighted per-path probes give 12.68. Only 10 mispredicts per ROI: the predictor has learned the 128-input pattern.
- Cold: 14.43 cycles per element. The extra 3,800 cycles over warm come with 157 extra mispredicts, about 24 cycles each (an upper bound: 112 cold L1D load misses and 6 L1I demand misses are in it too). The integer loads (canary, saved frame, table base addresses) are the main integer-side work besides the range tests.
- Compared with DPT_m1 (float, 1,024 inputs, 4 passes): 0.87 cycles less per element warm (two fewer `fcvt` and one fewer `lsl`, and 10 instead of 89 warm mispredicts, since 128 inputs are learned completely), and far fewer cold mispredicts per call (0.082 vs 0.31), since 16 passes over 128 inputs train the predictor faster than 4 passes over 1,024.

## Verdict
**OK.**
OK criterion (from the description "Simple Data Parallel Loop -- double sin() computation" and the code): (1) loop() inside the ROI calls sin() once per element, 2,048 calls, scalar, each element independent (results/DPTd_m1.loop.s); (2) sin() computes a sine: >= 60 instructions per call inside sin (its polynomial, table and range-reduction paths; glibc's |x| < 2^-26 early return is 35); (3) the independent calls overlap: warm cycles per element <= 1.5 x (instructions per element / 8); (4) the 2 KB of arrays stay in L1D: 0 warm L1D load misses.
- (1) pass: one `bl __sin` per element, 2,048 calls, input unchanged by the loop (store to arrB), cold and warm.
- (2) pass: 85.2 instructions per call inside sin cold and warm (91.24 - 6 in loop()).
- (3) pass: 12.58 warm and 14.43 cold <= 17.11.
- (4) pass: 0 warm (112 cold, mostly sin's tables).

Verdict unchanged. With 128 seeded inputs uniform in [-pi, pi), every sin() call computes a real sine on one of glibc's three main paths (85.2 instructions per call inside sin instead of 35), and cold and warm compute the same values. Independent calls overlap at 12.58 cycles and IPC 7.26 per element warm, matching the per-path costs for this input mix; cold, the data-dependent path branches add 167 mispredicts per ROI (14.43 cycles per element) until the predictor learns the repeating 128-input pattern. Warm has only 10 mispredicts after one pass, so more warm-up passes should change little (inferred).
