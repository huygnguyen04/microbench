## Benchmark
M1 version of MI: eight independent load streams over one small int array, all L1D-resident ("8 Streams of independent memory access, all cache resident"), now as eight scalar 4-byte loads per source iteration, each feeding its own accumulator, so the loads themselves (load ports) set the speed.

## Expected (written before measuring)
- Code (gcc 16.2.1 -O3 static build of this source with this Makefile on the M1, temp folder deleted, before measuring): arr is 2,048 ints (8 KB) in .bss at 0x4b1ac0 (inside the 16 KB page 0x4b0000 that also holds .data), filled with arr[k] = k in main() before ROI_BEGIN(). loop(zero), zero = 0: 32 passes x 256 source iterations = 8,192 source iterations, 8 loads each = 65,536 `ldr w` per ROI. The unrolled body (0x400e5c-0x400f90) is 78 instructions for 4 source iterations: 32 `ldr w,[x,x,lsl #2]` (register-offset; gcc indexes from i = zero), 32 `add` into the 8 accumulators, 4 `add` for t0 += i, about 8 for the index and pointer, `cmp`, `b.le`. gcc peels the first 4 source iterations of each pass (about 22 instructions each, with a small trip-count switch), then 63 unrolled trips. No ldp, no vector instruction.
- "Per iteration" below = one source iteration (8 loads), 8,192 per ROI.
- Instructions: 32 x (63 x 78 + ~4 x 22 + ~10) = about 160,500 per ROI plus ~70 for the prologue, call and counter code: about 19.6 per iteration.
- Branches: per pass 63 (unrolled loop) + ~6 (peel) + 1 (outer) = ~70, about 2,250 per ROI (0.27 per iteration). Mispredicts: the 63-trip inner exit once per pass, perhaps learned: 1-32 per ROI, about 0.004 per iteration.
- Loads: int_loads = 65,536 + ~10 (prologue/epilogue `ldp` restores, ROI code): ~65,546. simd_loads 0. int_stores only the ROI and prologue stores (~10).
- L1D load misses for the whole ROI: about 0-10 cold and 0 warm. The fill loop in main() writes all 65 lines of arr right before the ROI (after the scrub), so arr is in L1D even cold.
- Cycles: the limit should be the load ports. 3 loads per cycle (the M1 figure in PORTING_PROMPT) gives 65,536 / 3 = 21,845 cycles, about 2.67 per iteration. The other limits are lower: 78 instructions per 32 loads at 8 per cycle = 9.75 cycles vs 10.67 for the loads (a 9% margin only; the reason for the unroll); 44 integer ALU ops per unrolled trip at 6 ALUs = 7.3 cycles; each accumulator chain is 1 add (t0 2 adds) per source iteration, far below 2.67; 1 taken branch per 10.7 cycles. Plus ~32 mispredicts x ~14 = ~450 cycles and the peeled iterations: **about 22.5K cycles per ROI, 2.75 per iteration, 2.9 loads per cycle overall (3.0 in the unrolled loop), IPC about 7.1**, the same cold and warm (the data is in L1D either way). If the front end, not the load ports, is the real limit, cycles rise toward 2.8-3.0 per iteration; the original MI (vectorized) ran 9.37 cycles per 4 source iterations (2.34 per 8 loads) and its scalar build 9.18 per source iteration.
- Limit: the load ports (3 loads per cycle), not latency chains, branches or cache misses.

## Changes
New directory MI_m1, a copy of MI (unchanged). Differences (comment at the top of bench.c):
- Eight accumulators t0..t7, one per load stream (`t0 += arr[i+0]` ... `t7 += arr[i+7]`, `t0 += i`), summed at the end, instead of one `t`. With one `t`, gcc vectorized the loop (MI measured 16-byte loads behind a shuffle-and-add chain) and a scalar build was bound by `t`'s serial 9-add chain (9.18 cycles per 8 loads), so neither showed the load ports.
- Makefile: `-fno-tree-vectorize` (scalar loads) and `--param=aarch64-ldp-policy=never` (no `ldp` pairs). The param turned out to change nothing in this build: gcc uses register-offset loads, which `ldp` cannot encode (a temporary build without it had the same 160,182 instructions and 21,957 warm cycles); it stays as a guard so a later gcc cannot halve the load count with `ldp`.
- `#pragma GCC unroll 4` on the inner loop (32 loads per taken branch), so the 8-wide front end and the loop branch stay below the load limit. A temporary build without the unroll ran only 1.6% slower (below), so this is a margin, not the fix.
- main() fills arr (arr[k] = k) before ROI_BEGIN(), so the ROI reads written, real pages. Array size, the 32 passes, the 8 loads per source iteration and `t += i` are as in MI.

