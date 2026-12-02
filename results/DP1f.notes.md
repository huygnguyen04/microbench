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
none. DP1f built and ran on ARM64 unchanged (build: `cc -O2 -DMAGIC -I../ -fno-ipa-pure-const bench.c --static --std=c99  -lm -o bench`). As in DP1d, the directory's own OPT=-O2 leaves the loop scalar; that was kept, since a scalar loop of independent element updates still tests data parallelism (as instruction-level parallelism across elements), and a NEON loop would also have been acceptable.

## Compiled loop
Inner loop (0x400be4-0x400c04), scalar, one float per pass: `lsl` (index x4), `add` (i++), `ldr s31` arrA[i], `ldr s30` arrB[i], `fmul s31,s31,s29` (x3.2f), `fadd`, `str s31` back to arrA[i], `cmp w1,#8191`, `b.le`: 9 instructions, 1 branch, 2 loads, 1 store per element; no NEON, no `fmadd` (--std=c99 turns contraction off). Each outer pass adds a load of arrA[8191] and an `fadd` into t1 (s0, never initialized, as in the source).
The counted call to `loop` comes right after the two `__ioctl` calls (reset, start) and before the stop `__ioctl`, so it is inside the ROI; the copy between `_setjmp` and `__libc_longjmp` is the uncounted warm-up path. It still tests what desc.txt says: independent float multiply-adds over an array.
loop() writes arrA in place, but both arrays are all-zero .bss, so every value stays 0.0 and there are no data-dependent branches: the warm numbers are comparable (only cache and predictor state differ).

## Counters that matter
- **cycles** with **instructions** (cycles per element, IPC) is the main one: the test is how many independent element updates the core overlaps. "The test worked" means cycles per element near the throughput bound (9 instructions / 8-wide = about 1.13) and IPC far above a latency-bound loop: here 1.19 cycles and IPC 7.55 warm, versus about 7 cycles per element for a serial fmul+fadd chain.
- **instructions** per element (9.00) checks what gcc emitted: about 2.25 would mean a NEON 4-floats-per-instruction loop. **l1d_load_misses** checks that the 64 KB footprint fits the L1D (warm 96 per ROI, against 661 cold).
- branches (1 per element) and mispredicts (3 per ROI) only confirm that loop control is cheap.
- Not measured yet, by name only: retired loads and stores, FP/SIMD uops issued, L1D prefetch fills, and dispatch stall cycles by cause would show which resource caps the loop at about 7.5 IPC; L1 dTLB misses (0xc1) would confirm that the four 16 KB pages of each array add no TLB cost.

## Expected vs measured
Medians of 5 runs per counter group, CPU 7 at 2.988 GHz, no multiplexing. Per-iteration values are divided by 16,384 element updates (2 passes x 8,192; one source element per loop iteration, scalar). Warm = one uncounted pass of the ROI first.

| Metric | Expected | Measured cold | Measured warm |
|---|---|---|---|
| Loop iterations per ROI | 16,384 | 16,384 | 16,384 |
| Instructions / iteration | ~9 (scalar) | 9.00 (147,504) | 9.00 (147,499) |
| Branches / iteration | ~1 | 1.00 (16,392) | 1.00 (16,392) |
| Mispredicts / iteration | ~0 (2-5 per ROI) | 0.0002 (3) | 0.0002 (3) |
| Cycles / iteration | ~1.1-1.5 | 1.33 (21,801) | 1.19 (19,536) |
| L1D load misses per ROI | ~500-700 cold, ~0 warm | 661 | 96 |
| IPC | ~6-8 | 6.77 | 7.55 |

- Instructions: 16,384 x 9 = 147,456 plus 48 for the outer loop, call and counter start/stop; the 5-instruction cold/warm difference is counter-code overhead. Branches: 16,384 back-edges plus 8. Mispredicts: 3 per ROI (two cold runs saw 5), about one per inner-loop exit plus one.
- Cycles: warm 1.19 per element, within 6% of the 9/8 front-end bound and faster than DP1d's 1.32 warm (DP1d's doubles sat at the L1D capacity edge; these floats use half the L1D). No FP latency shows, so independent elements overlap as intended. Cold is about 2,300 cycles slower.
- L1D misses: cold 661 (397-922) for 512 array lines, about 1.3 per line, like DP1d's 1.23. Warm 96 (68-174), not the ~0 I expected: the footprint fits, so these are probably lines evicted between the warm-up pass and the counted pass (for example by the counter-start ioctls in the kernel) or a few conflict misses; this is inferred, not measured. They cost little.
- Warm-up changed only the cache: about 565 fewer misses and about 10% fewer cycles; instructions, branches and mispredicts are the same.

## Verdict
OK WITH NOTES. The scalar loop (the authors' OPT=-O2, no NEON) runs 9 instructions per element at 1.19 cycles warm (IPC 7.55) inside the ROI, close to the front-end bound, so it shows the expected throughput-bound overlap of independent float multiply-adds; notes: it measures data parallelism as scalar ILP rather than SIMD, and about 96 L1D misses per ROI remain warm although the 64 KB footprint fits.
