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
- **cycles** is the main one: cycles per iteration is the latency of one 32-bit `mul` on Firestorm, because nothing else in the loop is on the critical path. The test worked when cycles / 4096 is a steady value near 3 (3.01 here, cold and warm) and IPC stays far below the machine's width (1.33).
- **instructions** (about 4 x 4096) confirms all 4096 multiplies are inside the ROI and none were folded away; branches (about 4096) and mispredicts (about 1) confirm loop control adds nothing.
- l1d_load_misses only checks that memory plays no role (0).
- Not measured yet, by name only: a count of integer multiply operations, or of dispatch stalls caused by a full scheduler, would show the multiplier directly instead of inferring it from cycles.
- Caveat: t1 stays 1 (operands 1 x 1). Integer multiply latency on Firestorm is not known to depend on operand values, but this benchmark cannot show that.

## Expected vs measured
Medians of 5 runs per counter group, CPU 7 at 2.988 GHz, no multiplexing. Per-iteration values are divided by 4,096 iterations (one execution of the loop body). Warm = one uncounted pass of the ROI first.

| Metric | Expected | Measured cold | Measured warm |
|---|---|---|---|
| Loop iterations per ROI | 4,096 | 4,096 | 4,096 |
| Instructions / iteration | 3-4 | 4.01 (16,415) | 4.01 (16,415) |
| Branches / iteration | 1 | 1.00 (4,104) | 1.00 (4,104) |
| Mispredicts / iteration | ~0 (~1 per ROI) | 0.0002 (1; runs 3, 4, 1, 1, 1) | 0.0002 (1; all runs 1) |
| Cycles / iteration | ~3 | 3.01 (12,345) | 3.01 (12,326) |
| L1D load misses per ROI | ~0 | 0 | 0 |
| IPC | ~1.3 | 1.33 | 1.33 |

Re-measured after the warm-up fix in m1_roi.h (commit 81ca23c): the earlier warm run skipped the warm-up pass.

- Instructions: 4 per iteration as expected (gcc kept an up-counter, so `add`/`cmp`/`b.ne`); the extra 31 instructions and 8 branches per ROI are the call, the loop prologue and the counter start/stop code (13 instructions and 2 branches more than before the warm-up fix, from the out-of-line `m1_roi_end`), which is why the table shows 4.01.
- Cycles: 3.01 per iteration, the 3-cycle `mul` latency on Firestorm; the 3 loop-control instructions fully overlap with the multiply. The extra cycles per ROI over 3 x 4,096 = 12,288 (57 cold, 38 warm) are call, prologue, counter code and loop-exit mispredict.
- Cold vs warm: warm runs take 12,326 cycles every time, cold runs 12,343-12,369, so the real warm-up pass saves about 19 cycles per ROI (0.15%, 0.005 per iteration). Nothing in the loop itself is learned: no data in memory, and one perfectly predictable loop branch whose single exit mispredict happens either way (the first two cold runs showed 3 and 4, the rest 1). The ~19 cycles are probably the front end fetching loop()'s code for the first time in a cold run (inferred; no instruction-cache event is measured). The earlier measurement (12,342 cold, 12,345 warm) had no real warm-up pass, so both were cold runs.

## Verdict
OK. The loop is a single chain of 4,096 dependent 32-bit multiplies inside the ROI, and it runs at 3.01 cycles per iteration cold and warm (warm-up saves only about 19 cycles per ROI), so it measures the Firestorm integer `mul` latency as intended.
