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
Inner loop (0x400c60-0x400c80 in this build; the same code as the first build at 0x400c20, moved by m1_roi.h's warm-up fix): `lsl`, `add`, `ldr s0` arrA[i], `fcvt d0,s0`, `bl __sin`, `fcvt s0,d0`, `str s0` back to arrA[i], `cmp`, `b.le`: 9 instructions, 2 branches per element; the outer pass adds a load of arrA[1023] and one `fadd` into t1 (t1 is uninitialized in the source; harmless). For the input 0.0, static glibc 2.44's ARM64 `__sin` runs 35 instructions and 6 branches (PAC, canary, `mrs fpcr` rounding-mode check, |x| < 2^-26 test, force-underflow `fmul` since 0.0 < DBL_MIN, canary re-check, `ret`); the polynomial and range-reduction code is never reached.
The counted call to `loop` comes right after the two `__ioctl` calls (reset, start) and right before `m1_roi_end`, which stops the counters, so it is inside the ROI. `loop` appears once in main's call list: ROI_END() longjmps back to ROI_BEGIN() for the warm-up pass (the first build had a separate warm-up copy between `_setjmp` and `__libc_longjmp`). It tests a data-parallel loop of independent sin() calls, but, because arrA is all zero, only sin's tiny-argument fast path.
loop() writes arrA in place, but sin(0.0) = 0.0, so every pass, cold or warm, sees all zeros: the warm numbers are comparable (only cache and predictor state differ).

## Counters that matter
- **instructions** per element is the main check of what is actually measured: 44.0 = 9 in loop() + 35 in sin's 0.0 fast path. A real sin argument goes on to the polynomial, table and range-reduction code: DPT_m1 measures 84.6 instructions per call inside sin for inputs in [-pi, pi). A value near 44 means "only call overhead was measured".
- **cycles** with instructions (7.06 cycles, IPC 6.24 warm) shows the test worked as a data-parallel loop: independent calls overlap at high IPC, with no FP-latency chain. branches (8.00 per element) confirms the path through sin; mispredicts (17 cold, 7 warm per ROI, all conditional: return and indirect mispredicts 0) and l1d_load_misses (9 cold, 0 warm) confirm neither matters.
- **taken_branches** 5.00 per element (20,484) and the memory counts describe what each element costs a simulator: 6.00 integer loads (24,584), 2.00 integer stores (8,199), 1.00 FP load (4,101) and 1.00 FP store (4,097) per element. All match the code exactly: taken = 4,096 x 5 (`bl`, sin's `b.mi`, `b` and `ret`, `b.le`) - 4 pass exits + 3 outer `b.ne` + 5 ROI; integer loads = 4,096 x 6 (sin's GOT address and canary on entry, GOT address, saved canary and canary on exit, `ldp x29,x30`) + 4 in loop()'s epilogue + 4 ROI; integer stores = 4,096 x 2 (sin's `stp x29,x30` and canary) + 4 in loop()'s prologue + 3 ROI; FP loads = 4,096 `ldr s0` + 4 `ldr s31` + 1 `ldr d15`; FP stores = 4,096 `str s0` + 1 `str d15`. (sin's loads and stores were read from `__sin`'s disassembly in a throwaway probe build with the same static glibc; DPT.loop.s has only loop().)
- At 7.06 cycles per element the core retires 0.71 taken branches and 1.4 memory instructions per cycle, below one taken branch per cycle and below the load/store pipes, so neither count alone explains the ~2 cycles above the 5.5-cycle 8-wide bound (inferred); the `mrs fpcr` read, the PAC pair and the canary's dependent loads remain candidates. mem_order_violations is 0 although every call stores and reloads the same stack slots (canary, x29/x30). l1d_store_misses 8 cold, 0 warm; data_table_walks 0.

## Expected vs measured
Medians of 5 runs per counter group (9 groups, 45 runs per JSON), CPU 7 at 2.988 GHz, no multiplexing, branch predictor scrubbed before each run. Per-iteration values are divided by 4,096 source elements (4 passes x 1,024; one sin() call each, including the instructions inside sin). Warm = one uncounted pass of the ROI first.

