## Benchmark
Recursive control flow ("Recursive Control Flow -- 1000 Deep"): a noinline recursive function `rec(i) = rec(i-1) + rec(i/2)` called from loop() for i = 0, 8, ..., 152, so the hardware sees millions of real calls and returns, nested up to 152 deep (the source caps i at 152, not 1000).

## Expected (written before measuring)
- Compiled code checked first (`gcc -S` on the M1, gcc 16.2.1 -O3 -fno-ipa-pure-const): gcc's tail-recursion pass turned the second call, `rec(i/2)`, into a loop with an accumulator (`acc += rec(i-1); i /= 2;` until i/2 == 1), so only `rec(i-1)` is still a real `bl`. The recursion depth is unchanged (the i-1 chain), max 152. This transformation is target-independent (tree level), so the original x86 -O3 build has it too.
- Loop iterations per ROI: 20 outer iterations (rec(0), rec(8), ..., rec(152)); per-iteration values below are per rec call. Simulating the compiled control flow in Python: **3,069,443 calls** of rec (3,069,423 iterations of rec's internal loop, 1,222,329 calls with i == 1, one with i == 0), maximum call depth 152. Return value t = 3,069,442.
- Instructions: from the assembly, a call with i >= 2 runs 17 + 8k instructions (k = floor(log2 i) internal iterations), i == 1 runs 13, plus 6 per outer iteration: about 71.85 M per ROI, **~23.4 per call**.
- Branches: 5 + 3k for i >= 2 (cbz, beq, bgt, b, then bl/cbnz/beq per iteration, ret), 3 for i == 1: about 22.1 M per ROI, **~7.2 per call**, of which about 4-5 are taken (bl, ret, the prologue `b`, cbnz each iteration, the exit beq).
- Mispredicts: returns should be almost all correct even though the depth (152) is three times the 50-entry return address stack: every return inside rec goes to the same address (after `bl rec`), so even an overwritten (stale) RAS entry predicts it correctly. Only the 20 returns to loop() can miss (about 13, for i >= 56). The data-dependent branches are the entry test i == 1 (true for 40% of calls) and the internal loop exit (i/2 == 1); both are correlated with the preceding callee's branch pattern, so a long-history predictor should get most of them. Guess 0.02-0.15 per call (60 K-450 K per ROI), with low confidence.
- Cycles: about 5-6 per call. Limits: about 4-5 taken branches per call (Firestorm takes about one taken branch per cycle), and the accumulator chain goes through memory each call (the callee saves x19/x20 with stp and restores them with ldp, so every `add w20, w20, w0` waits for a store-to-load forward). Plus mispredicts at ~14 cycles each if the guess above is low. Total about 15-18 M cycles per ROI, IPC about 4-5.
- L1D load misses for the whole ROI: about 0-40 cold (152 frames x 32 bytes = 4.9 KB of stack, about 38 lines, first touch; but every ldp reads a line that was just written by the matching stp, so it should hit), about 0 warm.
- What limits the speed: call/return and taken-branch throughput with the store-forwarded save/restore chain; possibly branch mispredicts on the i == 1 / loop-exit tests; not cache misses.
- The ROI does not change its own input (pure recursion), so cold and warm run identical work. The ROI is long (~5 ms), so warm-up should change cycles and mispredicts only slightly.

## Changes
none. CRd built and ran on ARM64 unchanged. gcc's conversion of `rec(i/2)` into an accumulator loop was left in place: it keeps the recursion depth (the `rec(i-1)` chain, up to 152 calls deep) and 3.07 M real calls and returns, and the same tree-level pass also runs in the original x86 -O3 build, so undoing it (for example with -fno-optimize-sibling-calls) would change the benchmark rather than restore it.

## Compiled loop
loop() is 20 iterations of `mov w0, w1; add w1, w1, 8; bl rec; add w2, w2, w0; cmp w1, 160; b.ne` (results/CRd.loop.s). rec (from `gcc -S` on the M1 with the same flags, and confirmed by the exact instruction count) saves x29/x30 and x19/x20 with two stp, tests i == 0, i == 1 and i > 1023, then loops `sub w0, w19, 1; bl rec; add w20, w20, w0; w19 /= 2; cbnz; cmp w19, 1; beq` and restores with two ldp and `ret`; no csel, nothing vectorized or folded.
In main(), the counted `bl loop` comes right after the two `__ioctl` calls (reset, start) and before the stop `__ioctl`, so it is inside the ROI; a copy also sits between `_setjmp` and `__libc_longjmp` for the warm-up pass. It still tests deep recursive calls and returns (depth 152; desc.txt's "1000 deep" is not what the source does, since i only reaches 152).

## Counters that matter
- **branches (0x8d)** and **instructions** confirm the recursion really runs: 22,110,869 and 71,846,733 match the Python model of the compiled code (22,110,864 and 71,846,712) to within the ~5 branches and ~21 instructions of counter code, i.e. exactly 3,069,443 calls and returns.
- **cycles** show what a call costs: 6.72 cycles per call (IPC 3.48). **branch_mispredicts** at 0.036 per call (about 111 K, ~1.5 M cycles at ~14 each, 7.5% of the time) show the deep returns are not a problem; the depth exceeds the 50-entry return address stack, but every return inside rec goes to the same address, so a stale entry still predicts correctly. "The test worked" here means near-exact instruction/branch counts and a low mispredict rate; a benchmark that wanted to show RAS overflow would need returns to different addresses.
- l1d_load_misses only checks that memory plays no role (15 cold, 0 warm).
- Not measured yet, by name only: return (indirect) mispredicts, to separate RAS misses from the i == 1 / loop-exit direction misses; taken branches; and store-to-load forwarding stalls, to see whether the stp/ldp save-restore chain or taken-branch throughput sets the 6.2 non-mispredict cycles per call.

## Expected vs measured
Medians of 5 runs per counter group, CPU 7 at 2.988 GHz, no multiplexing. Per-iteration = per rec call (3,069,443 calls in 20 outer iterations). Warm = one uncounted pass of the ROI first. Cold measured first, warm right after it.

| Metric | Expected | Measured cold | Measured warm |
|---|---|---|---|
| Loop iterations per ROI | 3,069,443 rec calls (20 outer) | 3,069,443 | 3,069,443 |
| Instructions / iteration | ~23.4 (71.85 M) | 23.41 (71,846,733) | 23.41 (71,846,733) |
| Branches / iteration | ~7.2 (22.11 M) | 7.20 (22,110,869) | 7.20 (22,110,869) |
| Mispredicts / iteration | 0.02-0.15 (60-450 K) | 0.036 (110,730) | 0.036 (111,559) |
| Cycles / iteration | 5-6 (15-18 M) | 6.72 (20,617,814) | 6.72 (20,629,624) |
| L1D load misses per ROI | 0-40 cold, 0 warm | 15 (runs 37, 15, 9, 5, 35) | 0 |
| IPC | 4-5 | 3.48 | 3.48 |

- Instructions and branches are identical cold and warm and match the model of the compiled code exactly (plus counter overhead).
- Cycles are ~15% above the 5-6 estimate. Mispredicts explain ~0.5 cycles per call; the remaining ~6.2 cover about 4.6 taken branches per call (14.1 M per ROI, ~1.35 cycles each) plus the save/restore stores and loads (2 stp + 2 ldp per call), whose forwarded reloads sit on the accumulator chain. The counters we have cannot tell which of the two dominates.
- Warm-up changed nothing measurable: cycles +0.06%, mispredicts +0.7% (111.5 K vs 110.7 K), L1D load misses 15 to 0 (the stack lines touched for the first time). The ROI is ~6.9 ms, so the cold start is a negligible share, and the predictor learns the recursion pattern within the first few of 3 M calls either way.

## Verdict
OK WITH NOTES. CRd runs unchanged with loop() inside the ROI, and the instruction and branch counts match the compiled recursion exactly (3.07 M calls, 152 deep), at 6.7 cycles per call with only 0.036 mispredicts per call. Notes: the source recurses 152 deep, not 1000 as desc.txt says; gcc turns the second recursive call into a loop (also on x86); and because all recursive returns share one return address, the depth beyond the 50-entry return address stack does not show up as mispredicts.
