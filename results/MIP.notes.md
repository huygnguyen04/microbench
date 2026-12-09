## Benchmark
Instruction-cache misses: one very large straight-line instruction region (about 11,000 lines of integer arithmetic on one variable) run 4 times, meant to be larger than the L1I ("Large Instruction Region -- Instruction cache Misses").

## Expected (written before measuring)
- Source: loop() runs ITERS = 4 iterations of a body made of 1,375 copies of the same 8 statements on `int t` (`+= 1`, `*= 2`, `-= 1`, `&= 0xFFF00FFF`, `^= 0x14022`, `%= 0xFFFFFF3`, `+= 6`, `*= 10`). ASIZE and STEP are unused. No memory is read or written in the loop. `argc & 10000` is 0 for argc = 1. The Makefile's OPT=-O1 is kept on purpose (at -O3 gcc could unroll or otherwise reshape the region).
- Compiled code (checked before measuring with `gcc -O1 -fno-ipa-pure-const -S` of the same source on the M1, ROI macros stubbed, output sent back over ssh, nothing written there): gcc 16 folds each 8-statement group into 8 instructions, `and`, `eor`, `sdiv`, `msub` (the `%`, with a real divide, no multiply-by-reciprocal at -O1), `add #6`, `add w,w,w,lsl 2`, `lsl #2`, `add #1` (the `+6, *10, +1, *2, -1` run becomes 20(t+6)+1). The two constants are hoisted into registers. Loop body = 11,001 instructions + `mov`, `subs`, `bne` = 11,004 instructions = 44,016 bytes, about 43 KB = about 344 lines of 128 bytes.
- Loop iterations per ROI: 4. "Per iteration" = one pass over the whole 1,375-group body.
- Per iteration: about 11,004 instructions; 1 branch (the back-edge); mispredicts about 0 (1-2 per ROI, the exit after 4 iterations, perhaps learned warm). Per ROI about 44,020 instructions plus some 10-40 for the call and counter start/stop, about 5-10 branches.
- Cycles: the whole body is one serial dependence chain through t. Per group: and 1 + eor 1 + sdiv ~7 + msub ~3 + add 1 + add-shifted 1-2 + lsl 1 + add 1 = about 16-17 cycles, so about 22,700 cycles per iteration, about 91,000 per ROI. IPC about 8 / 16.5 = 0.48. The machine is far from its width; the limit is the sdiv/msub latency chain.
- L1I: the region is 43 KB, which is larger than the 32 KB x86 L1I the benchmark was written for, but well under the M1's 192 KB L1I. So on the M1 only the first iteration can miss (compulsory misses, about 344 lines cold); iterations 2-4 run entirely from L1I, and warm there should be no L1I misses at all. The benchmark therefore does not create capacity misses on the M1. Even the cold misses should cost little: the back-end consumes one 128-byte line (32 instructions) only every ~66 cycles, and the code is straight-line, so the sequential instruction prefetcher should stay ahead. Expect cold cycles close to warm (within a few thousand); if the prefetcher did not help at all, the first iteration could cost up to ~344 x ~300 cycles = ~100K extra (upper bound, unlikely).
- L1D load misses for the whole ROI: about 0 (loop() has no loads; a handful at most from the call and counter code), cold and warm.
- Limit: the sdiv + msub latency chain, not instruction fetch, branches or data cache.

## Changes
none. MIP built and ran on ARM64 unchanged; OPT=-O1 in MIP/Makefile is kept. The region was deliberately not enlarged to beat the M1's 192 KB L1I (porting, not redesigning); what that would take is under "Expected vs measured".

