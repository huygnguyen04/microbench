## Benchmark
Data parallel loop on doubles: arrA[i] = arrA[i]*3.2 + arrB[i] over two 8,096-element arrays, 4 times, with no dependence between elements ("Simple Data Parallel Loop - Double Arithmetic").

## Expected (written before measuring)
- Loop iterations per ROI: ITERS x ASIZE = 4 x 8,096 = 32,384 element updates (zero = argc & 10000 = 0 for argc = 1). "Per iteration" below means per source element (one execution of `arrA[i]=arrA[i]*3.2+arrB[i]`).
- Build: DP1d/Makefile sets OPT=-O2 (not -O3). gcc 16 at -O2 does vectorize, but only with the "very cheap" cost model, which refuses loops whose trip count is not known to be a multiple of the vector width; here the inner loop starts at the run-time value `zero`, so I expect a scalar loop. --std=c99 also turns off FP contraction, so I expect a separate `fmul` and `fadd`, not `fmadd`.
- Per iteration, scalar: 2 loads (`ldr d` of arrA[i] and arrB[i]), `fmul`, `fadd`, 1 store (`str d`), plus `add`/`cmp`/`b.ne` loop control: about 8 instructions (7 if gcc uses a down-counter with `subs`). If gcc does vectorize (2 doubles per 128-bit NEON instruction: `ldr q` x2, `fmul v.2d`, `fadd v.2d`, `str q`, loop control), about 4 instructions and 0.5 branches per element.
- Branches: 1 per iteration (inner back-edge), plus about 2 per outer pass.
- Mispredicts: about 0 per iteration; the inner exit after 8,096 iterations is too long to learn, so about 1 per outer pass, about 4-8 per ROI.
- Cycles: about 1-1.5 per iteration. There is no loop-carried chain (the FP latency, 4 for fmul + 3 for fadd, overlaps across elements, since out-of-order execution runs many elements at once), so throughput limits: 8 instructions per element against the ~8-wide front end is about 1 cycle; 2 loads + 1 store per element fit in 3 load / 2 store ports per cycle; 2 FP ops fit in the 4 FP pipes. About 32-50K cycles per ROI, plus cold misses. If vectorized, about 0.5-0.75 cycles per element.
- IPC: about 6-8 scalar.
- L1D load misses for the whole ROI: the two arrays are 2 x 64,768 B = 126.5 KB, just under the 128 KB L1D (1,012 of its 1,024 lines), so in theory everything fits after the first pass, but with the stack, code and other data some conflict misses each pass are likely. Both arrays are uninitialized .bss and never touched before ROI_BEGIN(). arrB is only read, so all its pages probably map the kernel's shared zero page, which would make arrB occupy only one 16 KB page of physical lines (128 lines); arrA is written, so it gets real pages, and the kernel zeroes each one on the write fault, which may leave its lines in cache. Cold: somewhere from about 100 to about 1,000 (the first pass), many possibly hidden by the prefetcher on this sequential stream. Warm: about 0 if the footprint fits (likely, with the zero page), up to a few hundred per pass if it does not.
- Limit: issue/front-end throughput of independent element updates (instructions per cycle), not a latency chain, branches or cache misses (barring the L1D capacity edge above). Page faults on first touch happen in the kernel and are not counted (user-mode counters), though their cache effects are.

## Changes
none. DP1d built and ran on ARM64 unchanged (build: `cc -O2 -DMAGIC -I../ -fno-ipa-pure-const bench.c --static --std=c99 -lm -o bench`). The loop stayed scalar because of the directory's own OPT=-O2; that was left as is, since a scalar loop of independent element updates still tests data parallelism (as instruction-level parallelism across elements), and vectorization would also have been an acceptable outcome for this test.

## Compiled loop
Inner loop (0x400c20-0x400c40), scalar, one element per pass: `lsl` (index x8), `add` (i++), `ldr d30` arrA[i], `ldr d1` arrB[i], `fmul d30,d30,d31` (x3.2), `fadd`, `str d1` back to arrA[i], `cmp`, `b.le`: 9 instructions, 1 branch, 2 loads, 1 store per element; no NEON (so 1 double per FP instruction, not 2), no `fmadd` (--std=c99 turns contraction off). The outer pass adds a load of arrA[8095] and one `fadd` into t1.
The counted call to `loop` comes right after the two `__ioctl` calls (reset, start) and before `m1_roi_end`, which stops the counters, so it is inside the ROI. `loop` appears once in main's call list: m1_roi.h's ROI_END() longjmps back to ROI_BEGIN(), so the warm-up pass runs the same `bl loop` (this build includes the m1_roi.h warm-up fix; the previous one had a separate warm-up copy between `_setjmp` and `__libc_longjmp`). It still tests what desc.txt says: independent double multiply-adds over an array.
loop() writes arrA in place, so in principle the warm pass sees different input; but arrA and arrB are all-zero .bss, so every value stays 0.0, the code has no data-dependent branches, and the warm numbers are comparable (only cache and predictor state differ).

