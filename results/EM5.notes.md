## Benchmark
Integer execution: five integer multiply chains per iteration that feed each other, t1*=t2; t2*=t3; t3*=t4; t4*=t5; t5*=t1 ("Integer Execution -- Length 5 Dependency Chain each loop (with multiplies)").

## Expected (written before measuring)
- Loop iterations per ROI: ITERS - zero = 4096 (zero = argc & 10000 = 0 for argc = 1; start values t1..t5 = 1, 89, 3, 21, 2).
- Per iteration: about 8 instructions (five 32-bit `mul w,w,w`, i++, compare, loop branch; 7 if gcc uses a down-counter with `subs`/`b.ne`). Every multiply is variable by variable, so gcc cannot turn any into shifts and adds; there is no closed form, and nothing to vectorize (the five statements are a rotating recurrence, not independent lanes). No register moves are needed since each variable is updated in place.
- Branches: 1 per iteration (the loop back-edge).
- Mispredicts: about 0 per iteration (only the loop exit, about 1 per ROI).
- Cycles: about 3.75 per iteration. The five multiplies of one iteration are NOT one serial chain of 5: t1', t2', t3', t4' each read only old values, and only t5' = t5*t1' waits on a multiply from the same iteration. Each variable has a 1-multiply self-loop (3 cycles per iteration), but the longest recurrence is t1 -> t5 (same iteration) -> t4 (next) -> t3 -> t2 -> t1: 5 multiplies over 4 iterations = 15 cycles / 4 = 3.75 cycles per iteration (checked with a small latency recurrence, MUL latency 3). Multiplier throughput would allow 5 / 2 = 2.5 cycles, so the latency recurrence is the limit. A naive reading of "length 5 chain" (5 x 3 = 15 cycles per iteration) would be wrong for this code.
- IPC: about 2.1 (8 instructions per 3.75 cycles).
- L1D load misses for the whole ROI: about 0 (the loop has no loads).
- Limit: the latency recurrence through the integer multiplier (3.75 cycles per iteration), not multiplier throughput (2.5), the front end, branches or memory. Risks: gcc unrolling (fine, the recurrence stays), reassociating the products (signed overflow is undefined, so allowed in principle), or moving loop() out of the ROI (handled by -fno-ipa-pure-const in make.rules). The values overflow and soon become 0 (t5 = 2 spreads factors of 2), which should not change the multiply latency.

## Changes
none. EM5 built and ran on ARM64 unchanged; the compiled loop already tests what desc.txt says.

## Compiled loop
Inner loop (0x400c44-0x400c60): `add w6,w6,#1`, then `mul w1,w1,w5` (t1*=t2), `mul w5,w5,w4` (t2*=t3), `mul w4,w4,w3` (t3*=t4), `mul w3,w3,w2` (t4*=t5), `mul w2,w2,w1` (t5*=t1, reading the new t1), `cmp w6,#4096`, `b.ne`: 8 instructions and 1 branch per iteration. All five are real register-by-register multiplies in source order; no shifts and adds, reassociation, unrolling, vectorization or closed form. gcc merged i with t1's start value (counter w6 = i+1, from 1+zero), which only changes the loop bound.
The counted call to `loop` comes right after the two `__ioctl` calls (reset, start) and before `m1_roi_end`, which stops the counters, so it is inside the ROI. loop() takes its input by value and writes no memory, so the warm pass measures the same input as the cold one.

