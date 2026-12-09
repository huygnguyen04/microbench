## Benchmark
Integer execution: a dependency chain of length 1 per iteration, made of one integer division t1 = t1/(zero+1) ("Integer Execution -- Length 1 Dependency Chain per Iteration").

## Expected (written before measuring)
- Loop iterations per ROI: ITERS - zero = 4096 (zero = argc & 10000 = 0 for argc = 1, so the divisor zero+1 = 1 and t1 stays 1).
- Per iteration: about 3-4 instructions (one 32-bit `sdiv`, i++, compare, loop branch; 3 if gcc uses a down-counter with `subs`/`b.ne`). gcc cannot fold the division, because the divisor depends on argc at run time; zero+1 should be hoisted out of the loop.
- Branches: 1 per iteration (the loop back-edge).
- Mispredicts: about 0 per iteration (only the loop exit, about 1 per ROI; nothing data-dependent).
- Cycles: about 7-9 per iteration, the latency of one `sdiv` on Firestorm, since each division needs the previous t1. The loop overhead runs in parallel on other ports.
- IPC: about 0.4-0.5.
- L1D load misses for the whole ROI: about 0 (the loop has no loads; at most a few from the call/return and the counter code around it).
- Limit: the latency chain through the integer divider (one `sdiv` waiting on the previous one), not divider throughput, branches or memory. Risk: gcc removing the loop or moving loop() out of the ROI (already handled by -fno-ipa-pure-const in make.rules).

## Changes
none. ED1 built and ran on ARM64 unchanged; the compiled loop already tests what desc.txt says.

## Compiled loop
Inner loop (0x400c40-0x400c4c): `add w1,w1,#1` (i++), `sdiv w0,w0,w2` (t1 = t1/(zero+1), divisor hoisted into w2 before the loop), `cmp w1,#4096`, `b.ne` back: 4 instructions and 1 branch per iteration, each `sdiv` reading the previous one's result.
The counted call to `loop` comes right after the two `__ioctl` calls (reset, start) and before `m1_roi_end`, which stops the counters, so it is inside the ROI. `loop` appears once in main's call list: m1_roi.h's ROI_END() longjmps back to ROI_BEGIN(), so the warm-up pass runs the same `bl loop`.
No folding, vectorization or if-conversion: it is still a length-1 chain of integer divisions. loop() takes its input by value and writes no memory, so the warm pass measures the same input as the cold one.

## Counters that matter
- **cycles** is the main one: cycles per iteration is the latency of one 32-bit `sdiv` on Firestorm, because nothing else in the loop is on the critical path. The test worked when cycles / 4096 is a steady value well above 1 (7.01-7.02 here) and IPC is far below the machine's width (0.57).
- **instructions** (about 4 x 4096) confirms all 4096 divisions are inside the ROI and none were folded away; branches (about 4096) and mispredicts (2 cold) confirm loop control adds nothing.
- taken_branches 4,101 = 4,095 taken `b.ne` + the entry `b` + 5 ROI, matching the code exactly; int_loads 4 and int_stores 3 are the ROI's own call code, and l1d_load_misses 0, so the loop touches no memory.
- The integer ALU event 0x97 (validated in results/COUNTERS.md on this benchmark, not recorded by run_m1.sh) counted 12,305 = 12,293 + 12 ROI: 3 per iteration (`add`, `sdiv`, `cmp`), so `sdiv` retires as one integer operation. No event counts divider-busy cycles; the latency is read from cycles.
- Caveat: the divisor and dividend are both 1 (zero = 0). If the divider's latency depends on the operand values, 7 cycles is its latency for this easy case only; this benchmark cannot tell (EM5_m1 found that `mul` latency does not depend on its operands; nothing has tested `sdiv`).

## Expected vs measured
Medians of 5 runs per counter group (9 groups, 45 runs per JSON), CPU 7 at 2.988 GHz, no multiplexing, branch predictor scrubbed before each run. Per-iteration values are divided by 4,096 iterations. Warm = one uncounted pass of the ROI first.

| Metric | Expected | Measured cold | Measured warm |
|---|---|---|---|
| Loop iterations per ROI | 4,096 | 4,096 | 4,096 |
| Instructions / iteration | 3-4 | 4.01 (16,419) | 4.01 (16,419) |
| Branches / iteration | 1 | 1.00 (4,105) | 1.00 (4,105) |
| Taken branches / iteration | 1 | 1.00 (4,101) | 1.00 (4,101) |
| Mispredicts / iteration | ~0 (~1 per ROI) | 0.0005 (2; runs 7, 2, 2, 2, 2) | 0.0024 (10; runs 3-12) |
| Cycles / iteration | 7-9 | 7.02 (28,740) | 7.01 (28,724) |
| L1D load misses per ROI | ~0 | 0 | 0 |
| IPC | 0.4-0.5 | 0.57 | 0.57 |

Re-measured 2026-12-08 with 9 counter groups and the scrub (results/COUNTERS.md); previous medians (no scrub): cold 28,712 cycles, 1 mispredict; warm 28,712 cycles, 2 mispredicts.

- Instructions: 4 per iteration as expected (gcc kept an up-counter, so `add`/`cmp`/`b.ne` rather than `subs`/`b.ne`); the extra ~35 instructions and 9 branches are the call, the loop prologue and the counter start/stop code.
- Cycles: 7.01-7.02 per iteration, the low end of the expected 7-9, so the 32-bit `sdiv` latency on Firestorm is 7 cycles for these operands. The 3 loop-control instructions fully overlap with the division. IPC is 0.57 rather than 0.4-0.5 only because there are 4 instructions per 7-cycle iteration, not 3.
- Cold vs warm: cold 28,732-28,766 cycles (+0.1% on before), warm 28,724-28,726 (+0.04%): warm-up saves about 16 cycles, consistent with the 3 cold L1I demand misses of loop()'s first fetch (1 warm). Nothing else to learn: no data in memory and one perfectly predictable loop branch.
- Warm mispredicts: 10 instead of 2, all conditional (cond_mispredicts 10; return and indirect 0). Every warm run of the simple loops shows 8-10 since the scrub (EF 8, EI 8, EM1 9, EM5 9; EM5_m1 had 9 already in its earlier scrubbed measurement), against 1-2 before it, so they come with the scrub (inferred); where in the ROI they occur is not determined. They cost nothing visible: warm is still 16 cycles faster than cold.

## Verdict
**OK.**
OK criterion (from the description "Length 1 Dependency Chain per Iteration" and the code): (1) loop() inside the ROI has one integer division per iteration that reads the previous iteration's result (results/ED1.loop.s; not folded, hoisted or vectorized); (2) cycles per iteration = the Firestorm `sdiv` latency (7) +-5%; (3) <= 0.01 mispredicts per iteration and 0 L1D load misses.
- (1) pass: `sdiv w0,w0,w2` once per iteration, 4 instructions per iteration cold and warm.
- (2) pass: 7.017 cold, 7.013 warm (0.2% above 7).
- (3) pass: 0.0005 cold, 0.0024 warm mispredicts per iteration; 0 L1D load misses.

Verdict unchanged. The loop is a single chain of 4,096 dependent 32-bit divisions inside the ROI, and it runs at 7.0 cycles per iteration, cold and warm, so it measures the Firestorm `sdiv` latency (for divisor and dividend 1) as intended. Nothing needs warming, so more warm-up passes are not expected to change it.