| Metric | Expected | Measured cold | Measured warm |
|---|---|---|---|
| Loop iterations per ROI | 4,096 | 4,096 | 4,096 |
| Instructions / iteration | ~44 | 44.02 (180,306) | 44.02 (180,306) |
| Branches / iteration | ~8 | 8.00 (32,780) | 8.00 (32,780) |
| Taken branches / iteration | ~5 | 5.00 (20,484) | 5.00 (20,484) |
| Mispredicts / iteration | ~0 (4-8 per ROI) | 0.004 (17) | 0.002 (7) |
| Cycles / iteration | ~6-10 (say 8) | 7.12 (29,153) | 7.06 (28,903) |
| L1D load misses per ROI | ~30-60 cold, ~0 warm | 9 | 0 |
| Integer loads / stores per iteration | - | 6.00 / 2.00 | 6.00 / 2.00 |
| FP loads / stores per iteration | - | 1.00 / 1.00 | 1.00 / 1.00 |
| IPC | ~4-7 | 6.18 | 6.24 |

Re-measured 2026-12-08 with 9 counter groups and the scrub (results/COUNTERS.md); previous medians (first build, no scrub): cold 28,918 cycles, 5 mispredicts; warm 28,869 cycles, 5 mispredicts.

- Instructions: 4,096 x 44 = 180,224, plus 82 for the outer loop, the call, loop()'s prologue/epilogue and counter start/stop; identical in every run, cold and warm. 13 instructions and 2 branches more than the first build: the out-of-line `m1_roi_end` of m1_roi.h's warm-up fix (the same +13 as in DPTd), not the loop. Branches: 4,096 x 8 = 32,768 plus 12, so calls and returns are counted as branches.
- Mispredicts: warm 7 in every run, about one per inner-loop exit plus 3. Cold 17 (runs 12-23) instead of 5: every cold run now starts from the scrub's state and relearns loop()'s and sin's branches; before, only the first cold run of a block did (it saw 15).
- Cycles: 7.06 per element warm (runs 28,901-28,905, +0.1% on before), within the expected range but above the simple bounds (5.5 for 44 instructions at 8-wide, 5 for 5 taken branches); what costs the extra ~1.5 cycles is not visible in these counters. Cold 7.12 (+0.8% on before), 250 cycles slower than warm, about what the 10 extra mispredicts and the cold caches cost (inferred; l1i_demand_misses 2 cold, 0 warm).
- L1D misses: only 9 cold, fewer than arrA's 32 lines. Likely the kernel's page-fault handling (arrA is first read, mapping the zero page, then written, so the kernel allocates and zeroes a fresh 16 KB page just before the loop uses it) and the prefetcher leave the lines in or near L1D (inferred, not measured). Warm: 0. Store misses 8 and writebacks 11 (64-byte halves) cold, 0 warm.
- Warm-up removes the misses, 10 mispredicts and about 250 cycles; instructions, branches and the load/store counts are identical, as expected for a loop with no data-dependent behavior.

## Verdict
**PROBLEM.**
OK criterion (from the description "Simple Data Parallel Loop -- sin() computation" and the code): (1) loop() inside the ROI calls sin() once per element, 4,096 calls, scalar, each element independent (results/DPT.loop.s); (2) sin() computes a sine: >= 60 instructions per call inside sin (its polynomial, table and range-reduction paths; glibc's |x| < 2^-26 early return is 35); (3) the independent calls overlap: warm cycles per element <= 1.5 x (instructions per element / 8), i.e. within 1.5x of 8-wide issue; (4) the 4 KB array stays in L1D: 0 warm L1D load misses.
- (1) pass: one `bl __sin` per element, 4,096 calls (taken_branches and instructions match the code exactly), cold and warm.
- (2) **fail**: 35.0 instructions per call inside sin cold and warm (44.0 per element - 9 in loop()); arrA is all-zero .bss, so every call takes the early return.
- (3) pass: 7.06 warm (7.12 cold) <= 8.25.
- (4) pass: 0 warm (9 cold, first touch).

Changed from OK WITH NOTES because the narrow criterion requires sin() to compute, and condition 2 fails. The data-parallel loop works (independent calls overlap at 7.06 cycles and IPC 6.24 per element warm), but because arrA is all-zero .bss, every call takes glibc's tiny-argument fast path for sin(0.0), so the ROI measures call overhead plus sin's argument checks (44 instructions per element), not the cost of computing a sine. Use [DPT_m1](../DPT_m1/) for sin() on real arguments.
Interpretation check: DPT would pass only if "sin() computation" meant "a call to sin()" whatever the argument. The sin() body is the only thing that distinguishes DPT from its DP* siblings (DP1f, DP1d, DPcvt: the same loop with arithmetic bodies), and all of them leave the arrays uninitialized, which is harmless for arithmetic but turns sin() into a 35-instruction early return; so the zero input is very likely an accident, not the authors' intent, and our reading is the only one under which DPT tests something its siblings do not. Nothing data-dependent needs warming, so more warm-up passes are not expected to change the warm numbers.