## Counters that matter
- **cycles** is the main one: cycles per iteration is set by the longest multiply recurrence, 5 multiplies over 4 iterations at 3 cycles each = 3.75. The test worked when cycles / 4096 is steady near 3.75 (3.76 cold, 3.77 warm): well above the 2.5 that multiplier throughput allows and well below the 15 of a fully serial 5-multiply chain, which also shows that the out-of-order core overlaps the four independent multiplies of each iteration across iterations.
- **instructions** (about 8 x 4096) confirms all 20,480 multiplies are inside the ROI and none were folded away; branches (about 4096) and mispredicts (1 cold, 9 warm) confirm loop control adds nothing.
- taken_branches 4,101 = 4,095 taken `b.ne` + the entry `b.le` + 5 ROI, matching the code exactly; int_loads 4, int_stores 3 (the ROI's own code) and l1d_load_misses 0: no memory access. The warm mispredicts are all conditional: return_mispredicts and indirect_mispredicts are 0 warm, which rules out the earlier guess that the warm-up pass's longjmp left the return-address predictor out of step.
- No event counts multiplies or multiplier-busy cycles; the latency recurrence is read from cycles.

## Expected vs measured
Medians of 5 runs per counter group (9 groups, 45 runs per JSON), CPU 7 at 2.988 GHz, no multiplexing, branch predictor scrubbed before each run. Per-iteration values are divided by 4,096 iterations (one execution of the loop body). Warm = one uncounted pass of the ROI first.

| Metric | Expected | Measured cold | Measured warm |
|---|---|---|---|
| Loop iterations per ROI | 4,096 | 4,096 | 4,096 |
| Instructions / iteration | 7-8 | 8.01 (32,807) | 8.01 (32,807) |
| Branches / iteration | 1 | 1.00 (4,104) | 1.00 (4,104) |
| Taken branches / iteration | 1 | 1.00 (4,101) | 1.00 (4,101) |
| Mispredicts / iteration | ~0 (~1 per ROI) | 0.0002 (1; runs 2, 1, 1, 2, 1) | 0.0022 (9; runs 8-10) |
| Cycles / iteration | ~3.75 | 3.76 (15,418) | 3.77 (15,448) |
| L1D load misses per ROI | ~0 | 0 | 0 |
| IPC | ~2.1 | 2.13 | 2.12 |

Re-measured 2026-12-08 with 9 counter groups and the scrub (results/COUNTERS.md); previous medians (no scrub): cold 15,413 cycles, 1 mispredict; warm 15,402 cycles, 2 mispredicts.

- Instructions: 8 per iteration as expected (up-counter: `add`/`cmp`/`b.ne` plus five `mul`); the extra 39 instructions and 8 branches per ROI are the call, the loop prologue and epilogue, and the counter start/stop code (including the out-of-line `m1_roi_end`).
- Cycles: 3.76 per iteration. 3.75 x 4,096 = 15,360, plus 58 cycles cold (88 warm) of call, prologue, counter code and mispredicts (EM1: 57 cold, 94 warm), gives the measured 15,418 (15,448 warm). This matches the 3-cycle `mul` latency measured in EM1 and confirms the critical path is the 5-multiply, 4-iteration recurrence, not a 5-deep chain per iteration.
- Cold vs warm: cold 15,418-15,431 (+0.03% on before), warm 15,419-15,474 (+0.3%): warm is now about 30 cycles slower than cold, with 8 more mispredicts, all conditional. Every warm run of the simple loops shows 8-10 since the scrub (ED1 10, EF 8, EI 8, EM1 9; EM5_m1 9), against 1-2 before it, so they come with the scrub (inferred; where in the ROI is not determined). Nothing in the loop is learned: no data in memory and one predictable loop branch.
- Note for readers of the description: "Length 5 Dependency Chain each loop" is not 5 serially dependent multiplies per iteration in this code; only t5*=t1 depends on a multiply from the same iteration, so the benchmark measures 3.75 cycles per iteration, not 15.

## Verdict
**OK WITH NOTES.**
OK criterion (from the description "Length 5 Dependency Chain each loop (with multiplies)" and the code; the description does not say whether the 5 multiplies must be serial within one iteration, so both readings are allowed, see the interpretation check): (1) loop() inside the ROI does 5 integer `mul` per iteration that form one dependence chain of length 5 (each reads another's result, t1 <- t2 <- ... <- t5 <- t1; results/EM5.loop.s; not folded or reassociated); (2) cycles per iteration = the latency of that recurrence +-5%: 15 (5 x 3) if serial within an iteration, 3.75 (5 x 3 cycles over the 4 iterations it spans) for the ring as coded; (3) <= 0.01 mispredicts per iteration and 0 L1D load misses.
- (1) pass: five `mul` per iteration in source order, the ring t1*=t2 ... t5*=t1, 8 instructions per iteration cold and warm.
- (2) pass for the ring as coded: 3.764 cold, 3.771 warm (0.4% and 0.6% above 3.75); it would fail the serial reading (15).
- (3) pass: 0.0002 cold, 0.0022 warm mispredicts per iteration; 0 L1D load misses.

Verdict unchanged. The loop runs five chained multiplies per iteration inside the ROI at 3.76-3.77 cycles per iteration, exactly the 3.75 predicted from the 3-cycle `mul` latency and the code's dependency graph. Caveat for a simulator builder: the longest recurrence spans 4 iterations, so EM5 tests how a core overlaps a multiply ring across iterations (3.75 cycles), not a 15-cycle serial chain per iteration. Use [EM5_m1](../EM5_m1/) for a serial chain of five dependent multiplies per iteration (15 cycles).
Interpretation check: the ring reading is reasonable, since the authors' five statements do form a single dependence cycle of length 5 and the sibling EM1 ("length 1") is also one multiply per variable per iteration; the serial reading (each multiply waits for the one before it in the same iteration) is the more literal one, and EM5 does not meet it. Nothing needs warming, so more warm-up passes are not expected to change the result.
