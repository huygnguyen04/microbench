## Benchmark
Data parallel loop with float/double conversion: arrA[i] = arrA[i]*3.2 over one 1,024-element float array, 4 times, where 3.2 is a double literal, so each element is widened to double, multiplied in double and narrowed back to float, with no dependence between elements ("Simple Data Parallel Loop -- Float/Double Conversion").

## Expected (written before measuring)
- Loop iterations per ROI: ITERS x ASIZE = 4 x 1,024 = 4,096 element updates (zero = argc & 10000 = 0 for argc = 1). "Per iteration" below means per source element (one execution of `arrA[i]=arrA[i]*3.2`).
- Build: DPcvt/Makefile sets OPT=-O2, like DP1d and DP1f, whose loops of the same shape (inner loop starting at the run-time value `zero`) gcc 16 kept scalar at -O2 ("very cheap" vectorizer cost model). I expect a scalar loop again. C semantics force the multiply to be done in double (float x 3.2f would round differently), and there is no -ffast-math, so I expect `fcvt d,s` (float to double), `fmul d` (x3.2), `fcvt s,d` (double to float) per element; no scvtf/fcvtzs in the loop. arrB is declared but never used.
- Per iteration, scalar (DP1f's 9-instruction loop with fadd and the second load replaced by two conversions): `lsl`/`add` index, `ldr s` arrA[i], `fcvt d,s`, `fmul d`, `fcvt s,d`, `str s`, `cmp`, `b.le`: about 9 instructions, 1 load, 1 store, 3 FP ops. If gcc did vectorize (fcvtl/fmul v.2d/fcvtn on 4 floats), about 2-3 instructions and 0.25 branches per element.
- Branches: 1 per iteration (inner back-edge), plus about 2 per outer pass and call.
- Mispredicts: about 0 per iteration; the inner exit after 1,024 iterations is probably too long to learn, so about 1 per outer pass, about 4-6 per ROI.
- Cycles: about 1.1-1.5 per iteration. Each element has a 10-cycle dependence chain (fcvt ~3 + fmul 4 + fcvt ~3), but elements are independent, so out-of-order execution overlaps them (about 10 elements in flight is enough); throughput limits: 9 instructions against the ~8-wide front end is about 1.1 cycles; 3 FP ops fit in 4 FP pipes (0.75 cycles); 1 load + 1 store fit easily. About 4.5-6K cycles warm. The ROI is short, so fixed costs (call, counter start/stop, cold misses) are a larger share than in DP1d/DP1f; cold maybe 6-9K. The per-pass `t1+=arrA[1023]` loads a value just stored (store forwarding) and adds it into the uninitialized float t1; that serial fadd chain is only 4 long and negligible.
- IPC: about 6-8 warm, lower cold.
- L1D load misses for the whole ROI: arrA is 4 KB = 32 lines of 128 B, uninitialized .bss untouched before ROI_BEGIN(). Cold: about 30-50 (the first pass; DP1d/DP1f saw about 1.2-1.3 misses per array line cold), later passes hit. Warm: about 0 (DP1f still saw ~96 warm with 64 KB, so a few dozen would not surprise me).
- Limit: front-end/issue throughput of independent element updates, not a latency chain, branches or cache misses; the conversions add FP work and latency per element, but both should be hidden by the overlap across elements. The array is all zeros (never initialized), so all values stay 0.0; no denormals or special cases that could slow the FP units. Page faults on first touch are kernel time and not counted (user-mode counters).

## Changes
none. DPcvt built and ran on ARM64 unchanged (build: `cc -O2 -DMAGIC -I../ -fno-ipa-pure-const bench.c --static --std=c99  -lm -o bench`). As in DP1d and DP1f, the directory's own OPT=-O2 leaves the loop scalar; that was kept, since it still converts every element float -> double -> float, and a scalar loop of independent elements still tests data parallelism (as instruction-level parallelism across elements).

## Compiled loop
Inner loop (0x400c04-0x400c24), scalar, one float per pass: `lsl` (index x4), `add` (i++), `ldr s1` arrA[i], `fcvt d1,s1` (float -> double), `fmul d1,d1,d31` (x3.2 in double, constant loaded once into d31), `fcvt s1,d1` (double -> float), `str s1` back to arrA[i], `cmp w1,#1023`, `b.le`: 9 instructions, 1 branch, 1 load, 1 store, 3 FP ops per element; no NEON (no fcvtl/fcvtn). The only conversion instructions in the loop are the two `fcvt`; no scvtf/fcvtzs. Each outer pass adds a load of arrA[1023] and an `fadd` into t1 (s0, never initialized, as in the source). arrB is unused.
The counted call to `loop` comes right after the two `__ioctl` calls (reset, start) and before `m1_roi_end`, which stops the counters, so it is inside the ROI; one extra instruction is also counted there, the `fcvtzs` in main() that converts loop()'s float result to `int t` (checked with `gcc -S` of main() on the M1 for the previous build; this build's count rose by exactly the 13 instructions of the warm-up fix, so it is presumably still inside; the later `scvtf` for `volatile float a = t` is after ROI_END()). `loop` appears once in main's call list: m1_roi.h's ROI_END() longjmps back to ROI_BEGIN(), so the warm-up pass runs the same `bl loop` (this build includes the m1_roi.h warm-up fix; the previous one had a separate warm-up copy between `_setjmp` and `__libc_longjmp`). It still tests what desc.txt says.
loop() writes arrA in place, but arrA is all-zero .bss (never initialized), so every value stays 0.0 (0.0 x 3.2 = 0.0, no denormals or special cases) and there are no data-dependent branches: the warm numbers are comparable (only cache and predictor state differ).