## Compiled loop
loop() at 0x400c20 (results/MI_m1.loop.s): the unrolled body 0x400e5c-0x400f90 is 78 instructions per 4 source iterations: 32 `ldr w,[x,x,lsl #2]` (8 per source iteration, one per stream, each a separate 4-byte load), 32 `add` into the eight accumulator registers, 4 `add` for t0 += i, the index and pointer updates, `cmp`, `b.le`. Before it, each pass runs one peeled source iteration (0x400d00) and a trip-count switch with up to 3 more, and ends with `subs`, `b.ne`. No vector instruction, no `ldp`, no load removed: int_loads = 65,546 = 65,536 + 10 (prologue/epilogue and ROI code), simd_loads = 0.
The counted `bl loop` comes right after the two `__ioctl` calls (reset, start) and right before `bl m1_roi_end`, so it is inside the ROI. loop() only reads arr, so warm and cold do the same work. It tests what the description says: eight independent, cache-resident load streams, now scalar.

## Counters that matter
- **cycles** with **int_loads**: loads per cycle = 65,546 / cycles. The test worked when this sits at the load-port count (3) with nothing else limiting: measured 2.98 warm, about 3.0 after the ~5 mispredicts, and the same in the un-unrolled build once its extra mispredicts are taken out.
- **l1d_load_misses**: 0 warm in all runs ("all cache resident"); cold see below. l1d_store_misses 0, mem_order_violations 0, simd_loads 0 (scalar).
- Exact counts match results/MI_m1.loop.s: int_loads 65,546 = 65,536 `ldr w` + 6 `ldp` in loop's epilogue + 4 ROI; int_stores 9 = 6 `stp`/`str` in the prologue + 3 ROI; taken_branches 2,021 = 32 x 62 taken back-edges of the unrolled loop (63 trips; for zero = 0 the peel runs 4 source iterations straight through) + 31 outer `b.ne` + 1 entry `b.le` + 5 ROI.
- instructions (19.55 per source iteration) and branches confirm the compiled loop; cond_mispredicts 6 warm, 17 cold, no indirect or return mispredicts.
- Not available as a validated event: load-port busy cycles. 0xa6 (load-unit uops) is "approximate" in COUNTERS.md (counts replays), so it was not used.

## Expected vs measured
Medians of 5 runs per counter group (9 groups), CPU 7, branch predictor scrubbed before each run, no multiplexing. Per iteration = one source iteration (8 loads), 8,192 per ROI for every column. Original = results/MI.json (cold, re-measured the same day the same way; its 2,048 vector trips are 8,192 source iterations). The last column is a temporary build without the unroll (deleted with its results; measured with the earlier MI_m1 numbers).

| Metric | Original MI cold | Expected | Measured cold | Measured warm | No unroll (temp), cold / warm |
|---|---|---|---|---|---|
| Loop iterations per ROI | 8,192 (as 2,048 vector trips) | 8,192 | 8,192 | 8,192 | 8,192 |
| Instructions / iteration | 10.31 (84,468) | ~19.6 (~160,500) | 19.55 (160,182) | 19.55 (160,182) | 21.03 (172,244) |
| Branches / iteration | 0.263 (2,152) | ~0.27 (~2,250) | 0.271 (2,216) | 0.271 (2,216) | 1.005 (8,232) |
| Mispredicts / iteration | 0.0051 (42) | ~0.004 (1-32) | 0.0020 (16; runs 11-18) | 0.0006 (5; runs 5-6) | 0.0051 (42) / 0.0045 (37) |
| Cycles / iteration | 2.382 (19,510) | ~2.75 (~22.5K) | 2.745 (22,488) | 2.681 (21,959) | 2.791 (22,862) / 2.723 (22,305) |
| Integer loads (int_loads) per ROI | 5 (vector loads: simd_loads 8,224) | ~65,546 | 65,546 | 65,546 | - |
| Loads (int_loads) per cycle | - (16-byte vector loads) | ~2.9 (3.0 in the loop) | 2.91 | 2.98 | 2.87 / 2.94 |
| L1D load misses per ROI | 319 | 0-10 cold, 0 warm | 490 (316-580) | 0 (all runs) | 355 / 0 |
| IPC | 4.33 | ~7.1 | 7.12 | 7.29 | 7.53 / 7.72 |

