## Benchmark
Floating-point execution: 8 independent single-precision multiplies per iteration (t1..t8, each `t_k *= c_k`), so FP throughput rather than one latency chain should limit speed ("Floating-point Execution -- 8 Independent instructions per Iteration").

## Expected (written before measuring)
- Loop iterations per ROI: ITERS = 4096 (the `zero` argument is unused).
- Per iteration, if gcc keeps the scalar loop as written: 8 independent scalar `fmul sK,sK,sC` (constants held in registers), plus i++, compare and the loop branch, so about 11 instructions (10 with a `subs`/`b.ne` down-count). No merging is possible: all 8 start values and all 8 multipliers differ.
- Branches: 1 per iteration (the loop back-edge).
- Mispredicts: about 0 per iteration (only the loop exit, about 1 per ROI).
- Cycles: about 4 per iteration. Each t_k is its own chain of one FMUL per iteration (4-cycle latency on Firestorm), so with only 8 chains the loop is latency-bound: 8 FMULs every 4 cycles = 2 FMULs per cycle, half of the 4 FP pipes' throughput (which alone would allow 2 cycles per iteration). The front end (11/8 = 1.4 cycles) is not the limit.
- IPC: about 2.75 (11 / 4).
- L1D load misses for the whole ROI: about 0 (no loads in the loop; the 8 accumulators and 8 constants fit in registers).
- Limit: FMUL latency x 8 independent chains (not enough chains to fill 4 pipes x 4 cycles = 16 in flight), not branches or memory.
- Data note: without -ffast-math the values really evolve: the 7 chains with |c| < 1 pass through subnormals after ~40-115 iterations and then sit at 0, and t3 (x1.2) overflows to inf after ~480 iterations. So most iterations multiply 0 or inf. On x86 the subnormal steps could cost microcode assists; I expect Firestorm to handle subnormals at full speed, so no effect on cycles (Linux leaves FPCR.FZ = 0).
- Risks: EF builds with OPT=-O2, and gcc 12+ enables a "very cheap" vectorizer at -O2, so SLP could pack the 8 multiplies into two `fmul v.4s` (about 5 instructions and ~4 cycles per iteration, still latency-bound but no longer 8 scalar ops). gcc cannot fold the loop into a closed form without -ffast-math (FP multiplication is not reassociated).

## Changes
none. EF builds and runs on ARM64 as is, and gcc 16.2 -O2 kept the loop scalar (no NEON), so the `-fno-tree-vectorize` fix used in EI was not needed.

## Compiled loop
Inner loop (0x400c70-0x400c94): 8 independent scalar `fmul sK,sK,sC` (all 8 constants preloaded in s17-s24), then `subs w0,w0,#1` and `b.ne` back: 10 instructions and 1 branch per iteration, no loads, no vectorization, no merged chains, no folding. The 7 final `fadd`s run once after the loop.
The counted call to `loop` comes right after the two `__ioctl` calls (reset, start) and before `m1_roi_end`, which stops the counters, so it is inside the ROI. loop() takes its input by value and writes no memory, so the warm pass measures the same input as the cold one. It still tests what desc.txt says: 8 independent FP instructions per iteration.