## Counters that matter
- **cycles** with **instructions** (cycles per element, IPC) is the main one: the test is how many independent element updates the core overlaps. "The test worked" means cycles per element near the throughput bound (9 instructions / 8-wide = about 1.1) and IPC far above a latency-bound loop (here 1.33 cycles and IPC 6.8 warm, versus the 7 cycles per element that a serial fmul+fadd chain would take).
- **instructions** per element (9.00) checks what gcc emitted: about 4.5 would mean a NEON 2-doubles-per-instruction loop. **l1d_load_misses** checks the L1D capacity edge: the 126.5 KB footprint sits right at the 128 KB L1D, and the warm 567 misses per ROI show it does not quite fit.
- branches (1 per element) and mispredicts (7 per ROI warm, 53 cold) only confirm that loop control is cheap.
- Not measured yet, by name only: retired loads and stores, FP/SIMD uops issued, L1D prefetch fills, and dispatch stall cycles by cause would show which resource caps the loop at about 6.8 IPC; L1 dTLB misses (0xc1) would confirm that the eight 16 KB pages add no TLB cost.

## Expected vs measured
Medians of 5 runs per counter group, CPU 7 at 2.988 GHz, no multiplexing. Per-iteration values are divided by 32,384 element updates (4 passes x 8,096; one source element per loop iteration, scalar). Warm = one uncounted pass of the ROI first.

| Metric | Expected | Measured cold | Measured warm |
|---|---|---|---|
| Loop iterations per ROI | 32,384 | 32,384 | 32,384 |
| Instructions / iteration | ~8 (scalar) | 9.00 (291,543) | 9.00 (291,532) |
| Branches / iteration | ~1 | 1.00 (32,396) | 1.00 (32,396) |
| Mispredicts / iteration | ~0 (4-8 per ROI) | 0.0016 (53) | 0.0002 (7) |
| Cycles / iteration | ~1-1.5 | 1.54 (49,875) | 1.33 (43,143) |
| L1D load misses per ROI | ~100-1,000 cold, ~0 to a few hundred warm | 1,468 | 567 |
| IPC | ~6-8 | 5.85 | 6.76 |

Re-measured with the branch predictor scrub before every run (bp_scrub/REPORT.md, commit 7a862ae); the previous unscrubbed medians were: cold 47,769 cycles, 5 mispredicts, 1,247 L1D load misses; warm 42,739 cycles, 5 mispredicts, 516 L1D load misses.

- Instructions: exactly 9 per element (32,384 x 9 = 291,456, plus 87 cold / 76 warm for the outer loop, call and counter start/stop), one more than expected because gcc computes the byte offset with a separate `lsl` instead of a scaled-register address. The 13 more than before (and 2 more branches) are the out-of-line `m1_roi_end` of the m1_roi.h warm-up fix, which this build includes; they are not caused by the scrub. Cold retires 11 more instructions than warm in every run, before and after the scrub; most likely one counted instruction per first-touch page fault on the arrays, which the warm-up pass takes uncounted, as STL2b shows exactly (inferred, faults not counted here). Branches: 32,384 back-edges plus 12.
- Mispredicts: warm 7 in every run, one per inner-loop exit plus about 3 (2 more than before the scrub, the small warm-run increase seen in almost every directory). Cold 53 (runs 22, 74, 53, 74, 5) instead of 5: a cold run no longer starts with the predictor trained by the previous run of the same code at the same addresses, but in the scrub's fixed state, so it has to relearn loop()'s branches and the call and counter path (which branches mispredict is not measured). The 46 extra cost about 46 x 14 = 650 cycles.
- Cycles: warm 1.33 per element, close to the 9/8 = 1.125 front-end bound; no FP latency shows, so independent elements overlap as intended. The scrub barely moves warm (+0.9%, 42,985-45,206 against 39,960-44,323 before). Cold is 1.54 per element, about 6,700 cycles slower than warm (5,000 before the scrub): the extra mispredicts plus the cold instruction cache and partly cold L1D that the scrub leaves behind.
- L1D misses: cold 1,468 (1,288-1,794), 221 more than before the scrub, and still more than the 1,012 lines of both arrays, so arrB does not seem to be confined to one shared zero page (my guess was wrong), and some lines miss again on later passes. The extra 221 are most likely stack, constant and libc lines that the previous run of the same static binary used to leave in L1D (same physical pages) and the scrub now evicts (inferred). Warm 567 (455-637), about 142 per pass, close to the 516 (409-541) before (the ranges overlap): the arrays plus stack, code and libc data slightly exceed the L1D, so each sequential pass evicts some lines it needs on the next (inferred, not measured). The misses cost little, most likely because the prefetcher covers this sequential stream.
- Warm-up changes only cache and predictor state: about 900 fewer L1D misses, 46 fewer mispredicts and about 13.5% fewer cycles; branches are the same, instructions differ only by the 11 page-fault instructions.

## Verdict
OK WITH NOTES. The scalar loop (OPT=-O2, no NEON) runs 9 instructions per element at 1.33 cycles warm (IPC 6.8) inside the ROI, so it shows the expected throughput-bound overlap of independent double multiply-adds; note that the 126.5 KB working set sits at the L1D capacity edge, so about 142 L1D misses per pass remain even warm. The scrub re-measurement does not change this verdict: it raises only the cold numbers (mispredicts and cold-cache misses), not the warm loop rate.
