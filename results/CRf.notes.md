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
In main(), the counted `bl loop` comes right after the two `__ioctl` calls (reset, start) and before the stop `__ioctl`, so it is inside the ROI; a copy also sits between `_setjmp` and `__libc_longjmp` for the warm-up pass. It still tests recursive calls and returns in the Fibonacci tree pattern (max depth 17).

## Counters that matter
- **branches (0x8d)** and **instructions** confirm the recursion really runs: 37,987 and 120,786 match the Python model of the compiled code (37,983 and 120,770) to within the 4 branches and 16 instructions of counter code, i.e. exactly 6,764 calls and returns.
- **cycles** show what a call costs: 6.40 cycles per call (IPC 2.79), close to CRd's 6.72. **branch_mispredicts** at 0.018 per call (~122 per ROI, ~1.7 K cycles at ~14 each, 4% of the time) show that calls and returns predict well; the depth (17) never exceeds the 50-entry return address stack. "The test worked" here means exact instruction/branch counts and a low mispredict rate.
- l1d_load_misses only checks that memory plays no role (2 cold, 0 warm).
- Not measured yet, by name only: return (indirect) mispredicts, to separate return misses from the beq/bne direction misses; taken branches; and store-to-load forwarding stalls, to see whether the stp/ldp save-restore chain or taken-branch throughput sets the ~6.1 non-mispredict cycles per call.

## Expected vs measured
Medians of 5 runs per counter group, CPU 7 at 2.988 GHz, no multiplexing. Per-iteration = per fib call (6,764 calls in 18 outer iterations). Warm = one uncounted pass of the ROI first. Cold measured first, warm right after it.

| Metric | Expected | Measured cold | Measured warm |
|---|---|---|---|
| Loop iterations per ROI | 6,764 fib calls (18 outer) | 6,764 | 6,764 |
| Instructions / iteration | ~17.9 (120,770 + ~20) | 17.86 (120,786) | 17.86 (120,786) |
| Branches / iteration | ~5.6 (37,983 + ~5) | 5.62 (37,987) | 5.62 (37,987) |
| Mispredicts / iteration | 0.03-0.1 cold, 0.01-0.05 warm | 0.018 (125; runs 192, 133, 125, 124, 122) | 0.018 (122) |
| Cycles / iteration | 7-10 cold, 6-7 warm | 6.40 (43,308) | 6.39 (43,225) |
| L1D load misses per ROI | 0-10 cold, 0 warm | 2 | 0 |
| IPC | 2-2.5 cold, 2.5-3 warm | 2.79 | 2.79 |

- Instructions and branches are identical cold and warm and match the model of the compiled code exactly (plus counter overhead).
- Cycles: ~6.1 per call outside mispredicts for ~3.2 taken branches and 2 stp + 2 ldp per call, about the same as CRd (6.2), which has the same shape.
- Warm-up changed almost nothing: cycles -0.2%, mispredicts 125 to 122, L1D misses 2 to 0. I expected a large cold-start cost because the ROI is only ~14.5 us, but "cold" here is not cold for the branch predictor: only the very first cold run (192 mispredicts, 44.4 K cycles) looks untrained; the next runs drop to ~122, the same as warm, because the predictor keeps what it learned from the previous process (see the prompt's Notes). The ~122 mispredicts that remain even warm are the steady state: the beq/bne pattern of the Fibonacci tree is deterministic but too long for the predictor to learn completely.

## Verdict
OK WITH NOTES. CRf runs unchanged with loop() inside the ROI, and the instruction and branch counts match the compiled recursion exactly (6,764 calls, max depth 17), at 6.4 cycles per call with 0.018 mispredicts per call. Notes: gcc turns the second recursive call into a loop (also on x86), and the ROI is so short that the "cold" numbers are really predictor-warm from the previous run (only the first run shows a cold predictor), so cold and warm agree.