## Counters that matter
- **cycles** per iteration (with **instructions**, as IPC) is the main one: the test is how fast the core completes 8 independent FP multiplies. "The test worked" means about 4 cycles per iteration (one FMUL latency, all 8 chains overlapped), versus about 32 if they were serialized or 2 if the FP pipes were the limit.
- **instructions** per iteration (10) checks the code shape: about 5 would mean gcc vectorized it into `fmul v.4s`, about 0.01 that the loop was folded away.
- branches (1 per iteration) and branch_mispredicts (1 cold) confirm loop control is cheap; taken_branches 4,100 = 4,095 taken `b.ne` + 5 ROI, matching the code. simd_loads and simd_stores 0, int_loads 4 and int_stores 3 (the ROI's own code) and l1d_load_misses 0 show that the 8 accumulators and 8 constants stay in registers and memory plays no role.
- No event counts FP pipe utilization or subnormal handling among the validated ones (results/COUNTERS.md), so that the loop is latency-bound and that the subnormal steps cost nothing is still read from cycles.

## Expected vs measured
Medians of 5 runs per counter group (9 groups, 45 runs per JSON), CPU 7 at 2.988 GHz, no multiplexing, branch predictor scrubbed before each run. Per iteration = one execution of the loop body, 4,096 per ROI. Warm = one uncounted pass of the ROI first.

| Metric | Expected | Measured cold | Measured warm |
|---|---|---|---|
| Loop iterations per ROI | 4,096 | 4,096 | 4,096 |
| Instructions / iteration | ~11 (10 with subs/b.ne) | 10.02 (41,031) | 10.02 (41,031) |
| Branches / iteration | 1 | 1.00 (4,103) | 1.00 (4,103) |
| Taken branches / iteration | 1 | 1.00 (4,100) | 1.00 (4,100) |
| Mispredicts / iteration | ~0 (~1 per ROI) | 0.0002 (1; runs 2, 1, 1, 1, 1) | 0.0020 (8; runs 7-9) |
| Cycles / iteration | ~4 | 4.10 (16,776) | 4.05 (16,574) |
| L1D load misses per ROI | ~0 | 0 | 0 |
| FP loads / stores per ROI | 0 | 0 / 0 | 0 / 0 |
| IPC | ~2.75 | 2.45 | 2.48 |

Re-measured 2026-12-08 with 9 counter groups and the scrub (results/COUNTERS.md); previous medians (no scrub): cold 16,776 cycles, 1 mispredict; warm 16,538 cycles, 2 mispredicts.

- Instructions: exactly the 10-instruction loop body x 4,096 plus 71 for the call, the 36-instruction constant setup, the 7 final fadds and ret, and the counter start/stop code.
- Cycles: 4.10 per iteration cold and 4.05 warm, within 2.4% (warm 1.2%) of the FMUL-latency bound of 4; the ~390 (warm ~190) extra cycles per ROI are setup and pipeline fill/drain. So the core overlaps all 8 chains (2 FMULs per cycle) and the limit is FMUL latency, not the 4 FP pipes. IPC is 2.45-2.48 rather than 2.75 only because the loop has 10 instructions, not 11.
- Subnormals: about 70 of the multiplies (roughly 10 steps in each of the 7 decaying chains) have subnormal inputs or results, and the rest mostly multiply 0 or inf. With only ~190-390 cycles over the bound per ROI, any subnormal penalty is at most a few cycles each, so Firestorm shows no x86-style assist cost here (an inference from cycles; no subnormal event is measured).
- Cold vs warm: cold runs 16,759-16,776 (all on the upper of the two levels the unscrubbed runs showed, about 16,570 and 16,776), warm 16,551-16,587 (+0.2% on before). Warm-up saves about 200 cycles (0.05 per iteration); the 3 cold L1I demand misses (0 warm) show loop()'s code being fetched for the first time, likely part of it (inferred); the rest is not determined. There is no data in memory to warm and one predictable loop branch.
- Warm mispredicts: 8 instead of 2 (cond_mispredicts 7; return and indirect 0). Every warm run of the simple loops shows 8-10 since the scrub (ED1 10, EI 8, EM1 9, EM5 9), against 1-2 before it, so they come with the scrub (inferred; where in the ROI is not determined).

## Verdict
**OK.**
OK criterion (from the description "Floating-point Execution -- 8 Independent instructions per Iteration" and the code): (1) loop() inside the ROI does 8 independent scalar FP instructions per iteration (8 `fmul` on 8 separate accumulators, results/EF.loop.s; not vectorized, merged or folded); (2) the speed is set by FP execution: cycles per iteration = max(FMUL latency 4 for 8 one-multiply chains, 8 FMULs / 4 FP pipes = 2) = 4, +-5%; (3) loop control and memory do not interfere: <= 0.01 mispredicts per iteration, 0 L1D load misses and 0 FP loads/stores.
- (1) pass: 8 scalar `fmul sK,sK,sC` per iteration, 10 instructions per iteration cold and warm.
- (2) pass: 4.096 cold, 4.046 warm (2.4% and 1.2% above 4).
- (3) pass: 0.0002 cold, 0.0020 warm mispredicts per iteration; 0 L1D load misses; 0 FP loads and stores.

Verdict unchanged. EF needed no change: gcc -O2 kept 8 independent scalar FMULs per iteration inside the ROI, and the M1 runs them at 4.10 cycles per iteration cold and 4.05 warm (one FMUL latency, 2 FMULs per cycle), as expected for 8 chains of a 4-cycle operation. Nothing needs warming, so more warm-up passes are not expected to change it.
