## Benchmark
Integer execution: a dependency chain of length 1 per iteration, made of one integer multiply t1 = t1*t1 ("Integer Execution -- Length 1 Dependency Chain each loop (with multiplies)").

## Expected (written before measuring)
- Loop iterations per ROI: ITERS - zero = 4096 (zero = argc & 10000 = 0 for argc = 1, so t1 starts at 1 and stays 1).
- Per iteration: about 3-4 instructions (one 32-bit `mul w,w,w` squaring t1, i++, compare, loop branch; 3 if gcc uses a down-counter with `subs`/`b.ne`). The multiply is t1 by itself, not by a constant, so gcc cannot turn it into shifts and adds; there is no closed form for repeated squaring that gcc would use, and nothing to vectorize (one chain).
- Branches: 1 per iteration (the loop back-edge).
- Mispredicts: about 0 per iteration (only the loop exit, about 1 per ROI).
- Cycles: about 3 per iteration, the latency of one integer `mul` on Firestorm, since each multiply needs the previous t1. The loop overhead runs in parallel on other ports.
- IPC: about 1.3 (4 instructions per 3 cycles).
- L1D load misses for the whole ROI: about 0 (the loop has no loads).
- Limit: the latency chain through the integer multiplier (one `mul` waiting on the previous one), not multiplier throughput (2 per cycle), branches or memory. Risk: gcc unrolling the loop (fine, the chain stays) or moving loop() out of the ROI (handled by -fno-ipa-pure-const in make.rules).

## Changes
none. EM1 built and ran on ARM64 unchanged; the compiled loop already tests what desc.txt says.

## Compiled loop
Inner loop (0x400c34-0x400c40): `add w1,w1,#1` (i++), `mul w0,w0,w0` (t1 = t1*t1), `cmp w1,#4096`, `b.ne` back: 4 instructions and 1 branch per iteration, each `mul` reading the previous one's result. A real register-by-register multiply, not shifts and adds; no unrolling, vectorization or closed form.
The counted call to `loop` comes right after the two `__ioctl` calls (reset, start) and before `m1_roi_end`, which stops the counters, so it is inside the ROI. loop() takes its input by value and writes no memory, so the warm pass measures the same input as the cold one.

## Counters that matter
- **cycles** is the main one: cycles per iteration is the latency of one 32-bit `mul` on Firestorm, because nothing else in the loop is on the critical path. The test worked when cycles / 4096 is a steady value near 3 (3.01 cold, 3.02 warm) and IPC stays far below the machine's width (1.33).
- **instructions** (about 4 x 4096) confirms all 4096 multiplies are inside the ROI and none were folded away; branches (about 4096) and mispredicts (1 cold) confirm loop control adds nothing.
- taken_branches 4,101 = 4,095 taken `b.ne` + the entry `b.le` + 5 ROI, matching the code exactly; int_loads 4 and int_stores 3 (the ROI's own code) and l1d_load_misses 0: no memory access. l1i_demand_misses 3 cold, 0 warm: loop()'s code is fetched for the first time in a cold run.
- No event counts multiplies or multiplier-busy cycles (0x97, not recorded by run_m1.sh, counts `mul` with all integer ops); the latency is read from cycles. Operands stay 1 x 1, but EM5_m1 found that `mul` latency does not depend on the operand values (odd vs collapsing-to-0 operands gave the same cycles), so this is not a caveat.

## Expected vs measured
Medians of 5 runs per counter group (9 groups, 45 runs per JSON), CPU 7 at 2.988 GHz, no multiplexing, branch predictor scrubbed before each run. Per-iteration values are divided by 4,096 iterations (one execution of the loop body). Warm = one uncounted pass of the ROI first.

| Metric | Expected | Measured cold | Measured warm |
|---|---|---|---|
| Loop iterations per ROI | 4,096 | 4,096 | 4,096 |
| Instructions / iteration | 3-4 | 4.01 (16,415) | 4.01 (16,415) |
| Branches / iteration | 1 | 1.00 (4,104) | 1.00 (4,104) |
| Taken branches / iteration | 1 | 1.00 (4,101) | 1.00 (4,101) |
| Mispredicts / iteration | ~0 (~1 per ROI) | 0.0002 (1; runs 3, 2, 1, 1, 1) | 0.0022 (9; runs 6-11) |
| Cycles / iteration | ~3 | 3.01 (12,345) | 3.02 (12,382) |
| L1D load misses per ROI | ~0 | 0 | 0 |
| IPC | ~1.3 | 1.33 | 1.33 |

Re-measured 2026-12-08 with 9 counter groups and the scrub (results/COUNTERS.md); previous medians (no scrub): cold 12,345 cycles, 1 mispredict; warm 12,326 cycles, 1 mispredict.

- Instructions: 4 per iteration as expected (gcc kept an up-counter, so `add`/`cmp`/`b.ne`); the extra 31 instructions and 8 branches per ROI are the call, the loop prologue and the counter start/stop code (including the out-of-line `m1_roi_end`), which is why the table shows 4.01.
- Cycles: 3.01 per iteration, the 3-cycle `mul` latency on Firestorm; the 3 loop-control instructions fully overlap with the multiply. The extra cycles per ROI over 3 x 4,096 = 12,288 (57 cold, 94 warm) are call, prologue, counter code and mispredicts.
- Cold vs warm: cold 12,344-12,354 cycles (unchanged), warm 12,368-12,397 (+0.5% on before): warm is now about 37 cycles slower than cold, with 8 more mispredicts. Warm mispredicts are all conditional (return and indirect 0); every warm run of the simple loops shows 8-10 since the scrub (ED1 10, EF 8, EI 8, EM5 9), against 1-2 before it, so they come with the scrub (inferred; where in the ROI is not determined). Nothing in the loop itself is learned: no data in memory and one perfectly predictable loop branch.

## Verdict
**OK.**
OK criterion (from the description "Length 1 Dependency Chain each loop (with multiplies)" and the code): (1) loop() inside the ROI has one integer `mul` per iteration that reads the previous iteration's result (results/EM1.loop.s; not folded, unrolled away or turned into shifts); (2) cycles per iteration = the Firestorm `mul` latency (3) +-5%; (3) <= 0.01 mispredicts per iteration and 0 L1D load misses.
- (1) pass: `mul w0,w0,w0` once per iteration, 4 instructions per iteration cold and warm.
- (2) pass: 3.014 cold, 3.023 warm (0.5% and 0.8% above 3).
- (3) pass: 0.0002 cold, 0.0022 warm mispredicts per iteration; 0 L1D load misses.

Verdict unchanged. The loop is a single chain of 4,096 dependent 32-bit multiplies inside the ROI, and it runs at 3.01 cycles per iteration cold and 3.02 warm, so it measures the Firestorm integer `mul` latency as intended. Nothing in it needs warming, so more warm-up passes are not expected to change it.
