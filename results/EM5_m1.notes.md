## Benchmark
M1 version of EM5, integer execution: "Integer Execution -- Length 5 Dependency Chain each loop (with multiplies)". Each iteration does five multiplies in which each reads the result of the previous one (t1*=t5; t2*=t1; t3*=t2; t4*=t3; t5*=t4), one serial chain of 5 `mul` per iteration, continued by the next iteration through t5.

## Expected (written before measuring)
- Code (gcc 16.2.1 -O3 static build of this source on the M1, temp folder deleted): loop() at 0x400c20; inner loop `add w6,w6,#1`, `mul w1,w1,w2` (t1*=t5), `mul w5,w5,w1` (t2*=t1), `mul w4,w4,w5` (t3*=t2), `mul w3,w3,w4` (t4*=t3), `mul w2,w2,w3` (t5*=t4), `cmp w6,#4096`, `b.ne`: 8 instructions and 1 branch per iteration, the same instruction mix and layout as EM5, only the register operands differ. Every `mul` reads the register the previous `mul` wrote, and the first reads the last one's result from the previous iteration: one chain of 5 x 4,096 = 20,480 multiplies.
- Loop iterations per ROI: 4,096 (zero = 0). Per iteration: 8 instructions (about 32,807 per ROI with the call and counter code, as in EM5), 1 branch, about 0 mispredicts (1-2 per ROI, the loop exit).
- Cycles: 5 x 3 (the `mul` latency measured in EM1) = **15 cycles per iteration**, about 61,440 + ~50 per ROI. Multiplier throughput (2 per cycle, 2.5 cycles per iteration) and the front end are far from limiting; the out-of-order core cannot overlap iterations, because each iteration's first multiply needs the previous iteration's last one. IPC about 0.53.
- Start values are odd (1, 89, 3, 21, 5), so every product stays odd and nonzero for the whole run; no zero operand that could take a fast path, if the multiplier had one.
- L1D load misses: 0 (no loads). Cold and warm the same (nothing to learn, no data).
- Limit: integer multiply latency on a serial chain (15 cycles per iteration), compared with the original EM5's 3.75.

## Changes
New directory EM5_m1, started as a copy of EM5 (unchanged, with its results). Differences, all in bench.c (comment at its top; Makefile unchanged):
- The loop body is `t1*=t5; t2*=t1; t3*=t2; t4*=t3; t5*=t4` instead of `t1*=t2; t2*=t3; t3*=t4; t4*=t5; t5*=t1`: the same ring of five multiplies, run the other way, so each multiply reads the value the statement before it just produced. In EM5 four of the five multiplies read only old values; its longest recurrence was 5 multiplies over 4 iterations (3.75 cycles per iteration), not the "length 5 dependency chain each loop" of the description.
- t5 starts at 5 instead of 2, so the products stay odd and never become 0. With EM5's start values and the new order every variable is 0 after a few dozen iterations. A temporary copy with t5 = 2 (measured with measure_on_m1.sh, then deleted with its results) ran exactly as fast (61,497 cycles cold, 61,479 warm): the M1's `mul` latency does not depend on the operand values, so this change only removes a doubt.
- Unchanged: ITERS = 4,096, five multiplies per iteration, the other start values, noinline loop(), ROI_BEGIN()/ROI_END() around its call, the build flags.

## Compiled loop
Inner loop at 0x400c44-0x400c60 (results/EM5_m1.loop.s): `add w6,w6,#1`, `mul w1,w1,w2`, `mul w5,w5,w1`, `mul w4,w4,w5`, `mul w3,w3,w4`, `mul w2,w2,w3`, `cmp w6,#4096`, `b.ne`: 8 instructions, 1 branch per iteration, every `mul` reading the register the previous one wrote and the first reading the last one's result from the previous iteration. Scalar, nothing reassociated, folded or unrolled.
The counted `bl loop` comes right after the two `__ioctl` calls (reset, start) and right before `m1_roi_end`, so it is inside the ROI. loop() takes its input by value and writes no memory, so warm and cold do the same work. It now tests what the description says: a length-5 chain of dependent multiplies in each iteration.

