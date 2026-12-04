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
- **cycles** (with instructions) show what the calls cost: 4.8 cycles per inner iteration cold and warm, close to the 4-cycle k dependency chain (add, add, and, add), so a predicted call/return pair per iteration costs about one cycle or less; IPC 4.0. **branch_mispredicts** near 0 (11 per ROI cold, 9 warm, 0.02 per inner iteration) confirms returns are predicted (return-address stack).
- l1d_load_misses only checks that memory plays no role (0).
- Not measured yet, by name only: return mispredicts (or indirect-branch mispredicts), taken branches, and L1I misses / instruction-fetch stalls would show the call/return cost more directly than total cycles.

## Expected vs measured
Medians of 5 runs per counter group, CPU 7 at 2.988 GHz, no multiplexing. Per-iteration values are divided by 512 inner iterations (32 long calls x 16; the 16 short calls are counted in the totals only). Warm = one uncounted pass of the ROI first. Cold measured first, warm right after it.

| Metric | Expected | Measured cold | Measured warm |
|---|---|---|---|
| Loop iterations per ROI | 512 inner (48 calls) | 512 | 512 |
| Instructions / iteration | ~19-20 (9,500-10,500 per ROI) | 19.28 (9,870) | 19.28 (9,870) |
| Branches / iteration | ~3.5 (1,750-1,850) | 3.48 (1,782) | 3.48 (1,782) |
| Mispredicts / iteration | ~0 (5-40 per ROI cold) | 0.021 (11; runs 20, 11, 10, 8, 11) | 0.018 (9; runs 8, 12, 8, 9, 11) |
| Cycles / iteration | 4-5 warm, 6-12 cold | 4.76 (2,435) | 4.80 (2,459) |
| L1D load misses per ROI | 1-5 cold, 0 warm | 0 | 0 |
| IPC | 3-4 warm, 2-3 cold | 4.05 | 4.01 |

Re-measured with the branch predictor scrub before every run (bp_scrub/REPORT.md, commit 7a862ae); the previous unscrubbed medians were: cold 2,701 cycles and 5 mispredicts (runs 25, 7, 5, 3, 3), warm 2,471 cycles and 3 mispredicts; L1D misses 0 both ways, unchanged.

- Instructions: 512 x 17 (inner loop + helper) = 8,704, plus 32 long calls x ~16 (entry checks, setup, frame) = 512, 16 short calls x 9 = 144, 48 outer iterations x 9 = 432, plus ~78 of counter code = 9,870. Branches: 512 x 3 + 48 x 3 + 48 x 2 + 6 = 1,782. Identical cold and warm. The old JSON (9,875 and 1,781) predates the m1_roi.h warm-up fix (81ca23c): with `m1_roi_end` out of line the counter code in the ROI is 5 instructions shorter and 1 branch longer; that is not the scrub.
- Cycles: warm 2,459 = 512 x ~4 (the k chain) + ~410 for the 48 calls and the ROI entry, i.e. calls inside the loop add under a cycle per iteration on top of the dependency chain. Cold (2,435) is the same as warm within the run-to-run noise (2,388-2,871 cold, 2,292-2,797 warm; the whole ROI is under 1 microsecond), although with the scrub every cold run starts with an untrained predictor and a cold L1I. Cold costs much less than expected: the ~10 mispredicts cost ~150 cycles at most, and the hot code is under 1 KB next to loop(), whose start (setjmp, ioctls) already ran (inferred: those fetches and the instruction prefetcher bring it in; not measured). The old 9% cold/warm gap (2,701 vs 2,471) was inside the same noise.
- Mispredicts: cold 11 (runs 8-20) is now the untrained-predictor number in every run, inside the expected 5-40; before the scrub the cold runs fell from 25 to 3 because each run trained the predictor for the next. Warm 9 rather than 3: the warm pass removes only ~2, and most of what remains is likely the 5-12 mispredicts that warm runs show in almost every directory with the scrub (inferred: the uncounted pass leaves `m1_roi_end` by longjmp, so a return is mispredicted after the scrub reset the return predictor).
- L1D: 0 even cold, also after the scrub evicts part of L1D. randArr[0..46] is one 128-byte line; its first touch is a page fault handled in the kernel (not counted), which most likely leaves the line in cache.
- Warm-up now changes nothing measurable (cycles +1%, mispredicts 11 to 9, both within noise).

## Verdict
OK (unchanged by the scrub re-measurement). CF1 builds and runs unchanged; the ROI (inside loop(), between the ioctls and `m1_roi_end`) runs 48 real calls to func_loopy and 528 to loopy_helper, at 3.5 branches and 4.8 cycles per inner iteration with almost no mispredicts (11 per ROI cold from the scrubbed predictor, 9 warm), so the non-inlined calls around and inside the loop are well predicted and cost little beyond the 4-cycle k chain. The ROI is tiny (~2,450 cycles), so cycle counts are noisy, and the ROI rewrites part of randArr, which does not affect the counts.