## Counters that matter
- **cycles** with **instructions** (cycles per element, IPC) is the main one: the test is whether the core overlaps independent elements despite the 10-cycle fcvt-fmul-fcvt chain inside each. "The test worked" means cycles per element near the throughput bound (9 instructions / 8-wide = about 1.13) rather than near the chain latency (about 10 cycles): here 1.20 cycles and IPC 7.52 warm, about DP1f's 1.16 for the same 9-instruction shape, so the two conversions cost nothing beyond their issue slots.
- **instructions** per element (9.00) checks that gcc kept both conversions and did not vectorize (about 2-3 would mean NEON fcvtl/fmul/fcvtn). **simd_loads** 4,101 and **simd_stores** 4,096 match results/DPcvt.loop.s exactly (1 `ldr s` per element + the `ldr d31` constant + 4 outer `ldr s30`; 1 `str s` per element); int_loads 4 and int_stores 3 are the ROI code; taken_branches 4,100 = 4 x 1,023 back-edges + 3 outer + the ROI code's 5, exact.
- branches (1 per element), mispredicts (7 per ROI warm, all conditional) and the L1D counters (0 load, 0 store misses warm) only confirm that loop control and the 4 KB array are cheap.
- Still not counted: FP/SIMD uops per pipe and dispatch stall cycles by cause, which would show what caps the loop at about 7.5 IPC. The conversion latency itself is not exposed by this test; it would need a dependent chain of conversions.

## Expected vs measured
Medians of 5 runs per counter group, CPU 7 at 2.988 GHz, no multiplexing, branch predictor scrubbed before each run. Per-iteration values are divided by 4,096 element updates (4 passes x 1,024; one source element per loop iteration, scalar). Warm = one uncounted pass of the ROI first.

| Metric | Expected | Measured cold | Measured warm |
|---|---|---|---|
| Loop iterations per ROI | 4,096 | 4,096 | 4,096 |
| Instructions / iteration | ~9 (scalar) | 9.01 (36,924) | 9.01 (36,924) |
| Branches / iteration | ~1 | 1.00 (4,108) | 1.00 (4,108) |
| Mispredicts / iteration | ~0 (4-6 per ROI) | 0.0061 (25; runs 6-82) | 0.0017 (7) |
| Cycles / iteration | ~1.1-1.5 | 1.32 (5,398; runs 5,061-6,216) | 1.20 (4,908) |
| L1D load misses per ROI | ~30-50 cold, ~0 warm | 187 (runs 97-196) | 0 |
| L1D store misses per ROI | (not estimated) | 154 (runs 114-207) | 0 |
| FP loads / FP stores per ROI | 1 / 1 per element | 4,101 / 4,096 | 4,101 / 4,096 |
| IPC | ~6-8 | 6.84 | 7.52 |

