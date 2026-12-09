## Benchmark
Control flow / function calls: a function that contains a loop (`func_loopy`, noinline), called 48 times, which calls another noinline function (`loopy_helper`) from inside its loop ("Inlining Test for functions containing loops"), so the hardware sees real calls and returns around short loops instead of inlined code.

## Expected (written before measuring)
- ROI: only the first loop of loop(): `for(iter=0; iter<48; ++iter) t+=func_loopy(iter,zero);` (zero = argc & 10000 = 0 for argc = 1). Note that ROI_BEGIN()/ROI_END() are inside loop() here, not around the call in main().
- Loop iterations per ROI: 48 calls of func_loopy. For iter 0-15 (`i<16`) it only calls loopy_helper(i+4) and returns. For iter 16-47 (32 calls) its inner loop runs l = i-16 .. i-1, 16 iterations each, so 32 x 16 = **512 inner iterations**, each with one call to loopy_helper. Per-iteration values below are per inner iteration (per ROI / 512).
- Per inner iteration: about 15-18 instructions: in func_loopy ~11 (ldrb randArr[l], add, add, and, add for k, move k (and zero) to argument registers, bl, strb of the result into randArr[l], l++, cmp, loop branch) and in loopy_helper ~5 (6k + k^2: shifted adds, mul/madd, ret). Plus per call of func_loopy ~15-20 (prologue/epilogue saving callee-saved registers, the i<16 test, loop setup) and the outer loop (~4 per iter). Total about 9,500-10,500 per ROI, ~19-20 per inner iteration.
- Branches: 3 per inner iteration (bl, ret, loop back-edge), plus ~4 per func_loopy call (bl, ret, i<16 branch, loop entry/exit) and 1 per outer iteration: about 1,750-1,850 per ROI, ~3.5 per inner iteration.
- Mispredicts: about 0 per iteration. Returns are predicted by the return-address stack; the 16-trip inner loop exit and the i<16 switch are easy patterns. Expect ~5-40 per ROI cold (first encounter of each static branch, partly remembered from the previous run), fewer warm.
- Cycles: about 4-5 per inner iteration warm: the k chain is 3-4 single-cycle ops (k+l, +randArr[l], &0x10101, k+=) per iteration, and each iteration has 3 taken branches (bl, ret, back-edge), about one taken branch per cycle on Firestorm. Plus per-call overhead: ~2,500-3,000 cycles per ROI warm. Cold adds instruction-fetch misses for the code (first execution of func_loopy and loopy_helper) and the first touch of randArr: perhaps 3,000-6,000 cycles cold, i.e. 6-12 per inner iteration.
- IPC: about 3-4 warm, lower cold (2-3).
- L1D load misses for the whole ROI: about 1-5 cold (randArr[0..46] is 47 bytes, one or two 128-byte lines; the stack is already warm), about 0 warm.
- Limit: call/return and taken-branch throughput together with the short k dependency chain; not mispredicts and not memory. Cold, the very short ROI (~3,000 cycles) makes first-touch instruction and data misses a large share.
- The ROI writes randArr[l] (its own input), so the warm pass sees different data; the control flow does not depend on the data, so instructions and branches should not change.
- Risks: gcc removing the calls (noinline should prevent inlining, but IPA cloning or turning the call into something else could), or unrolling/vectorizing the inner loop (unlikely with a call inside).

## Changes
none. CF1 built and ran on ARM64 unchanged, and gcc 16.2 -O3 kept both calls (no inlining, cloning or vectorization), so bench.c and the Makefile are unchanged.

