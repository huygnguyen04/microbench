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
- **branches (0x8d)**, **instructions** and **taken_branches (0x90)** confirm the recursion really runs: 37,989 and 120,799 match the Python model of the compiled code (37,983 and 120,770) to within the 6 branches and 29 instructions of counter code, i.e. exactly 6,764 calls and returns. taken_branches 21,894 match the compiled code exactly: 6,764 `bl` (6,746 in fib, 18 in loop) + 6,764 `ret` + 4,180 taken `beq` (the w19 == 1 exits) + 4,163 taken `bne` (6,746 calling iterations minus the 2,583 calls that leave through w19 == 0) + 1 `cbz` (i == 0) + 17 loop back-edges + the ROI code's 5. **int_loads** 13,533 and **int_stores** 13,532 also match exactly: 2 ldp / 2 stp per call (13,528), loop()'s own ldp/stp (results/CRf.loop.s), and the ROI code's 4 loads and 3 stores.
- **return_mispredicts (0xc8)**: **0** cold and warm (indirect_mispredicts 0 too). The depth (17) stays inside the ~44-entry return stack (CRd_m1), so every return predicts; all misses are **cond_mispredicts** (185 cold, 138 warm): the beq/bne pattern of the Fibonacci tree.
- **cycles** show what a call costs: 6.43 cycles per call warm (IPC 2.78), 6.57 cold, close to CRd's 6.71. Mispredicts take ~1.9 K cycles warm at ~14 each (4% of the time).
- l1d_load_misses and l1d_store_misses only check that memory plays no role (1 and 0 cold, 0 warm). l1i_demand_misses: 6 cold, 1 warm, so the cold start of this ~15 us ROI is mostly predictor training, not instruction fetch.

## Expected vs measured
Medians of 5 runs per counter group, CPU 7 at 2.988 GHz, no multiplexing, branch predictor scrubbed before each run. Per-iteration = per fib call (6,764 calls in 18 outer iterations). Warm = one uncounted pass of the ROI first. Cold measured first, warm right after it.

| Metric | Expected | Measured cold | Measured warm |
|---|---|---|---|
| Loop iterations per ROI | 6,764 fib calls (18 outer) | 6,764 | 6,764 |
| Instructions / iteration | ~17.9 (120,770 + ~20) | 17.86 (120,799) | 17.86 (120,799) |
| Branches / iteration | ~5.6 (37,983 + ~5) | 5.62 (37,989) | 5.62 (37,989) |
| Taken branches / iteration | ~3.2 | 3.24 (21,894) | 3.24 (21,894) |
| Mispredicts / iteration | 0.03-0.1 cold, 0.01-0.05 warm | 0.028 (189; runs 184-212) | 0.020 (136; runs 130-139) |
| of which return mispredicts per ROI | 0 | 0 | 0 |
| Cycles / iteration | 7-10 cold, 6-7 warm | 6.57 (44,439) | 6.43 (43,483) |
| L1D load misses per ROI | 0-10 cold, 0 warm | 1 (runs 0-1) | 0 |
| L1I demand misses per ROI | (not estimated) | 6 | 1 |
| IPC | 2-2.5 cold, 2.5-3 warm | 2.72 | 2.78 |

Re-measured 2026-12-08 with 9 counter groups and the scrub (results/COUNTERS.md); previous medians (also scrubbed): cold 44,536 cycles and 194 mispredicts, warm 43,479 and 135. Before the scrub (commit 7a862ae) they were cold 43,308 and 125, warm 43,225 and 122.

- No median moved by more than 3% (cycles -0.2% cold, 0.0% warm; mispredicts -2.6% and +0.7%). Instructions and branches are identical cold and warm and to the previous measurement, and match the model of the compiled code exactly (plus counter overhead).
- Cycles: ~6.1 per call outside mispredicts (warm: 43,483 - 136 x 14 = ~41.6 K) for 3.24 taken branches and 2 stp + 2 ldp per call, about the same as CRd (6.2), which has the same shape.
- Cold vs warm: every cold run starts from the scrub's untrained predictor, so cold shows the learning: 189 mispredicts. Warm-up saves 53 mispredicts and 956 cycles (2.2%), far below the cold-start cost I expected (7-10 cycles per call): the predictor learns most of the tree pattern within the 6,764 calls of one pass.
- The warm runs still miss 136, all conditional. The old notes guessed that some of the warm mispredicts with the scrub came from a return mispredicted after the uncounted pass leaves `m1_roi_end` by longjmp; return_mispredicts is 0 in every warm run, so that guess is wrong. The ~136 are the steady state: the beq/bne pattern of the Fibonacci tree is deterministic but too long for the predictor to learn completely.

## Verdict
**OK.**

OK criterion (from "Recursive control flow - Fibonacci" and the source, fib(0..17), at most 17 frames; the description gives no number, so I assumed the test is call/return handling in a tree-shaped call pattern): (1) the recursion runs inside the ROI exactly as compiled: instructions, branches, taken branches and int loads/stores match the compiled call tree (6,764 calls) to within the counter code; (2) depth 17 stays inside the ~44-entry return stack: return_mispredicts 0; (3) calls and returns set the speed: mispredicts x 14 cycles < 10% of the cycles and L1D load misses < 10 per ROI.
- (1) pass, cold and warm (identical): 120,799 instructions vs 120,770 + counter code, 21,894 taken branches exact, int loads/stores 13,533 / 13,532 exact.
- (2) pass: 0 cold, 0 warm.
- (3) pass: cold 189 x 14 = 2.6 K of 44.4 K cycles (6%), warm 1.9 K of 43.5 K (4%); L1D load misses 1 cold, 0 warm.

OK (was OK WITH NOTES; changed because no caveat is left). CRf runs unchanged with loop() inside the ROI; instructions, branches, taken branches, loads and stores match the compiled recursion exactly (6,764 calls, max depth 17), at 6.4-6.6 cycles per call with 0.020 (warm) to 0.028 (cold, scrubbed predictor) mispredicts per call, all conditional: return_mispredicts is 0, so the depth stays inside the return stack. The old note (gcc turns the second recursive call into a loop) is not a caveat: x86 -O3 does the same, and the counts above are those of the code that runs.