Re-measured 2026-12-09 with a priming run, 9 counter groups and the scrub (results/REPEATABILITY.md, results/COUNTERS.md); previous medians (2026-12-08, unprimed): cold 395 L1D load misses (now 490), 22,553 cycles, 17 mispredicts; warm 21,989 cycles, 5 mispredicts. Only the cold L1D load misses moved beyond the REPEATABILITY.md tolerance (+24%); they vary from 316 to 580 between runs, one of the cold-only miss counts on freshly written data (REPEATABILITY.md finding 2), so read L1D numbers from warm runs. Cycles moved -0.3% cold, -0.1% warm. Before that (the agent's own measurement of the same build, also scrubbed): cold 22,398 cycles, 18 mispredicts, 382 L1D load misses; warm 21,961 cycles, 5 mispredicts.

- Load rate: 65,546 loads in 21,959 cycles warm = 2.98 per cycle; taking out ~70 cycles for the 5 mispredicts, 2.99. The un-unrolled build has 12K more instructions and one taken branch per 8 loads, yet runs at 2.94 warm, and 3.01 after its 37 mispredicts (~520 cycles; it mispredicts the 256-trip exit every pass, while the unrolled 63-trip exit is mostly learned). Two builds with different instruction counts and front-end load converge on 3.0 loads per cycle, so **the M1's three load ports are the limit**, as the test intends. The front end sustained IPC 7.7 in that build, so the unroll was not needed; it is kept as margin.
- Instructions and branches match the compiled code: 32 passes x (63 x 78 + peel and pass control) + prologue and ROI code; identical cold and warm.
- Cold vs warm: cold is 529 cycles (2.4%) slower, with 490 L1D load misses (316-580) and 11 more mispredicts after the scrub. The misses are a cold-run effect I could not explain: main() writes all 65 lines of arr just before the ROI, yet cold loads still miss (about 7-8 per line, since 0xbf counts every load that reaches a line still being fetched). A temporary build that opened the counters (m1roi_open, the perf_event_open syscalls) before the fill still had 304 cold misses, so those syscalls are not the cause; what is left between the fill and the loop is the reset and enable ioctls. STc_m1 and M_Dyn_m1 show the same cold-only misses. Warm has 0 in every run.
- Against the original: MI's vector loop moved 8 KB per pass with 16-byte loads (2.35 cycles per source iteration warm, SIMD-shuffle-bound, 0.43 load instructions per cycle); MI_m1 makes 4x as many load instructions (65,536 scalar) and runs at 2.68 cycles per source iteration, at the load-port limit instead of the SIMD limit.

## Verdict
**OK.**
OK criterion (the same as MI's, from "8 Streams of independent memory access, all cache resident."): (1) loop() inside the ROI loads every element of the 8 streams, with no load's address depending on another load; (2) all cache resident: <= 1% of loads miss L1D in warm runs; (3) the loads do not serialize: <= 4 cycles per source iteration of 8 loads (a dependent chain would take 8 x 3 = 24).
- (1) pass: 8 scalar `ldr w` per source iteration, addresses from the index registers only (results/MI_m1.loop.s); int_loads 65,546 = 65,536 + 10, simd_loads 0, inside the ROI.
- (2) pass: warm 0 misses in every run. Cold 490 (0.7% of loads; runs 316-580, at most 0.9%) on an array written just before the ROI: see the note.
- (3) pass: 2.75 cold, 2.68 warm cycles per source iteration; also 2.98 loads per cycle warm (2.91 cold), the M1's three load ports.

Unchanged (OK), also after the primed re-measurement. All three conditions pass. The cold-only misses below are a suite-wide effect of the measurement setup, documented once in results/REPEATABILITY.md, so they are not a caveat of this benchmark. MI_m1 makes eight scalar, independent, L1D-resident load streams and runs at 2.98 loads per cycle warm (about 3.0 after mispredicts), with or without the unroll. Note for a simulator builder: cold runs miss on ~490 loads (316-580) of the array main() wrote just before ROI_BEGIN() (a cold-only effect also seen in MD, STc_m1 and M_Dyn_m1, cause not determined, not the counter-open syscalls) and run 2.4% slower, so take the load rate from warm runs.
