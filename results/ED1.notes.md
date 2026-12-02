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
Inner loop (0x400c00-0x400c0c): `add w1,w1,#1` (i++), `sdiv w0,w0,w2` (t1 = t1/(zero+1), divisor hoisted into w2 before the loop), `cmp w1,#4096`, `b.ne` back: 4 instructions and 1 branch per iteration, each `sdiv` reading the previous one's result.
The counted call to `loop` comes right after the two `__ioctl` calls (reset, start) and before the one that stops the counters, so it is inside the ROI. Here `loop` appears only once in main's call list, with no copy between `_setjmp` and `__libc_longjmp` (m1_roi.h's ROI_END() longjmps back to ROI_BEGIN(), so the warm-up pass runs the same `bl loop`; here gcc did not duplicate it. The warm JSON records warmup = 1).
No folding, vectorization or if-conversion: it is still a length-1 chain of integer divisions. loop() takes its input by value and writes no memory, so the warm pass measures the same input as the cold one.

## Counters that matter
- **cycles** is the main one: cycles per iteration is the latency of one 32-bit `sdiv` on Firestorm, because nothing else in the loop is on the critical path. The test worked when cycles / 4096 is a steady value well above 1 (7.0 here) and IPC is far below the machine's width (0.57).
- **instructions** (about 4 x 4096) confirms all 4096 divisions are inside the ROI and none were folded away; branches (about 4096) and mispredicts (about 1) confirm loop control adds nothing.
- l1d_load_misses only checks that memory plays no role (0).
- Not measured yet, by name only: a count of integer divide operations, or of dispatch stalls caused by a full scheduler or busy divider, would show the divider directly instead of inferring it from cycles.
- Caveat: the divisor and dividend are both 1 (zero = 0). If the divider's latency depends on the operand values, 7 cycles is its latency for this easy case only; this benchmark cannot tell.

## Expected vs measured
Medians of 5 runs per counter group, CPU 7 at 2.988 GHz, no multiplexing. Per-iteration values are divided by 4,096 iterations. Warm = one uncounted pass of the ROI first.

| Metric | Expected | Measured cold | Measured warm |
|---|---|---|---|
| Loop iterations per ROI | 4,096 | 4,096 | 4,096 |
| Instructions / iteration | 3-4 | 4.01 (16,406) | 4.01 (16,406) |
| Branches / iteration | 1 | 1.00 (4,103) | 1.00 (4,103) |
| Mispredicts / iteration | ~0 (~1 per ROI) | 0.0002 (1) | 0.0002 (1) |
| Cycles / iteration | 7-9 | 7.01 (28,725) | 7.01 (28,727) |
| L1D load misses per ROI | ~0 | 0 | 0 |
| IPC | 0.4-0.5 | 0.57 | 0.57 |

- Instructions: 4 per iteration as expected (gcc kept an up-counter, so `add`/`cmp`/`b.ne` rather than `subs`/`b.ne`); the extra ~22 instructions and 7 branches are the call, the loop prologue and the counter start/stop code.
- Cycles: 7.01 per iteration, the low end of the expected 7-9, so the 32-bit `sdiv` latency on Firestorm is 7 cycles for these operands. The 3 loop-control instructions fully overlap with the division. IPC is 0.57 rather than 0.4-0.5 only because there are 4 instructions per 7-cycle iteration, not 3.
- Cold vs warm: identical within 2 cycles. Warm-up changes nothing because there is nothing to learn: no data in memory, and one perfectly predictable loop branch whose single exit mispredict happens either way. Runs are very steady (cycles 28,725-28,732 over all 10 runs).

## Verdict
OK. The loop is a single chain of 4,096 dependent 32-bit divisions inside the ROI, and it runs at 7.0 cycles per iteration, cold and warm, so it measures the Firestorm `sdiv` latency (for divisor 1) as intended.
