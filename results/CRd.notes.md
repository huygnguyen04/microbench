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
none. CRd built and ran on ARM64 unchanged. gcc's conversion of `rec(i/2)` into an accumulator loop was left in place: it keeps the recursion depth (the `rec(i-1)` chain, up to 152 calls deep) and 3.07 M real calls and returns, and the same tree-level pass also runs in the original x86 -O3 build, so undoing it (for example with -fno-optimize-sibling-calls) would change the benchmark rather than restore it. The M1 version [CRd_m1](../CRd_m1/) recurses 1000 deep.

## Compiled loop
loop() is 20 iterations of `mov w0, w1; add w1, w1, 8; bl rec; add w2, w2, w0; cmp w1, 160; b.ne` (results/CRd.loop.s). rec (from `gcc -S` on the M1 with the same flags, and confirmed by the exact instruction count) saves x29/x30 and x19/x20 with two stp, tests i == 0, i == 1 and i > 1023, then loops `sub w0, w19, 1; bl rec; add w20, w20, w0; w19 /= 2; cbnz; cmp w19, 1; beq` and restores with two ldp and `ret`; no csel, nothing vectorized or folded.
In main(), the counted `bl loop` comes right after the two `__ioctl` calls (reset, start) and right before `m1_roi_end`, which stops the counters or, on a warm-up pass, longjmps back to the `_setjmp` (current build, with the m1_roi.h warm-up fix), so it is inside the ROI. It still tests deep recursive calls and returns (depth 152; desc.txt's "1000 deep" is not what the source does, since i only reaches 152).

## Counters that matter
- **return_mispredicts (0xc8)** answers the question this benchmark asks (does recursion deeper than the return address stack cost anything): **13,649 per ROI cold, 13,687 warm**, 0.44% of the 3.07 M returns. That is 1,000 times the ~13 I expected from the outer returns alone, so the depth does show. indirect_mispredicts (13,192 cold) is the same thing within run noise (no br/blr in the ROI; indirect_call_mispredicts 0). CRd_m1's depth sweep puts the stack at about 44-45 entries and fits a stack that loses its contents when a call is pushed onto a full one (inferred); that model gives 12,716 here, 7% below the measured count. The rest of the misses are conditional: **cond_mispredicts** 94,870 cold, 94,985 warm (the i == 1 test and the loop exit).
- **cycles** show what a call costs: 6.71 per call (IPC 3.49). Mispredicts at ~14 cycles each (CRd_m1 measured about 14 for a return mispredict) take ~1.5 M cycles, 7% of the time; the return mispredicts alone ~0.19 M, 0.9%. The remaining ~6.2 cycles per call go with 4.60 taken branches and 2 stp + 2 ldp per call.
- **branches**, **instructions** and **taken_branches (0x90)** confirm the recursion runs exactly as compiled: 22,110,871, 71,846,746 and 14,124,890 against the Python model of the compiled code (22,110,864, 71,846,712, 14,124,886), i.e. 3,069,443 calls and returns plus the counter code (+4 taken branches, as in CRd_m1). **int_loads** 6,138,891 and **int_stores** 6,138,890 match the code exactly: 2 ldp / 2 stp per call (6,138,886) plus loop()'s own ldp/stp (results/CRd.loop.s) plus the ROI code's 4 loads and 3 stores.
- l1d_load_misses, l1d_store_misses and l1d_writebacks only check that memory plays no role (14 / 85 / 15 cold, from the first touch of ~38 stack lines and the suite-wide cold miss effect; 0 / 0 / 3 warm). Store-to-load forwarding stalls on the save/restore chain are still not counted, so the split of the 6.2 non-mispredict cycles between taken branches and the stp/ldp chain remains open.

## Expected vs measured
Medians of 5 runs per counter group, CPU 7 at 2.988 GHz, no multiplexing, branch predictor scrubbed before each run. Per-iteration = per rec call (3,069,443 calls in 20 outer iterations). Warm = one uncounted pass of the ROI first. Cold measured first, warm right after it.

| Metric | Expected | Measured cold | Measured warm |
|---|---|---|---|
| Loop iterations per ROI | 3,069,443 rec calls (20 outer) | 3,069,443 | 3,069,443 |
| Instructions / iteration | ~23.4 (71.85 M) | 23.41 (71,846,746) | 23.41 (71,846,746) |
| Branches / iteration | ~7.2 (22.11 M) | 7.20 (22,110,871) | 7.20 (22,110,871) |
| Taken branches / iteration | about 4-5 | 4.60 (14,124,890) | 4.60 (14,124,890) |
| Mispredicts / iteration | 0.02-0.15 (60-450 K) | 0.035 (108,507) | 0.035 (108,270) |
| of which return mispredicts per ROI | about 13 (outer returns only) | **13,649** | **13,687** |
| of which conditional per ROI | most of them | 94,870 | 94,985 |
| Cycles / iteration | 5-6 (15-18 M) | 6.71 (20,604,535) | 6.71 (20,598,191) |
| L1D load / store misses per ROI | 0-40 cold, 0 warm (loads) | 14 (runs 6-42) / 85 (runs 40-96) | 0 / 0 |
| int_loads / int_stores per ROI | 2 / 2 per call | 6,138,891 / 6,138,890 | same |
| IPC | 4-5 | 3.49 | 3.49 |

Re-measured 2026-12-09 with a priming run, 9 counter groups and the scrub (results/REPEATABILITY.md, results/COUNTERS.md); previous medians: cold 42 L1D store misses (and 30 load misses, 19 writebacks, 20,597,663 cycles, 108,034 mispredicts; warm 20,612,603 cycles, 109,851 mispredicts). Before that (2026-12-08 line, no scrub): cold 20,617,814 cycles and 110,730 mispredicts, warm 20,629,624 and 111,559.

- Only the cold L1D store misses moved beyond tolerance (42 to 85; runs 40-96 now): a first-touch count on the freshly written stack lines, the suite-wide cold-only L1D effect (results/REPEATABILITY.md lists CRd); warm stays 0. Load misses went 30 to 14 (runs 6-42). Every other median is within 0.1% (cycles) or 2% (mispredicts of each kind) of the previous one; instructions, branches, taken branches, loads and stores are identical. In the 2026-12-08 measurement, instructions were 13 higher and branches 2 higher than in the one before it because the older JSON predated the m1_roi.h warm-up fix (81ca23c, m1_roi_end out of line); the scrub did not raise the mispredicts (-2.4%): 3 M calls train the predictor within the ROI either way.
- Instructions, branches and taken branches are identical cold and warm and match the model of the compiled code exactly (plus counter overhead).
- **Returns: my expectation was wrong.** I expected stale return-stack entries to predict every inner return correctly because all of them go to the same address; instead 13.6 K returns mispredict (0.44%). They are a small share of the time here (~0.9%) with recursion only 152 deep; CRd_m1, 1000 deep, has 470 K (14.7%).
- Cycles are ~15% above the 5-6 estimate: ~0.5 cycles per call of mispredicts (87% of them conditional) plus ~6.2 for 4.6 taken branches and the save/restore loads and stores.
- Warm-up changed nothing measurable: cycles -0.03%, mispredicts -0.2%, L1D load / store misses 14 / 85 to 0 / 0 (the stack lines touched for the first time). The ROI is ~6.9 ms.

## Verdict
**OK WITH NOTES.**

OK criterion (from "Recursive Control Flow -- 1000 Deep" and the source): (1) real recursive calls and returns run inside the ROI exactly as compiled: instructions, branches, taken branches and int loads/stores match the model of the compiled call tree to within the ~40 instructions of counter code; (2) the recursion reaches 1000 frames deep; (3) depth beyond the ~44-entry return stack is exercised: return_mispredicts > 0.
- (1) pass, cold and warm (identical): 71,846,746 instructions vs 71,846,712 in the model, 14,124,890 taken branches vs 14,124,886, int loads/stores exact (6,138,891 / 6,138,890).
- (2) **fail**, cold and warm: maximum depth 152 (loop() stops at rec(152)).
- (3) pass: 13,649 return mispredicts cold, 13,687 warm.

OK WITH NOTES (same verdict; the old notes changed; the primed re-measurement of 2026-12-09 changes no condition). Interpretation check: the literal reading fails (2), but "1000 deep" can reasonably be read as "far deeper than the return stack", which is what makes depth matter, and 152 frames is 3.5 times the M1's ~44 entries; also, with rec(i/2) a single rec(1000) would make about 1.3e11 calls (CRd_m1's notes), so the authors could not have run this code 1000 deep, and 152 was most likely their practical cap (inferred). Under that reading all three conditions pass, so it is not PROBLEM. CRd runs unchanged with loop() inside the ROI; instructions, branches, taken branches, loads and stores match the compiled recursion exactly (3.07 M calls), at 6.71 cycles per call, and the new counter shows that depth beyond the ~44-entry return stack does cost return mispredicts (13,649 per ROI), which the old notes had wrongly ruled out. The "gcc turns rec(i/2) into a loop" note is dropped: x86 -O3 does the same, and it does not change how the numbers can be used. Caveat: the source recurses only 152 deep, not the 1000 its description says, so its return mispredicts stay small (0.44% of returns, about 0.9% of the time) and do not show what 1000-deep recursion costs. Use [CRd_m1](../CRd_m1/) for recursion 1000 deep.