## Counters that matter
- **cycles** per iteration is the result: the chain's length times the `mul` latency. The test works when it is 15 (5 x 3), not EM5's 3.75; measured 15.01 cold and warm.
- instructions (8 per iteration, all 20,480 multiplies inside the ROI) and branches (1 per iteration) confirm the loop ran as compiled; taken_branches 4,101 (4,095 taken `b.ne` + the entry `b.le` + 5 ROI) and int_loads/int_stores (4/3, the ROI's own call code) match the code exactly and show there is nothing else in it. l1d_load_misses 0 (no loads), mispredicts 1 cold (the loop exit), 9 warm (all conditional: return and indirect mispredicts 0).
- No event counts multiplies or multiplier-busy cycles (the integer ALU event 0x97 counts mul with the other integer ops, and is not recorded by run_m1.sh); the latency is read from cycles.

## Expected vs measured
Medians of 5 runs per counter group (45 runs per JSON), CPU 7 at 2.988 GHz, no multiplexing, branch predictor scrubbed before every run. Per iteration = one execution of the loop body (4,096 per ROI). Original = results/EM5.json (cold, re-measured the same way). Warm = one uncounted pass first.

| Metric | Original EM5 cold | Expected | Measured cold | Measured warm |
|---|---|---|---|---|
| Loop iterations per ROI | 4,096 | 4,096 | 4,096 | 4,096 |
| Instructions / iteration | 8.01 (32,807) | 8 (~32,807) | 8.01 (32,807) | 8.01 (32,807) |
| Branches / iteration | 1.00 (4,104) | 1 | 1.00 (4,104) | 1.00 (4,104) |
| Taken branches / iteration | 1.00 (4,101) | 1 | 1.00 (4,101) | 1.00 (4,101) |
| Mispredicts / iteration | 0.0002 (1) | ~0 (1-2 per ROI) | 0.0002 (1) | 0.0022 (9) |
| Cycles / iteration | 3.76 (15,418) | 15 (~61,490) | **15.01 (61,495)** | **15.01 (61,479)** |
| L1D load misses per ROI | 0 | 0 | 0 | 0 |
| IPC | 2.13 | ~0.53 | 0.53 | 0.53 |

Re-measured 2026-12-08 with 9 counter groups and the scrub (results/COUNTERS.md); previous medians (agent-measured, also scrubbed): cold 61,497 cycles, 1 mispredict; warm 61,479 cycles, 9 mispredicts. Unchanged within 2 cycles.

- Cycles: 15 x 4,096 = 61,440, plus 55 cycles cold (39 warm) of call, prologue, counter code and the loop-exit mispredict, the same overhead as EM5 and EM1. So each multiply waits exactly the 3-cycle `mul` latency for the one before it, with no extra forwarding delay along the chain; cold runs gave 61,495-61,497 cycles, warm 61,479-61,485.
- Instructions and branches are identical to EM5's (same code, other registers): the 4x longer time is entirely the dependence chain, which is what the test is about.
- Warm mispredicts are 9 (8-10, all conditional) instead of 1, yet warm cycles are 16 lower than cold. Every warm run of the simple loops shows 8-10 since the scrub (ED1, EF, EI, EM1, EM5), so they come with the scrub (inferred); where in the ROI they occur is not determined. They cost nothing visible: a mispredict that resolves while the 15-cycle multiply chain is still running is hidden behind it.

## Verdict
**OK.**
OK criterion (from the description "Length 5 Dependency Chain each loop (with multiplies)" and the code): (1) loop() inside the ROI does 5 integer `mul` per iteration, each reading the result of the one before (results/EM5_m1.loop.s; not folded, reassociated or unrolled away); (2) cycles per iteration = 5 x the `mul` latency (15) +-5%; (3) <= 0.01 mispredicts per iteration and 0 L1D load misses.
- (1) pass: `mul w1,w1,w2`, `mul w5,w5,w1`, `mul w4,w4,w5`, `mul w3,w3,w4`, `mul w2,w2,w3`, each reading the register the previous one wrote; 8 instructions per iteration cold and warm.
- (2) pass: 15.013 cold, 15.010 warm (0.1% above 15).
- (3) pass: 0.0002 cold, 0.0022 warm mispredicts per iteration; 0 L1D load misses.

Verdict unchanged. EM5_m1 runs a serial chain of five dependent multiplies per iteration, as the description says, at 15.01 cycles per iteration cold and warm, exactly 5 x the 3-cycle `mul` latency (EM5 measures 3.76 because its chain spans four iterations). The result does not depend on operand values (start value t5 = 2 gives the same cycles). Nothing needs warming, so more warm-up passes are not expected to change it.