Re-measured 2026-12-09 with a priming run, 9 counter groups and the scrub (results/REPEATABILITY.md, results/COUNTERS.md); previous medians (2026-12-08, unprimed): cold 187 L1D store misses (now 154), 5,346 cycles, 191 L1D load misses, 9 L1D writebacks (now 14); warm 4,900 cycles. Before that (also scrubbed): cold 5,321 cycles, 23 mispredicts, 197 L1D load misses.

- Only the cold L1D store-miss median moved beyond the REPEATABILITY.md tolerance (187 to 154; runs 114-207, so the old value is inside the new range). DPcvt is one of the directories whose cold L1D miss counts on freshly written data vary from run to run (REPEATABILITY.md finding 2); read L1D numbers from the warm runs. Cold cycles +1.0%, warm +0.2%; mispredicts unchanged (25 cold, 7 warm).
- Instructions: 4,096 x 9 = 36,864 plus 60 (6 per outer pass, loop() entry/exit, the call, the `fcvtzs` and counter start/stop); identical cold and warm. Branches: 4,096 back-edges plus 12.
- Mispredicts: warm 7 (runs 6-7), all conditional, about one per inner-loop exit (the 1,024-iteration trip count is not learned) plus 3. The old notes guessed the extra warm ones came from a return mispredicted after the warm-up longjmp; return_mispredicts is 0, so that guess is wrong. Cold 25 (runs 6-82): every cold run starts from the scrub's fixed state and relearns loop()'s branches and the call and counter path.
- Cycles: warm 1.20 per element (runs 4,887-5,004), within 7% of the 9/8 front-end bound; the 10-cycle per-element conversion chain does not show, so independent elements overlap as intended. 3 FP ops per 1.20 cycles is about 2.5 per cycle, under the 4 FP pipes. Cold is 1.32 per element, 490 cycles slower than warm: the extra mispredicts plus the cold instruction cache and L1D.
- L1D cold: 187 load misses and 154 store misses for the 32 lines of arrA, about 5-6 of each per line. The old notes guessed the extra load misses were stack, constant-pool and libc lines; the store-miss count, of the same size as the load misses, points instead to arrA's own lines being counted several times, since both counters count every load or store to a line that is missing or still in flight (COUNTERS.md; inferred). Warm 0 and 0. The cold misses cost little, most likely hidden by the prefetcher and the overlap.
- Warm-up changes only cache and predictor state (187 to 0 load misses, 25 to 7 mispredicts, about 9% fewer cycles); instructions and branches are the same.

## Verdict
**OK.**

OK criterion (from "Float/Double Conversion" in the description and the source): (1) loop() inside the ROI converts every element float -> double -> float (`fcvt d,s`, `fmul d`, `fcvt s,d`) with no dependence between elements, FP loads/stores = 1 / 1 per element (simd_loads and simd_stores match results/DPcvt.loop.s); (2) independent elements overlap: warm cycles per element <= 1.3 x the front-end bound of 9/8 = 1.125 (<= 1.46), far below the ~10-cycle conversion chain of one element. As for DP1d, I assumed "simple data parallel" means the loop's own issue rate should set the speed.
- (1) pass, cold and warm: both `fcvt` and the double `fmul` per element in results/DPcvt.loop.s; simd_loads 4,101 and simd_stores 4,096 exact.
- (2) pass: 1.20 warm, 1.32 cold.

OK (unchanged by the primed re-measurement). The scalar loop (the authors' OPT=-O2, no NEON) converts each float to double and back in 9 instructions per element and runs at 1.20 cycles warm (IPC 7.52) inside the ROI, close to the front-end bound and about the same as DP1f, so the conversions are fully overlapped across independent elements as a data-parallel loop should be; it measures conversion throughput as scalar ILP, not conversion latency or SIMD.