## Compiled loop
loop() is 0x400b60-0x40b76c, 44,044 bytes (`nm -S`: 0xac0c) = 11,011 instructions: 6 setup (`mov`/`movk` of the constants and the counter 4), then the 11,004-instruction body exactly as predicted (1,375 x `and`, `eor`, `sdiv`, `msub`, `add #6`, `add lsl 2`, `lsl`, `add #1`, then `mov`, `subs`, `b.ne` back), then `ret`. No unrolling, nothing folded or removed, no loads or stores.
main() has one call site of loop: after `_setjmp`, the counted pass branches to the reset (0x2403) and start (0x2400) `__ioctl` calls, then back to `bl loop`, then `bl m1_roi_end`; the warm-up pass reaches the same `bl loop` without the ioctls (checked in a full disassembly of main, built in a temporary folder on the M1 and deleted; results/MIP.loop.s lists the calls in address order, so the ioctls appear last there). So loop is inside the ROI, and loop() takes its input by value, so warm and cold measure the same work. It is still one big straight-line region, as desc.txt says, but at 43 KB (22% of the M1's 192 KB L1I, 345 lines of 128 bytes, 3 pages of 16 KB) it fits in L1I.

## Counters that matter
- **l1i_demand_misses** is the direct one, keeping in mind that it does not count lines a prefetch already brought or is bringing (COUNTERS.md): 135 cold, 0 warm. Warm 0 shows directly that the 43 KB region stays in the 192 KB L1I across passes; cold, 135 of the region's ~345 lines are demand misses (the rest came in by prefetch, inferred), all in the first pass.
- **cycles** shows whether misses cost anything: cold and warm are the same to 0.02% (99,063 vs 99,044), so the 135 cold demand misses cost about 19 cycles in total and the front end never limited the loop.
- **instructions** (11,004 per iteration, 44,050 per ROI) confirms all four passes over the whole region ran inside the ROI; taken_branches 9 = 3 taken back-edges + 6 in the -O1 ROI code (one more than the usual 5: main jumps out to the ioctl block and back, see Compiled loop); int_loads 4, int_stores 2 and simd 0 are the ROI code alone (loop() has no memory instructions); l1d_load_misses 0, mispredicts 2 (conditional).
- Not measured, by name only: L1I fills including prefetches (0xd3 tracks them but its meaning is not established), front-end stall cycles.

## Expected vs measured
Medians of 5 runs per counter group (9 groups), CPU 7 at 2.988 GHz, branch predictor scrubbed before each run, no multiplexing. Per iteration = one pass over the 1,375-group body (4 per ROI). Warm = one uncounted pass of the ROI first.

| Metric | Expected | Measured cold | Measured warm |
|---|---|---|---|
| Loop iterations per ROI | 4 | 4 | 4 |
| Instructions / iteration | ~11,004 (+10-40 per ROI) | 11,012.5 (44,050) | 11,012.5 (44,050) |
| Branches / iteration | 1 (5-10 per ROI) | 3.0 (12 per ROI: 4 back-edges + 8 call/counter) | 3.0 (12 per ROI) |
| Mispredicts / iteration | ~0 (1-2 per ROI) | 0.5 (2; runs 1-2) | 0.5 (2; runs 2-3) |
| Cycles / iteration | ~22,700 (16-17 per group) | 24,766 (99,063) | 24,761 (99,044) |
| L1I demand misses per ROI | ~344 cold (first pass), 0 warm | 135 | 0 |
| L1D load misses per ROI | ~0 | 0 | 0 |
| IPC | ~0.48 | 0.44 | 0.44 |

Re-measured 2026-12-08 with 9 counter groups and the scrub (results/COUNTERS.md); previous medians: cold 99,063 cycles, 0 mispredicts; warm 99,044 cycles, 0 mispredicts (unscrubbed). Cycles and instructions are identical; mispredicts 0 -> 2 come with the scrub (the unscrubbed runs found the 4-trip loop already trained by earlier runs of the same binary).

- Instructions: 4 x 11,004 = 44,016 in the body, plus 6 setup, the `ret`, and about 27 of call and counter start/stop code = 44,050, identical in every run. Branches: 4 back-edges plus the call, return and counter code = 12. With the scrub, 2 mispredicts per ROI cold and warm, all conditional (cond_mispredicts 2-3).
- Cycles: 18.0 per 8-instruction group instead of the expected 16-17, so the and-eor-sdiv-msub-add-add(shifted)-lsl-add chain costs about 1.5 cycles more than my sum (likely a slower sdiv or msub, or the shifted add at 2 cycles; inferred, not measured). Throughput is nowhere near a limit: IPC 0.44.
- Cold vs warm: no difference. Four of the five cold runs took 99,044-99,063 cycles, exactly the warm value (all five warm runs 99,044); only the first cold run (right after the build) took 3,731 cycles more (2,695 in the first measurement). The 135 cold demand misses in the median runs cost about 19 cycles. Each run is a new process, but its code comes from the same page-cache pages, so after the first run the 43 KB region is probably still in L2 (inferred), and an L1I miss served by L2 (~18 cycles) is far shorter than the ~72 cycles the back-end takes to execute one 128-byte line (32 instructions at IPC 0.44); with straight-line code the fetch unit runs ahead and every miss is hidden. Even the first run's misses from farther away cost only ~2.7-3.7K cycles (about 8-11 cycles per line). Warm, the region is entirely in the 192 KB L1I, so iterations 1-4 all hit: l1i_demand_misses 0 in the warm runs.
- What would make it miss on the M1 (not done): a region well over 192 KB, i.e. more than 4.5x the current 1,375 groups (for example about 8,000 groups at 32 bytes each = 256 KB) so that each of the 4 passes evicts the previous one, and, to see the misses in cycles, work that is not a serial ~18-cycle-per-group chain (for example independent adds), so the back-end consumes instructions faster than L2 can refill L1I. (MIP_m1 does both.)

## Verdict
**PROBLEM.**
OK criterion (from "Large Instruction Region -- Instruction cache Misses" and the M1's 192 KB L1I; the 1.5x threshold is my reading of "misses that matter"): (1) loop() inside the ROI is one straight-line region larger than the L1I (> 192 KB); (2) it misses in every pass, not only the first: l1i_demand_misses > 0 in warm runs; (3) the misses cost time: warm cycles per instruction >= 1.5x those of the same code when it fits in L1I.
- (1) fail: the region is 44 KB (345 lines), inside the ROI as described.
- (2) fail: l1i_demand_misses 135 cold (first pass), 0 warm.
- (3) fail: warm 99,044 cycles = cold 99,063, the 18-cycle-per-group sdiv chain; the misses cost ~19 cycles.

Unchanged by the re-measurement with 9 counter groups and the scrub; all three conditions fail. The port is clean (builds unchanged at -O1, the 44 KB region runs 4 times inside the ROI, counts match the compiled code exactly), but the benchmark does not stress the instruction cache on the M1: the region was written to exceed a 32 KB x86 L1I and fits in the M1's 192 KB L1I, now confirmed by 0 warm L1I demand misses, and the serial sdiv chain (IPC 0.44) hides even the cold misses. Interpretation check: "Large" is relative to the L1I (the region was sized for a 32 KB one), so the only reading under which a 44 KB region passes on the M1 is "compulsory misses on the first pass", which the 4-pass loop and the name "Instruction cache Misses" do not suggest, and even those cost ~19 cycles here. Use [MIP_m1](../MIP_m1/) for L1I capacity misses that limit the speed.
