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
Inner loop (0x400c04-0x400c20): `add w6,w6,#1`, then `mul w1,w1,w5` (t1*=t2), `mul w5,w5,w4` (t2*=t3), `mul w4,w4,w3` (t3*=t4), `mul w3,w3,w2` (t4*=t5), `mul w2,w2,w1` (t5*=t1, reading the new t1), `cmp w6,#4096`, `b.ne`: 8 instructions and 1 branch per iteration. All five are real register-by-register multiplies in source order; no shifts and adds, reassociation, unrolling, vectorization or closed form. gcc merged i with t1's start value (counter w6 = i+1, from 1+zero), which only changes the loop bound.
The counted call to `loop` comes right after the two `__ioctl` calls (reset, start) and before the one that stops the counters, so it is inside the ROI; there is no copy between `_setjmp` and `__libc_longjmp`. loop() takes its input by value and writes no memory, so the warm pass measures the same input as the cold one.

## Counters that matter
- **cycles** is the main one: cycles per iteration is set by the longest multiply recurrence, 5 multiplies over 4 iterations at 3 cycles each = 3.75. The test worked when cycles / 4096 is steady near 3.75 (3.76 here): well above the 2.5 that multiplier throughput allows and well below the 15 of a fully serial 5-multiply chain, which also shows that the out-of-order core overlaps the four independent multiplies of each iteration across iterations.
- **instructions** (about 8 x 4096) confirms all 20,480 multiplies are inside the ROI and none were folded away; branches (about 4096) and mispredicts (about 1) confirm loop control adds nothing.
- l1d_load_misses only checks that memory plays no role (0).
- Not measured yet, by name only: a count of integer multiply operations, or of dispatch stalls caused by a full scheduler, would show the multiplier directly instead of inferring it from cycles.

## Expected vs measured
Medians of 5 runs per counter group, CPU 7 at 2.988 GHz, no multiplexing. Per-iteration values are divided by 4,096 iterations (one execution of the loop body). Warm = one uncounted pass of the ROI first.

| Metric | Expected | Measured cold | Measured warm |
|---|---|---|---|
| Loop iterations per ROI | 4,096 | 4,096 | 4,096 |
| Instructions / iteration | 7-8 | 8.01 (32,794) | 8.01 (32,794) |
| Branches / iteration | 1 | 1.00 (4,102) | 1.00 (4,102) |
| Mispredicts / iteration | ~0 (~1 per ROI) | 0.0002 (1) | 0.0002 (1) |
| Cycles / iteration | ~3.75 | 3.76 (15,419) | 3.76 (15,418) |
| L1D load misses per ROI | ~0 | 0 | 0 |
| IPC | ~2.1 | 2.13 | 2.13 |

- Instructions: 8 per iteration as expected (up-counter: `add`/`cmp`/`b.ne` plus five `mul`); the extra ~26 instructions and 6 branches are the call, the loop prologue and epilogue, and the counter start/stop code.
- Cycles: 3.76 per iteration. 3.75 x 4,096 = 15,360, plus about 55 cycles of call, prologue and loop-exit mispredict (EM1 showed about 50), gives the measured 15,419. This matches the 3-cycle `mul` latency measured in EM1 and confirms the critical path is the 5-multiply, 4-iteration recurrence, not a 5-deep chain per iteration.
- Cold vs warm: identical (15,419 vs 15,418). Nothing to learn: no data in memory and one predictable loop branch whose single exit mispredict happens either way. Runs are steady (15,401-15,429 over 9 of 10 runs; one warm run at 15,740).
- Note for readers of desc.txt: "Length 5 Dependency Chain each loop" is not 5 serially dependent multiplies per iteration; only t5*=t1 depends on a multiply from the same iteration, so the benchmark measures 3.75 cycles per iteration, not 15.

## Verdict
OK WITH NOTES. The loop runs five chained multiplies per iteration inside the ROI at 3.76 cycles per iteration, cold and warm, exactly the 3.75 predicted from the 3-cycle `mul` latency and the code's dependency graph. The note: the code's longest recurrence spans 4 iterations, so it does not form the 15-cycle serial chain per iteration that desc.txt's wording suggests.