## Compiled loop
func_loopy's inner loop (from `gcc -S` on the M1 with the same flags; results/CF1.loop.s holds only loop()): `ldrb` randArr[l], `add` k+l, `add` +randArr[l], `and` 0x10101, `add` k, two argument `mov`s, `bl loopy_helper`, `strb` the result, l++, `cmp`, `bgt`: 12 instructions; loopy_helper is `add; add ..lsl #1; add ..lsl #1; madd; ret` (5). So 17 instructions and 3 branches (bl, ret, back-edge) per inner iteration; func_loopy for i<16 is a tail call (`b loopy_helper`). gcc keeps k, l and the base in caller-saved registers across the call (it knows loopy_helper clobbers only w0-w2), so no spills in the inner loop; in loop(), zero lives on the stack because of the setjmp (one `ldr` per outer iteration).
ROI_BEGIN()/ROI_END() are inside loop() here, so the two `__ioctl` calls (reset 0x2403 at 0x400cc8, start 0x2400 at 0x400cd8) and the `bl m1_roi_end` that stops the counters (0x400d14) are in loop(), not main(); main() has only `bl loop`. The counted `bl func_loopy` loop (0x400cf0-0x400d0c) runs after the reset/start ioctls and before `m1_roi_end`, so it is inside the ROI; on a warm-up pass the `b.lt` at 0x400cac skips the ioctls and `m1_roi_end` longjmps back to the `_setjmp` at 0x400c88. t stays in w9 during the counted loop and is spilled to the stack only around `m1_roi_end`. It still tests what desc.txt says: a non-inlined function with a loop, called from a loop, which itself calls a non-inlined function.
The ROI rewrites randArr[0..46] (its own input), so the warm pass sees different data; no branch depends on that data, so instruction and branch counts are unaffected and warm stays comparable for counts (only the stored values differ).

