## Benchmark
Data parallel loop that calls the C library's sin(): arrA[i] = sin(arrA[i]) over a 1,024-element float array, 4 times, with no dependence between elements ("Simple Data Parallel Loop -- sin() computation").

## Expected (written before measuring)
- Loop iterations per ROI: ITERS x ASIZE = 4 x 1,024 = 4,096 sin() calls (zero = argc & 10000 = 0 for argc = 1). "Per iteration" below means per source element (one `arrA[i]=sin(arrA[i])`, including everything inside sin()).
- Build: DPT/Makefile only includes make.rules, so -O3 with --std=c99 (no FP contraction in loop(); glibc's own sin is precompiled and does use fmadd). A loop with a library call cannot be vectorized, so I expect a scalar loop: `ldr s`, `fcvt d,s`, `bl __sin`, `fcvt s,d`, `str s`, plus index and loop control. I looked at a test build's disassembly (same flags, built and deleted on the M1) before writing this: the inner loop is 9 instructions (lsl, add, ldr, fcvt, bl, fcvt, str, cmp, b.le).
- Input to sin(): arrA is uninitialized .bss, so every element is 0.0, and sin(0.0) = 0.0 is written back, so every call on every pass (and on the warm-up pass) gets exactly 0.0. glibc 2.44's static ARM64 __sin then takes its tiny-argument fast path (|x| < 2^-26 returns x), and since 0.0 < DBL_MIN, also the force-underflow step (`fmul d31,d0,d0`). The ROI therefore measures the function-call overhead plus sin's argument-check prologue, not the polynomial evaluation that a real argument would use. This is the data the benchmark ships with; I do not change it.
- That path in the test build: 22 instructions to the first taken branch (PAC `paciasp`, stack frame, stack-protector canary load through two dependent loads, `mrs fpcr` and a rounding-mode test, the |x| range checks), 2 for the underflow `fmul` and the jump back, 11 for the canary re-check and return (`autiasp`, `ret`): 35 instructions. Per element about 9 + 35 = 44 instructions.
- Branches per element: 2 in loop() (`bl`, `b.le`) + 6 in __sin (`b.ne`, `b.gt`, `b.mi` taken, `b` taken, `b.ne`, `ret`) = about 8, of which 5 are taken (bl, b.mi, b, ret, b.le). (Assuming branches retired counts calls and returns.)
- Mispredicts: every branch inside sin() goes the same way on every call, and the return address stack predicts `ret`, so about 0 per element; about 1 per inner-loop exit (1,024 iterations is too long to learn), so about 4-8 per ROI.
- Cycles: no loop-carried chain through the data (each call's result only goes to memory; the FP adds into t1 happen once per pass), so throughput limits: 44 instructions at ~8-wide is about 5.5 cycles, and 5 taken branches per element, if the front end takes about one taken branch per cycle, is about 5 cycles. Unknowns that may add more: the `mrs fpcr` read, the PAC sign/authenticate pair, and the store and reload of x29/x30 and the canary through the stack on every call. I expect about 6-10 cycles per element, say 8 (about 33K cycles per ROI).
- IPC: about 4-7.
- L1D load misses for the whole ROI: arrA is 4 KB = 32 lines of 128 B (arrB is never touched), plus a few lines for the stack, the canary (__stack_chk_guard) and the globals sin reads. Cold: about 30-60 (arrA's 32 lines on the first pass; the 4 KB stays in L1D for passes 2-4), some possibly hidden by the prefetcher. Warm: about 0.
- Limit: front-end / taken-branch throughput of the call overhead (instructions and taken branches per element), not FP latency, mispredicts or cache misses.

## Changes
none. DPT built and ran on ARM64 unchanged (build: `cc -O3 -DMAGIC -I../ -fno-ipa-pure-const bench.c --static --std=c99  -lm -o bench`). The loop is scalar because it calls sin() (gcc 16 has no vector sin to call at these flags); that is the directory's own result and was left as is.

## Compiled loop
Inner loop (0x400c20-0x400c40): `lsl`, `add`, `ldr s0` arrA[i], `fcvt d0,s0`, `bl __sin`, `fcvt s0,d0`, `str s0` back to arrA[i], `cmp`, `b.le`: 9 instructions, 2 branches per element; the outer pass adds a load of arrA[1023] and one `fadd` into t1 (t1 is uninitialized in the source; harmless). For the input 0.0, static glibc 2.44's ARM64 `__sin` runs 35 instructions and 6 branches (PAC, canary, `mrs fpcr` rounding-mode check, |x| < 2^-26 test, force-underflow `fmul` since 0.0 < DBL_MIN, canary re-check, `ret`); the polynomial and range-reduction code is never reached.
The counted call to `loop` comes right after the two `__ioctl` calls (reset, start) and before the one that stops the counters, so it is inside the ROI; the copy between `_setjmp` and `__libc_longjmp` is the uncounted warm-up path. It tests a data-parallel loop of independent sin() calls, but, because arrA is all zero, only sin's tiny-argument fast path.
loop() writes arrA in place, but sin(0.0) = 0.0, so every pass, cold or warm, sees all zeros: the warm numbers are comparable (only cache and predictor state differ).

## Counters that matter
- **instructions** per element is the main check of what is actually measured: 44.0 = 9 in loop() + 35 in sin's 0.0 fast path. A real sin argument would go on to the polynomial (and, for larger |x|, table and range-reduction) code, several dozen more instructions with FP multiply-add chains (not counted here; I only read part of that code); a value near 44 means "only call overhead was measured".
- **cycles** with instructions (7.05 cycles, IPC 6.2) shows the test worked as a data-parallel loop: independent calls overlap at high IPC, with no FP-latency chain. branches (8.00 per element) confirms the path through sin; mispredicts (5 per ROI) and l1d_load_misses (9 cold, 0 warm) confirm neither matters.
- Not measured yet, by name only: taken branches retired, dispatch/rename stall cycles by cause, and retired loads and stores would show what caps the loop at about 7 cycles per element (above the 5 taken branches and 5.5 cycles of 8-wide issue I expected); L1 dTLB misses (0xc1) are not expected to matter for a 4 KB array.

## Expected vs measured
Medians of 5 runs per counter group, CPU 7 at 2.988 GHz, no multiplexing. Per-iteration values are divided by 4,096 source elements (4 passes x 1,024; one sin() call each, including the instructions inside sin). Warm = one uncounted pass of the ROI first.

| Metric | Expected | Measured cold | Measured warm |
|---|---|---|---|
| Loop iterations per ROI | 4,096 | 4,096 | 4,096 |
| Instructions / iteration | ~44 | 44.02 (180,293) | 44.02 (180,293) |
| Branches / iteration | ~8 | 8.00 (32,778) | 8.00 (32,778) |
| Mispredicts / iteration | ~0 (4-8 per ROI) | 0.001 (5) | 0.001 (5) |
| Cycles / iteration | ~6-10 (say 8) | 7.06 (28,918) | 7.05 (28,869) |
| L1D load misses per ROI | ~30-60 cold, ~0 warm | 9 | 0 |
| IPC | ~4-7 | 6.23 | 6.25 |

- Instructions: 4,096 x 44 = 180,224, plus 69 for the outer loop, the call, loop()'s prologue/epilogue and counter start/stop; identical in every run, cold and warm. Branches: 4,096 x 8 = 32,768 plus 10, so calls and returns are counted as branches.
- Mispredicts: 5 per ROI, about one per inner-loop exit plus one; the first cold run saw 15, falling to 5 as the predictor kept state across runs (see the Notes on partly-cold predictors). Warm: 5 in every run.
- Cycles: 7.05 per element, within the expected range but above the simple bounds (5.5 for 44 instructions at 8-wide, 5 for 5 taken branches). What costs the extra ~1.5-2 cycles (the `mrs fpcr` read, the PAC sign/authenticate pair, the x29/x30 and canary store/reload through the stack, or a taken-branch limit below one per cycle) is not visible in these five counters.
- L1D misses: only 9 cold, fewer than arrA's 32 lines. Likely the kernel's page-fault handling (arrA is first read, mapping the zero page, then written, so the kernel allocates and zeroes a fresh 16 KB page just before the loop uses it) and the prefetcher leave the lines in or near L1D (inferred, not measured). Warm: 0.
- Warm-up removed the 9 misses and about 50 cycles; instructions and branches are identical, as expected for a loop with no data-dependent behavior.

## Verdict
OK WITH NOTES. The loop is inside the ROI and runs as intended (independent sin() calls overlapping at 7.05 cycles and IPC 6.2 per element), but because arrA is all-zero .bss, every call takes glibc's tiny-argument fast path for sin(0.0), so the ROI measures call overhead plus sin's argument checks (44 instructions per element), not the cost of computing a sine.
