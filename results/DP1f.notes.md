## Benchmark
Data parallel loop on floats: arrA[i] = arrA[i]*3.2f + arrB[i] over two 8,192-element float arrays, 2 times, with no dependence between elements ("Simple Data Parallel Loop -- Float Arithmetic").

## Expected (written before measuring)
- Loop iterations per ROI: ITERS x ASIZE = 2 x 8,192 = 16,384 element updates (zero = argc & 10000 = 0 for argc = 1). "Per iteration" below means per source element (one execution of `arrA[i]=arrA[i]*3.2f+arrB[i]`).
- Build: DP1f/Makefile sets OPT=-O2, like DP1d. At -O2 gcc 16 uses the "very cheap" vectorizer cost model, which did not vectorize DP1d because the inner loop starts at the run-time value `zero` (trip count not known to be a multiple of the vector width); the float loop has the same shape, so I expect a scalar loop again. --std=c99 turns off FP contraction, so a separate `fmul` and `fadd` (single precision, `s` registers), no `fmadd`.
- Per iteration, scalar (same shape as DP1d's 9-instruction loop): `lsl`/`add` index, `ldr s` arrA[i], `ldr s` arrB[i], `fmul`, `fadd`, `str s`, `cmp`, `b.le`: about 9 instructions. If gcc did vectorize (4 floats per 128-bit NEON instruction), about 2 instructions and 0.25 branches per element.
- Branches: 1 per iteration (inner back-edge), plus a few per outer pass and call.
- Mispredicts: about 0 per iteration; the inner exit after 8,192 iterations is too long to learn, so about 1 per outer pass, about 2-5 per ROI.
- Cycles: about 1.1-1.5 per iteration. No loop-carried chain (fmul 4 + fadd 3 cycles overlap across elements), so throughput limits: 9 instructions against the ~8-wide front end is about 1.1 cycles; 2 loads + 1 store fit in 3 load / 2 store per cycle; 2 FP ops fit in 4 FP pipes. DP1d measured 1.48 cold and 1.32 warm with the same instruction mix; I expect about the same or slightly better warm, since the float footprint fits the L1D comfortably. About 18-25K cycles per ROI.
- IPC: about 6-8.
- L1D load misses for the whole ROI: the two arrays are 2 x 32 KB = 64 KB = 512 lines of 128 B, half the 128 KB L1D, all uninitialized .bss untouched before ROI_BEGIN(). Cold: about 500-700 (the first pass touches every line once; DP1d saw about 1.2 misses per array line cold), second pass mostly hits. Warm: about 0 (a few at most), since the footprint plus stack/code fits; unlike DP1d there is no capacity edge.
- Limit: issue/front-end throughput of independent element updates, not a latency chain, branches or cache misses. Note: t1 is never initialized in loop() (undefined value), which only affects the returned value, not the work. Page faults on first touch are kernel time and not counted (user-mode counters).

## Changes
none. DP1f built and ran on ARM64 unchanged (build: `cc -O2 -DMAGIC -I../ -fno-ipa-pure-const bench.c --static --std=c99  -lm -o bench`). As in DP1d, the directory's own OPT=-O2 leaves the loop scalar; that was kept, since a scalar loop of independent element updates still tests data parallelism (as instruction-level parallelism across elements), and a NEON loop would also have been acceptable. The M1 version [DP1f_m1](../DP1f_m1/) writes both arrays before the ROI.

## Compiled loop
Inner loop (0x400c24-0x400c44 in the current build), scalar, one float per pass: `lsl` (index x4), `add` (i++), `ldr s31` arrA[i], `ldr s30` arrB[i], `fmul s31,s31,s29` (x3.2f), `fadd`, `str s31` back to arrA[i], `cmp w1,w5` (w5 = 8191), `b.le`: 9 instructions, 1 branch, 2 loads, 1 store per element; no NEON, no `fmadd` (--std=c99 turns contraction off). Each outer pass adds a load of arrA[8191] and an `fadd` into t1 (s0, never initialized, as in the source).
The counted call to `loop` comes right after the two `__ioctl` calls (reset, start) and right before `m1_roi_end`, which stops the counters or, on a warm-up pass, longjmps back to the `_setjmp` (current build, with the m1_roi.h warm-up fix), so it is inside the ROI. It still tests what desc.txt says: independent float multiply-adds over an array.
loop() writes arrA in place, but both arrays are all-zero .bss, so every value stays 0.0 and there are no data-dependent branches: the warm numbers are comparable (only cache and predictor state differ).

## Counters that matter
- **cycles** with **instructions** (cycles per element, IPC) is the main one: the test is how many independent element updates the core overlaps. "The test worked" means cycles per element near the throughput bound (9 instructions / 8-wide = about 1.13) and IPC far above a latency-bound loop: here 1.14 cycles and IPC 7.88 warm, versus about 7 cycles per element for a serial fmul+fadd chain.
- **instructions** per element (9.00) checks what gcc emitted: about 2.25 would mean a NEON 4-floats-per-instruction loop. **simd_loads** 32,770 and **simd_stores** 16,384 match results/DP1f.loop.s exactly (2 `ldr s` per element + 2 outer `ldr s31`; 1 `str s` per element); int_loads 4 and int_stores 3 are the ROI code; taken_branches 16,388 = 2 x 8,191 back-edges + 1 outer + the ROI code's 5, exact.
- **l1d_load_misses**, **l1d_store_misses** and **l1d_writebacks** check that the 64 KB footprint stays in the L1D warm: 66 load misses (runs 33-125), 34 store misses (runs 16-50) and 1 writeback per warm ROI, against 779 / 489 / 165 cold. A footprint of half the L1D should have none; DP1f_m1 found the cause: arrB is never written, so part of it is the kernel's shared zero page, and with both arrays written the warm misses go to 0.
- branches (1 per element) and mispredicts (5 cold, 8 warm per ROI, all conditional) only confirm that loop control is cheap. data_table_walks 18 cold (runs 14-18), 0 warm (first touches).

## Expected vs measured
Medians of 5 runs per counter group, CPU 7 at 2.988 GHz, no multiplexing, branch predictor scrubbed before each run. Per-iteration values are divided by 16,384 element updates (2 passes x 8,192; one source element per loop iteration, scalar). Warm = one uncounted pass of the ROI first.

| Metric | Expected | Measured cold | Measured warm |
|---|---|---|---|
| Loop iterations per ROI | 16,384 | 16,384 | 16,384 |
| Instructions / iteration | ~9 (scalar) | 9.00 (147,517) | 9.00 (147,512) |
| Branches / iteration | ~1 | 1.00 (16,394) | 1.00 (16,394) |
| Mispredicts / iteration | ~0 (2-5 per ROI) | 0.0003 (5; runs 4-12) | 0.0005 (8; runs 8-20) |
| Cycles / iteration | ~1.1-1.5 | 1.34 (21,905; runs 21,367-23,239) | 1.14 (18,730; runs 18,729-19,208) |
| L1D load misses per ROI | ~500-700 cold, ~0 warm | 779 (runs 659-1,225) | 66 (runs 33-125) |
| L1D store misses per ROI | (not estimated) | 489 (runs 315-565) | 34 (runs 16-50) |
| L1D writebacks (64 B halves) per ROI | (not estimated) | 165 | 1 |
| FP loads / FP stores per ROI | 2 / 1 per element | 32,770 / 16,384 | 32,770 / 16,384 |
| IPC | ~6-8 | 6.73 | 7.88 |

Re-measured 2026-12-09 with a priming run, 9 counter groups and the scrub (results/REPEATABILITY.md, results/COUNTERS.md); previous medians: cold 21,047 cycles (runs 20,434-23,150), 595 L1D load misses (runs 381-1,140), 392 store misses, 11 mispredicts; warm 19,075 cycles, 33 L1D load misses (runs 0-81), 16 store misses, 11 mispredicts. Before that (2026-12-08 line; no scrub, before the m1_roi.h warm-up fix): cold 21,801 cycles and 3 mispredicts, 661 L1D load misses; warm 19,536 cycles and 3 mispredicts, 96 L1D load misses.

- Changes beyond tolerance, all within this directory's known spread (results/REPEATABILITY.md lists DP1f among the directories whose run-to-run spread is wider than the tolerance: L1D misses on the zero page): cold cycles +4.1% (runs 21,367-23,239 now, 20,434-23,150 before), cold L1D load misses 595 to 779 (runs 659-1,225 now, 381-1,140 before), cold store misses 392 to 489 (runs 315-565), warm L1D load misses 33 to 66 (runs 33-125 now, 0-81 before). These zero-page misses vary a lot from run to run (DP1f_m1's 15-run probe of this code: 81, range 0-178 with the scrub, 48 without); over three measurements the warm median was 96, 33 and 66, so the changes are noise, not a change in behavior. Within tolerance: warm cycles -1.8%, mispredicts 11 to 5 cold and 11 to 8 warm (all conditional, return mispredicts 0). In the 2026-12-08 measurement, instructions were 13 and branches 2 higher than in the older JSON, which predated the m1_roi.h warm-up fix (81ca23c, m1_roi_end out of line), as in CRd, and the scrub raised the mispredicts from 3 to 11 (every run starts from a fixed untrained state; cold relearns loop()'s branches and the call and counter path).
- Instructions: 16,384 x 9 = 147,456 plus 61 cold / 56 warm for the outer loop, call and counter start/stop. The old notes called the 5-instruction cold/warm difference counter overhead; DP1f_m1, which writes both arrays before the ROI, has no difference, so it is most likely one counted instruction per first-touch page fault, as in DP1d (inferred). Branches: 16,384 back-edges plus 10.
- Cycles: warm 1.14 per element, within 2% of the 9/8 front-end bound. No FP latency shows, so independent elements overlap as intended. DP1f_m1 (no zero-page misses) ran 1.146 in the same re-measurement, so this time the 66 warm misses cost nothing measurable (as with 33 in the previous measurement); in DP1f_m1's earlier probe (81 misses) DP1f was 3.6% slower. Cold is about 3,200 cycles slower than warm.
- L1D cold: 779 load and 489 store misses for 512 array lines (256 written): both counters count each load or store to a line that is missing or still in flight (COUNTERS.md), so lines count more than once.
- Warm-up changed only cache and predictor state: about 710 fewer load misses and about 14% fewer cycles; branches are the same, and mispredicts are small counts either way (5 cold, 8 warm).

## Verdict
**OK WITH NOTES.**

OK criterion (from "Simple Data Parallel Loop -- Float Arithmetic" and the source): (1) loop() inside the ROI does one float multiply and one add per element with no dependence between elements (scalar under the directory's OPT=-O2, or NEON), with FP loads/stores = 2 / 1 per element (simd_loads and simd_stores match results/DP1f.loop.s); (2) independent elements overlap: warm cycles per element <= 1.3 x the front-end bound of 9/8 = 1.125 (<= 1.46), far below the 7-cycle fmul+fadd latency of one element. As for DP1d, I assumed "simple" means the loop's own issue rate should set the speed; the description says nothing about the cache.
- (1) pass, cold and warm: scalar `ldr s`, `ldr s`, `fmul`, `fadd`, `str s` per element; simd_loads 32,770 and simd_stores 16,384 exact.
- (2) pass: 1.14 warm, 1.34 cold.

OK WITH NOTES (same verdict; the old caveat "scalar ILP rather than SIMD" is dropped, since a scalar loop of independent elements is still a data-parallel loop and the -O2 flag is the authors'; the primed re-measurement of 2026-12-09 changes no condition). The scalar loop runs 9 instructions per element at 1.14 cycles warm (IPC 7.88) inside the ROI, close to the front-end bound. Caveat: arrB is never written, so part of it is the kernel's shared zero page, and that leaves 33-125 L1D load misses and 16-50 store misses per warm ROI in this measurement (0-81 and 1-75 in the previous one) that a 64 KB footprint should not have (a cost of 0-3.6% in cycles; none measurable this time). Use [DP1f_m1](../DP1f_m1/) for the same loop L1D-resident.