## Counters that matter
- **branches (0x8d)** is the main one: 1,782 per ROI (3.48 per inner iteration) shows the calls and returns are really executed; if the compiler had inlined func_loopy and loopy_helper it would drop to about 1 per inner iteration (~560 per ROI).
- **return_mispredicts (0xc8)** and **indirect_call_mispredicts (0xca)**: 0 in every run, cold and warm, for 560 returns per ROI (528 from loopy_helper, 32 from func_loopy), so the return-address stack predicts every return even right after the scrub. All 12 mispredicts per ROI are conditional (cond_mispredicts 11 cold and warm, from a different counter group than the total; indirect 0): loop exits and the i<16 switch while they are learned.
- **taken_branches (0x90)** 1,682 matches the code exactly: 48 `bl func_loopy` + 47 outer back-edges + 16 short calls x 3 (`ble`, the tail `b loopy_helper`, its `ret`) + 32 long calls x 48 (16 `bl` + 16 `ret` + 15 back-edges + the final `ret`) = 1,679, + 3 in the ROI code (the usual 5 minus the call of loop() and its return, which are outside this ROI). **int_loads** 596 = 512 `ldrb` + 32 `ldp` (func_loopy's frame) + 49 `ldr` of zero/iter from loop()'s stack + 3; **int_stores** 548 = 512 `strb` + 32 `stp` + 1 spill of t before `m1_roi_end` + 3 (the split of the ROI code's own loads and stores is inferred; the totals match).
- **cycles** (with instructions) show what the calls cost: 4.71-4.87 cycles per inner iteration, close to the 4-cycle k dependency chain (add, add, and, add), so a predicted call/return pair per iteration costs about one cycle or less; IPC 3.96-4.10.
- l1d_load_misses 0 and l1i_demand_misses 2 cold / 1 warm confirm memory and instruction fetch play no role (the hot code is under 1 KB).

## Expected vs measured
Medians of 5 runs per counter group, CPU 7 at 2.988 GHz, no multiplexing, branch predictor scrubbed before every run. Per-iteration values are divided by 512 inner iterations (32 long calls x 16; the 16 short calls are counted in the totals only). Warm = one uncounted pass of the ROI first.

| Metric | Expected | Measured cold | Measured warm |
|---|---|---|---|
| Loop iterations per ROI | 512 inner (48 calls) | 512 | 512 |
| Instructions / iteration | ~19-20 (9,500-10,500 per ROI) | 19.28 (9,870) | 19.28 (9,870) |
| Branches / iteration | ~3.5 (1,750-1,850) | 3.48 (1,782) | 3.48 (1,782) |
| Taken branches per ROI | about 3 per inner iteration | 1,682 | 1,682 |
| Mispredicts / iteration | ~0 (5-40 per ROI cold) | 0.023 (12; runs 9-13) | 0.023 (12; runs 9-14) |
| Return mispredicts per ROI | ~0 | 0 | 0 |
| Cycles / iteration | 4-5 warm, 6-12 cold | 4.87 (2,493) | 4.71 (2,410) |
| L1D load misses per ROI | 1-5 cold, 0 warm | 0 | 0 |
| L1I demand misses per ROI | - | 2 | 1 |
| IPC | 3-4 warm, 2-3 cold | 3.96 | 4.10 |

Re-measured 2026-12-09 with a priming run, 9 counter groups and the scrub (results/REPEATABILITY.md, results/COUNTERS.md); previous medians: cold 2,442 cycles, 10 mispredicts; warm 2,380 cycles, 8 mispredicts (and before that, 2026-12-08: cold 2,435 cycles, 11 mispredicts; warm 2,459 cycles, 9 mispredicts). Cold cycles +2.1% is the run-to-run spread of a sub-microsecond ROI (cold runs 2,396-2,499 now; results/REPEATABILITY.md lists CF1 among the directories whose spread is wider than the 2% tolerance); the mispredict changes are 2-4 per ROI. Instructions, branches and taken branches are identical.

- Instructions: 512 x 17 (inner loop + helper) = 8,704, plus 32 long calls x ~16 (entry checks, setup, frame) = 512, 16 short calls x 9 = 144, 48 outer iterations x 9 = 432, plus ~78 of counter code = 9,870. Branches: 512 x 3 + 48 x 3 + 48 x 2 + 6 = 1,782. Identical cold and warm.
- Cycles: warm 2,410 = 512 x ~4 (the k chain) + ~360 for the 48 calls and the ROI entry, i.e. calls inside the loop add under a cycle per iteration on top of the dependency chain. Cold (2,493) is 83 cycles (3.4%) above warm, about the run-to-run spread (cold runs 2,396-2,499; warm runs 2,329-2,417 plus one outlier at 3,216), although with the scrub every cold run starts with an untrained predictor and a cold L1I: the ~12 mispredicts cost ~150-200 cycles at most, and the hot code needs only 2 L1I demand misses (the instruction prefetcher most likely brings the rest; prefetched lines are not counted).
- Mispredicts: cold 12 (runs 9-13), inside the expected 5-40, all conditional. Warm 12 (runs 9-14): the warm pass does not remove them (the previous measurement had 10 cold, 8 warm). The earlier guess that the warm remainder was a return mispredicted after the uncounted pass leaves `m1_roi_end` by longjmp is ruled out: return_mispredicts is 0 in every run. Which conditional branches they are is not determined.
- L1D: 0 even cold, also after the scrub evicts part of L1D. randArr[0..46] is one 128-byte line; its first touch is a page fault handled in the kernel (not counted), which most likely leaves the line in cache.
- Warm-up changes nothing beyond noise (cycles -3.3%, mispredicts 12 to 12).

## Verdict
**OK.** (unchanged), judged against this criterion.

OK criterion: (1) the functions are called, not inlined: `bl func_loopy` in loop() between the start ioctl and `m1_roi_end` (results/CF1.loop.s), and taken_branches = 1,682, the count with 48 calls of func_loopy and 528 of loopy_helper (1,679) plus the ROI code's 3; (2) func_loopy's loop runs as written, one helper call per iteration, not unrolled or vectorized: 17 instructions per inner iteration, 9,870 per ROI; (3) the calls and returns are predicted, so the call overhead (not mispredicts) is what is measured: return mispredicts <= 1% of the 560 returns, all mispredicts <= 0.05 per inner iteration. Assumption: "Inlining Test" is read as measuring the non-inlined form the source forces with noinline; the description gives no expected speed, so cycles are reported, not judged.
- (1) pass: `bl func_loopy` at 0x400cfc; taken_branches 1,682 cold and warm.
- (2) pass: 9,870 instructions cold and warm (512 x 17 + call and loop overhead).
- (3) pass: return mispredicts 0 cold and warm; all mispredicts 0.023 cold (12), 0.023 warm (12).

Why OK: every condition passes cold and warm, with no change to the source (unchanged by the primed re-measurement). The non-inlined calls around and inside the loop run at 4.7-4.9 cycles per inner iteration, about one cycle over the 4-cycle k chain. The ROI is tiny (~2,400-2,500 cycles), so single runs vary by up to 10% (one warm run of 3,216 cycles, +33%), but the medians of three full measurements stay within 2.4% cold (2,435-2,493) and 3.3% warm (2,380-2,459), and all counts are exact; the ROI rewrites part of randArr, which does not affect the counts.
