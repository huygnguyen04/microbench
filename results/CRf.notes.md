## Benchmark
Recursive control flow, Fibonacci: loop() sums fib(0) .. fib(17) with a noinline, doubly recursive `fib(i) = fib(i-1) + fib(i-2)`, so the hardware sees thousands of real calls and returns whose depth rises and falls in the Fibonacci tree pattern.

## Expected (written before measuring)
- Compiled code checked first (`gcc -S` on the M1, gcc 16.2.1 -O3 -fno-ipa-pure-const): as in CRd, gcc's tail-recursion pass turned the second call, `fib(i-2)`, into a loop with an accumulator (`acc += fib(w19-1); w19 -= 2;` until w19 reaches 1, which adds 1, or 0), so only `fib(i-1)` is still a real `bl`. The recursion depth is unchanged (the i-1 chain): at most 17 fib frames, well under the 50-entry return address stack. No csel, nothing vectorized. This pass is target-independent, so the x86 -O3 build has it too.
- Loop iterations per ROI: 18 outer iterations (fib(0) .. fib(17)); per-iteration values below are per fib call. Simulating the compiled control flow in Python: **6,764 calls** of fib (10,926 iterations of fib's internal loop; 4,180 calls end through the w19 == 1 exit, one call has i == 0), maximum depth 17. Return value t = 4,180.
- Instructions: from the assembly, 6 + 6 per internal iteration that calls, + 7 on the w19 == 1 exit or 6 on the w19 == 0 exit; 9 for i == 0; loop() adds 6 per outer iteration. Model: 120,770 per ROI, **~17.9 per call**, plus ~20 for the counter code.
- Branches: cbz, then per internal iteration beq (+ bl and bne if it calls), then ret. Model: 37,983 per ROI, **~5.6 per call** (about 3.2 taken), plus ~5 for the counter code.
- Mispredicts: returns should all predict (depth 17 < 50 RAS entries, and every return inside fib goes to the same address anyway). The data-dependent branches are beq (w19 == 1) and bne (w19 reached 0); their pattern is fully determined by the call tree, but it is long and the ROI is tiny (6.8 K calls), so the predictor is still learning cold. Guess cold 0.03-0.1 per call (200-700 per ROI), warm 0.01-0.05 (70-350), low confidence.
- Cycles: about 6-7 per call steady state, like CRd's 6.7 (same shape: ~3.2 taken branches, stp/ldp save-restore through the stack with a store-forwarded accumulator chain). The ROI is only ~15 us, so cold start matters: instruction-cache and predictor warm-up. Guess cold 50-70 K cycles (7-10 per call), warm 40-50 K (6-7 per call); IPC about 2-2.5 cold, 2.5-3 warm.
- L1D load misses for the whole ROI: about 0-10 cold (17 frames x 32 bytes = 544 bytes of stack, about 5 lines, and every ldp reads a line the matching stp just wrote), 0 warm.
- What limits the speed: call/return and taken-branch throughput with the store-forwarded save/restore chain, plus cold-start (predictor training, I-cache) because the ROI is so short; not data cache misses.
- The ROI does not change its own input (pure recursion), so cold and warm run identical work; warm should lower mispredicts and cycles noticeably, because the cold start is a large share of such a short ROI.

## Changes
none. CRf built and ran on ARM64 unchanged. gcc's conversion of `fib(i-2)` into an accumulator loop was left in place, as in CRd: it keeps the recursion depth (the `fib(i-1)` chain, up to 17 deep) and 6,764 real calls and returns, and the same tree-level pass also runs in the original x86 -O3 build, so undoing it would change the benchmark rather than restore it.

## Compiled loop
loop() is 18 iterations of `mov w0, w1; add w1, w1, 1; bl fib; add w2, w2, w0; cmp w1, 18; b.ne` (results/CRf.loop.s). fib (from `gcc -S` on the M1 with the same flags, and confirmed by the exact instruction count) saves x29/x30 and x19/x20 with two stp, tests i == 0 (cbz), then loops `subs w0, w19, 1; beq; bl fib; add w20, w20, w0; subs w19, w19, 2; bne` and restores with two ldp and `ret`; no csel, nothing vectorized or folded.
In main() (loop() now at 0x400c88, fib at 0x400c20), the counted `bl loop` comes right after the two `__ioctl` calls (reset, start) and right before `m1_roi_end`, which stops the counters or, on a warm-up pass, longjmps back to the `_setjmp`, so it is inside the ROI. It still tests recursive calls and returns in the Fibonacci tree pattern (max depth 17).

## Counters that matter
- **branches (0x8d)** and **instructions** confirm the recursion really runs: 37,989 and 120,799 match the Python model of the compiled code (37,983 and 120,770) to within the 6 branches and 29 instructions of counter code, i.e. exactly 6,764 calls and returns.
- **cycles** show what a call costs: 6.43 cycles per call warm (IPC 2.78), 6.58 cold, close to CRd's 6.72. **branch_mispredicts** at 0.020 per call warm (135 per ROI, ~1.9 K cycles at ~14 each, 4% of the time) and 0.029 cold (194, untrained predictor) show that calls and returns predict well; the depth (17) never exceeds the 50-entry return address stack. "The test worked" here means exact instruction/branch counts and a low mispredict rate.
- l1d_load_misses only checks that memory plays no role (0 cold, runs 0-2; 0 warm).
- Not measured yet, by name only: return (indirect) mispredicts, to separate return misses from the beq/bne direction misses; taken branches; and store-to-load forwarding stalls, to see whether the stp/ldp save-restore chain or taken-branch throughput sets the ~6.1 non-mispredict cycles per call.

## Expected vs measured
Medians of 5 runs per counter group, CPU 7 at 2.988 GHz, no multiplexing. Per-iteration = per fib call (6,764 calls in 18 outer iterations). Warm = one uncounted pass of the ROI first. Cold measured first, warm right after it.

| Metric | Expected | Measured cold | Measured warm |
|---|---|---|---|
| Loop iterations per ROI | 6,764 fib calls (18 outer) | 6,764 | 6,764 |
| Instructions / iteration | ~17.9 (120,770 + ~20) | 17.86 (120,799) | 17.86 (120,799) |
| Branches / iteration | ~5.6 (37,983 + ~5) | 5.62 (37,989) | 5.62 (37,989) |
| Mispredicts / iteration | 0.03-0.1 cold, 0.01-0.05 warm | 0.029 (194; runs 201, 193, 195, 194, 184) | 0.020 (135; runs 132-141) |
| Cycles / iteration | 7-10 cold, 6-7 warm | 6.58 (44,536) | 6.43 (43,479) |
| L1D load misses per ROI | 0-10 cold, 0 warm | 0 (runs 2, 0, 0, 0, 0) | 0 |
| IPC | 2-2.5 cold, 2.5-3 warm | 2.71 | 2.78 |

Re-measured with the branch predictor scrub before every run (bp_scrub/REPORT.md, commit 7a862ae); the previous unscrubbed medians were: cold 43,308 cycles and 125 mispredicts (runs 192, 133, 125, 124, 122), L1D 2; warm 43,225 cycles and 122 mispredicts, L1D 0.

- Instructions and branches are identical cold and warm and match the model of the compiled code exactly (plus counter overhead). They are 13 and 2 higher than in the old JSON, which predates the m1_roi.h warm-up fix (81ca23c, more counter code in the ROI); that is not the scrub.
- Cycles: ~6.1 per call outside mispredicts (warm: 43,479 - 135 x 14 = ~41.6 K) for ~3.2 taken branches and 2 stp + 2 ldp per call, about the same as CRd (6.2), which has the same shape.
- Cold vs warm: with the scrub every cold run starts from the same untrained predictor and a cold L1I, so cold now shows the learning in every run: 194 mispredicts, the same as the old first cold run (192, 44.4 K cycles), where before the scrub the later cold runs had dropped to ~122 because the predictor kept what it learned in the previous process. Warm-up now saves 59 mispredicts and 1,057 cycles (2.4%, ~18 cycles per saved mispredict including the cold instruction fetch). That is still far below the cold-start cost I expected (7-10 cycles per call): the predictor learns most of the tree pattern within the 6,764 calls of one pass.
- Warm 135 is 13 above the old 122; the 5-12 extra mispredicts that warm runs show in almost every directory with the scrub are the likely cause (inferred: the uncounted pass leaves `m1_roi_end` by longjmp, so a return is mispredicted after the scrub reset the return predictor). The remaining ~125 are the steady state: the beq/bne pattern of the Fibonacci tree is deterministic but too long for the predictor to learn completely.

## Verdict
OK WITH NOTES (unchanged by the scrub re-measurement; only the old note that "cold" was predictor-warm from the previous run is gone). CRf runs unchanged with loop() inside the ROI, and the instruction and branch counts match the compiled recursion exactly (6,764 calls, max depth 17), at 6.4-6.6 cycles per call with 0.020 (warm) to 0.029 (cold, scrubbed predictor) mispredicts per call. Note: gcc turns the second recursive call into a loop (also on x86).
