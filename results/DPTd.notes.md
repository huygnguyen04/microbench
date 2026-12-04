## Benchmark
Data parallel loop that calls the C library's sin() on doubles: arrA[i] = sin(arrA[i]) over a 128-element double array, 16 times, with no dependence between elements ("Simple Data Parallel Loop -- double sin() computation"); the double-precision sibling of DPT.

## Expected (written before measuring)
- Loop iterations per ROI: ITERS x ASIZE = 16 x 128 = 2,048 sin() calls (zero = argc & 10000 = 0 for argc = 1). "Per iteration" below means per source element (one `arrA[i]=sin(arrA[i])`, including everything inside sin()).
- Build: DPTd/Makefile only includes make.rules, so -O3 with --std=c99, as in DPT. I looked at a test compile of loop() with the same flags on the M1 (`gcc -S` to stdout, nothing left behind) before writing this: the inner loop is 6 instructions (`ldr d0, [x20, x19, lsl 3]`, `bl sin`, `str d0`, `add`, `cmp w19, 127`, `b.le`); unlike DPT there are no `fcvt` conversions, since arrA is already double. Scalar, as any loop with a library call must be.
- Input to sin(): the same situation as DPT. arrA is uninitialized .bss, so every element is 0.0, sin(0.0) = 0.0 is written back, and every call on every pass (and on the warm-up pass) gets exactly 0.0. glibc 2.44's static ARM64 __sin takes its tiny-argument fast path (|x| < 2^-26 returns x, plus the force-underflow `fmul` since 0.0 < DBL_MIN). DPT measured that path as 35 instructions and 6 branches. The ROI therefore measures call overhead plus sin's argument checks, not the polynomial. This is the data the benchmark ships with; I do not change it.
- Instructions per element: 6 + 35 = about 41 (DPT: 44, the difference being DPT's two `fcvt` and its `lsl`/`add` address computation). Plus about 5 per outer pass and some fixed overhead, negligible per element.
- Branches per element: 2 in loop() (`bl`, `b.le`) + 6 in __sin = about 8, of which 5 are taken (bl, b.mi, b, ret, b.le).
- Mispredicts: about 0 per element (every branch in sin goes the same way; the return stack predicts `ret`); about 1 per inner-loop exit, if 128 iterations (about 1,000 branches with sin's) is too long to learn, so about 16 per ROI (0.008 per element), possibly fewer if the predictor learns the 128-trip count.
- Cycles: no loop-carried chain through the data (results go to memory; the `fadd` into t1 happens once per pass), so throughput limits, as in DPT. DPT measured 7.06 cycles for 44 instructions and 5 taken branches; with 3 fewer instructions and the same 5 taken branches and the same sin prologue (`mrs fpcr`, PAC, canary), I expect about 6.5-7 cycles per element (about 14K cycles per ROI), slightly more per element at the start of each of the 16 short passes.
- IPC: about 6.
- L1D load misses for the whole ROI: arrA is 1 KB = 8 lines of 128 B (arrB is never touched), plus a few lines for the stack, the canary and the globals sin reads. Cold: about 5-15 (DPT saw only 9 for a 32-line array). Warm: about 0.
- Limit: front-end / taken-branch throughput of the call overhead (instructions and taken branches per element), not FP latency, mispredicts or cache misses.

## Changes
none. DPTd built and ran on ARM64 unchanged (build: `cc -O3 -DMAGIC -I../ -fno-ipa-pure-const bench.c --static --std=c99  -lm -o bench`). The loop is scalar because it calls sin(); that is the directory's own result and was left as is. arrA stays uninitialized (all 0.0), as shipped.

## Compiled loop
Inner loop (0x400c60-0x400c74): `ldr d0` arrA[i], `bl __sin`, `str d0` back to arrA[i], `add`, `cmp w19,#127`, `b.le`: 6 instructions, 2 branches per element; each of the 16 passes adds a load of arrA[127], one `fadd` into t1 (uninitialized in the source; harmless) and the outer `b.ne`. For the input 0.0, __sin takes the same 35-instruction tiny-argument path as in DPT (41.09 - 6 = 35.09 instructions per call measured); the polynomial is never reached.
The counted call to `loop` comes right after the two `__ioctl` calls (reset, start) and before `m1_roi_end`, which stops the counters, so it is inside the ROI. `loop` appears once in main's call list: m1_roi.h's ROI_END() longjmps back to ROI_BEGIN(), so the warm-up pass runs the same `bl loop` (this build includes the m1_roi.h warm-up fix; the previous one had a separate warm-up copy between `_setjmp` and `__libc_longjmp`). It tests a data-parallel loop of independent double sin() calls, but, because arrA is all zero, only sin's fast path for 0.0.
loop() writes arrA in place, but sin(0.0) = 0.0, so every pass, cold or warm, sees all zeros: the warm numbers are comparable.

## Counters that matter
- **instructions** per element is the main check of what is actually measured: 41.09 = 6 in loop() + 35 in sin's 0.0 fast path. A real argument would add the polynomial (and for larger |x| range reduction) with FP multiply-add chains; a value near 41 means "only call overhead was measured".
- **cycles** with instructions (7.20 cycles, IPC 5.7 warm) shows the data-parallel structure: independent calls overlap at high IPC with no FP-latency chain. branches (8.01 per element) confirms the path through sin; mispredicts (19 per ROI warm, one per inner-loop exit plus 3; 34 cold) and l1d_load_misses (3 cold, 0 warm) confirm neither matters much.
- Not measured yet, by name only: taken branches retired, dispatch/rename stall cycles by cause, and retired loads and stores would show what caps the loop at about 7 cycles per element (above 41/8 = 5.1 cycles of 8-wide issue and the 5 taken branches); L1 dTLB misses (0xc1) are not expected to matter for a 1 KB array.

## Expected vs measured
Medians of 5 runs per counter group, CPU 7 at 2.988 GHz, no multiplexing. Per-iteration values are divided by 2,048 source elements (16 passes x 128; one sin() call each, including the instructions inside sin). Warm = one uncounted pass of the ROI first.

| Metric | Expected | Measured cold | Measured warm |
|---|---|---|---|
| Loop iterations per ROI | 2,048 | 2,048 | 2,048 |
| Instructions / iteration | ~41 | 41.09 (84,157) | 41.09 (84,157) |
| Branches / iteration | ~8 | 8.01 (16,408) | 8.01 (16,408) |
| Mispredicts / iteration | ~0 (about 16 per ROI) | 0.017 (34) | 0.009 (19) |
| Cycles / iteration | ~6.5-7 | 7.31 (14,975) | 7.20 (14,748) |
| L1D load misses per ROI | ~5-15 cold, ~0 warm | 3 | 0 |
| IPC | ~6 | 5.62 | 5.71 |

Re-measured with the branch predictor scrub before every run (bp_scrub/REPORT.md, commit 7a862ae); the previous unscrubbed medians were: cold 14,730 cycles, 17 mispredicts, 5 L1D load misses; warm 14,712 cycles, 17 mispredicts, 0 L1D load misses.

- Instructions: 2,048 x 41 = 83,968, plus 189 for the 16 outer passes (5 each = 80), loop()'s prologue/epilogue and the counter start/stop code; identical in every run, cold and warm. The 13 more than before (and 2 more branches) are the out-of-line `m1_roi_end` of the m1_roi.h warm-up fix, which this build includes, not the scrub. Branches: 2,048 x 8 = 16,384 plus 24 (16 outer `b.ne` and the call/return and counter overhead).
- Mispredicts: warm 19 in every run, one per inner-loop exit (the 128-trip exit is not learned) plus 3 (2 more than before the scrub, the small warm-run increase seen in almost every directory). Cold 34 (runs 30-34) instead of 17: before the scrub only the first cold run of a block started untrained (30) and the later ones inherited the previous run's training (17); now every cold run starts from the scrub's fixed state and relearns the branches in loop() and sin() and the call and counter path.
- Cycles: warm 7.20 per element (runs 14,744-14,752, 0.2% above the 14,712 before the scrub), slightly above the expected 6.5-7 and above DPT's 7.05 (measured before the scrub) despite 3 fewer instructions per element. Likely cause (inferred, not measured): DPTd has 16 short passes instead of DPT's 4 long ones, so 16 inner-loop-exit mispredicts at about 14 cycles each (~220 cycles, ~0.11 per element) plus pass-restart cost; without them the rate is about 7.09, the same as DPT. That the per-element cost barely moved with 3 fewer instructions points to a limit other than instruction count (taken branches or the sin prologue), as in DPT. Cold is 7.31 per element, 227 cycles slower than warm (18 before the scrub), about what the 15 extra mispredicts cost (15 x 14 = 210); the cold instruction cache after the scrub adds little to this small loop (inferred).
- L1D misses: 3 cold (runs 3-6; 5 before the scrub), fewer than arrA's 8 lines, as in DPT (page-fault zeroing and the prefetcher likely leave lines in or near L1D; inferred). Warm: 0 in every run.
- Warm-up removes the L1D misses, 15 mispredicts and about 227 cycles; instructions and branches are identical, as expected for a loop with no data-dependent behavior.

## Verdict
OK WITH NOTES. The loop is inside the ROI and runs as intended (independent double sin() calls overlapping at 7.20 cycles and IPC 5.7 per element warm), but, as in DPT, arrA is all-zero .bss, so every call takes glibc's tiny-argument fast path for sin(0.0) and the ROI measures call overhead plus sin's argument checks (41 instructions per element), not the cost of computing a sine. The scrub re-measurement does not change this verdict: it adds about 15 cold mispredicts (227 cycles) and moves warm by 0.2%.
