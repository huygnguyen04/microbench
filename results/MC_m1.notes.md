## Benchmark
Memory conflict misses (M1 version of MC): 16 float streams whose bases are a multiple of the 16 KB L1D way size apart, read round-robin, so 16 lines compete for each 8-way L1D set ("Conflict Misses (tune to your cache arch. by adding more streams)").

## Expected (written before measuring)
- Layout (nm of a build of this source with the same flags on the M1, temp folder deleted): arr16..arr1 at 0x4bc000 + k x 32 KB, each aligned to 16 KB, so every array starts at page offset 0. ind = i & 127 touches the first 512 B of each array = 4 lines of 128 B in sets 0-3. All 16 streams map to those same 4 sets: 16 distinct physical lines per set (the arrays are written before ROI_BEGIN(), so each has real pages), twice the 8 ways.
- Loop iterations per ROI: 8192 (i = 0..8191), each loading arr1[ind]..arr16[ind]; the 128-float window is swept 64 times, so each of the 64 lines is used for 32 consecutive iterations per sweep. "Per iteration" = one execution of the loop body (16 loads). 131,072 loads per ROI.
- Compiled loop (objdump of the same build on the M1, before measuring): `and`, `add`, 16 `ldr s,[xN, w0, sxtw #2]` (one base register per array), 16 `fadd` into 16 separate accumulators, `cmp`, `b.ne` = 36 instructions, 1 branch per iteration; scalar, no unrolling. So about 294,912 + ~50 = ~294,960 instructions and ~8,197 branches per ROI.
- Mispredicts: about 0 per iteration, 1-3 per ROI (loop exit).
- Cycles if every load hit (what the control variant should show): 16 loads at 3 per cycle = 5.3 cycles per iteration; 36 instructions at 8 per cycle = 4.5; 16 fadds at 4 per cycle = 4; each accumulator chain is one 3-cycle fadd per iteration. So about 5.3-6 cycles per iteration, 44-49K per ROI, IPC about 6-7.
- L1D load misses for the whole ROI: with 16 lines per set and true LRU every load would miss (131,072). Firestorm's replacement is not true LRU (MC's 9-over-8 gave only 14.5%), and loads to a line that is already being filled may or may not be counted again, so I expect a large fraction but not all: roughly 50,000-131,000 cold and the same warm (a steady-state effect of every sweep; no page faults land in the ROI because main() writes every array first). The control (same loop, streams spread so no set holds more than 4 lines) should show about 0-100.
- Cycles with the conflict: each miss is an L2 hit (~16-18 cycles). The loads are independent of one another and of the short fadd chains, so out-of-order execution overlaps them, and the limit becomes how many L1D misses can be outstanding and how fast L2 refills lines. Guess: 15-40 cycles per iteration (120K-330K per ROI), 3-7x the control, IPC about 1-2.5.
- Limit: L1D conflict misses refilled from L2 (miss handling throughput), not the fadd latency (MC's limit) or branches. Cold and warm should be about the same, with the same instruction count.

## Changes
All relative to the original MC (MC itself and its results are unchanged):
1. Every array is written (memset to 0) in main() before ROI_BEGIN(). MC never wrote its arrays, so Linux mapped them to the one shared zero page and the nine streams were the same physical lines (MC: 1 L1D load miss per ROI). The loaded values stay 0, as in MC, and no first-touch page fault lands in the ROI any more (MC cold counted 8 extra instructions for them).
2. 16 streams (arr1..arr16) instead of 9, as desc.txt invites ("tune ... by adding more streams"): 16 lines per set is 2x the 8 ways. MC's own real-pages copy showed that 9 streams over 8 ways miss only ~14.5% of the time under Firestorm's replacement policy. MC's unused `arr` is dropped.
3. Each array is aligned to 16 KB (the way size), so every stream's 512-byte window covers L1D sets 0-3 exactly, whatever order the linker uses. The spacing stays 32 KB (8192 floats), as in MC; MC relied on its .bss layout (sets 53-57, 5 lines per window).
4. One float accumulator per stream instead of MC's single serial sum. MC's chain of 9 dependent fadds (27 cycles per iteration) was the limit and hid the L2 latency of every miss; with 16 independent chains (one 3-cycle fadd each per iteration) the loads are the limit, so misses show in cycles. Still scalar float loads and fadds, no vectorization (checked in the disassembly; no flag needed).
5. The measured function is named `loop` (MC: `loop3`), so run_m1.sh disassembles it into results/MC_m1.loop.s (for MC that file held only the call list).
Unchanged: ASIZE 8192, STEP 128, the loop shape (i = 0..8191, ind = i & 127, one load per stream per iteration), build flags.

## Compiled loop
results/MC_m1.loop.s, loop at 0x400d20: 16 `adrp`/`add` pairs set up one base register per array outside the loop; the loop body (0x400de4-0x400e70) is `and w0,w1,#0x7f`, `add w1`, 16 `ldr s,[xN, w0, sxtw #2]` (arr1..arr16), 16 `fadd` into 16 different accumulators, `cmp w1,#8192`, `b.ne` = 36 instructions, 1 branch; scalar, not unrolled, all 131,072 loads present. After the loop, 15 fadds sum the accumulators.
In the calls of main(), the 16 memset calls (through the PLT, before `_setjmp`) come first, then `_setjmp`, `__ioctl`, `__ioctl` (reset, start), `bl loop`, `m1_roi_end`: the counted work is inside the ROI and the array writes are outside it. loop only reads, so warm and cold measure the same input. It does what desc.txt describes: same-set streams, read round-robin, now 16 per set on real pages.

## Counters that matter
- **l1d_load_misses** is the direct one: the test works when a large fraction of the 131,072 loads miss. Measured 83,998 cold, 83,931 warm (64%), versus 0-119 for the same loop with the streams spread over different sets (control below).
- **cycles** shows what the misses cost: 14.7 cycles per iteration versus 6.6 for the spread control and 7.8 for 8 streams per set (identical instructions in all three). instructions (36 per iteration) and branches (1) only confirm the loop ran as compiled; mispredicts are 1 cold, 6 warm (all conditional).
- Exact counts match results/MC_m1.loop.s: **simd_loads** = 131,072 = 16 `ldr s` x 8,192, cold and warm; int_loads 4 and int_stores 3 are the ROI code alone (loop has no integer memory instructions); taken_branches 8,196 = 8,191 taken `b.ne` + 5 in the ROI code; simd_stores 1 is main's store of loop's float result before `m1_roi_end` (seen in MC's main, built the same way).
- l1d_writebacks 35 cold, 11 warm, and l1d_store_misses 0: the misses evict clean lines (the loop only reads), so no L1D writeback traffic adds to the L2 refills. data_table_walks 0 (the memset maps every page before the ROI; MC had 55 cold).
- Not measured, by name only: L2 load hits (to confirm the misses are served by L2), L1D replacement/eviction counts, outstanding-L1D-miss (MSHR full) stall cycles, and L1D bank-conflict counts (see the 8-per-set control below).

## Expected vs measured
Medians of 5 runs per counter group (9 groups), CPU 7 at 2.988 GHz, branch predictor scrubbed before each run, no multiplexing. Per iteration = one execution of the loop body (MC: 9 loads and a serial 9-fadd chain; MC_m1: 16 loads into 16 accumulators), 8,192 iterations per ROI in both. Warm = one uncounted pass of the ROI first. MC column from results/MC.json (cold, same date and method).

| Metric | Original MC cold | Expected | Measured cold | Measured warm |
|---|---|---|---|---|
| Loop iterations per ROI | 8,192 | 8,192 | 8,192 | 8,192 |
| Instructions / iteration | 22.01 (180,280) | 36 (~294,960) | 36.01 (295,004) | 36.01 (295,004) |
| Branches / iteration | 1.0009 (8,199) | 1 | 1.0009 (8,199) | 1.0009 (8,199) |
| Mispredicts / iteration | 0.0001 (1) | ~0 (1-3 per ROI) | 0.0001 (1; runs 1-3) | 0.0007 (6; runs 6-8) |
| Cycles / iteration | 27.14 (222,305) | 15-40 with conflicts (5.3-6 if all hit) | 14.75 (120,830) | 14.70 (120,433) |
| L1D load misses per ROI | 1 (of 73,728 loads) | ~50,000-131,000 | 83,998 (64% of 131,072) | 83,931 (64%) |
| SIMD loads (simd_loads) per ROI | 73,728 | 131,072 | 131,072 | 131,072 |
| L1D writebacks (64 B halves) per ROI | 15 | - | 35 | 11 |
| IPC | 0.81 | ~1-2.5 | 2.44 | 2.45 |

Re-measured 2026-12-08 with 9 counter groups and the scrub (results/COUNTERS.md); previous medians: cold 120,587 cycles, 4 mispredicts; warm 120,783 cycles, 2 mispredicts (unscrubbed). Cycles and misses moved by less than 0.3%; the mispredicts (4 -> 1 cold, 2 -> 6 warm) follow the scrub.

- Instructions match the compiled loop: 36 x 8,192 = 294,912, plus 92 for the call, the accumulator setup and final sum, and the counter start/stop. Cold and warm count the same 295,004 in every run (no page faults in the ROI, unlike MC). Cold and warm are otherwise the same too (cycles 120.5-121.6K cold, 120.2-121.0K warm; misses 83.75-84.08K both): the conflict repeats on every sweep, it is not a cold effect.
- The conflict is real: 64% of loads miss, on the low side of my range. With 16 lines per set, true LRU would miss every time; Firestorm's replacement keeps about a third of them hitting, and further loads to a line whose refill is already under way may not be counted again (not determined).
- The conflict is what costs. Throwaway variants (MC_m1_tmp*, measured with measure_on_m1.sh, deleted with their results before committing). Each changes only the arrays' declarations (size and alignment, checked with nm), so the loop's machine code is identical (same instruction mix, 295,004 instructions in every run):

  | Variant (only change) | Lines per set | L1D load misses cold (warm) | Cycles / ROI cold (warm) | Cycles / iteration |
  |---|---|---|---|---|
  | spread: arrays 32 KB + 128 B apart, each stream one set further | <= 4 | 119 (0) | 54,177 (53,949) | 6.61 |
  | two groups of 8 in sets 55-58 and 59-62 | 8 | 729 (87) | 64,100 (63,494) | 7.82 |
  | groups of 9 and 7 | 9 | 14,813 | 69,323 | 8.46 |
  | groups of 12 and 4 | 12 | 47,322 | 88,274 | 10.78 |
  | MC_m1 as committed (re-measured 2026-12-08) | 16 | 83,998 (83,931) | 120,830 (120,433) | 14.75 |

  So 8 lines per set fit in the 8 ways (almost no misses), and misses and cycles rise together from the ninth stream on: 20% of the group's loads miss at 9 per set (MC's real-pages copy: 14.5% with the arrays in sets 53-57), 48% at 12, 64% at 16. From 8 to 16 lines per set, cycles grow by 56.7K for 83.3K more misses, about 0.7 cycles per miss: each miss is an L2 hit (~16-18 cycles), but the loads are independent, so many misses overlap. The spread control runs at 6.6 cycles per iteration, a little above my 5.3-6 all-hit estimate. The 8-per-set variant is 1.2 cycles per iteration slower than the spread one with almost no misses; why is not determined (a guess, not measured: L1D bank conflicts between loads that share all their low 14 address bits). Counting from the 8-per-set control, the misses cost MC_m1 about 6.9 of its 14.7 cycles per iteration; counting from the spread control, 8.1.
- Compared with MC: MC took 27.1 cycles per iteration for 9 loads with no misses (the fadd chain); MC_m1 takes 14.7 for 16 loads, 10.3 of which miss. MC's real-pages copy had ~10.7K misses that cost nothing in cycles (27.02 per iteration either way), because each miss overlapped the 27-cycle chain; here the same kind of miss costs about 0.7 cycles, because nothing else hides it.
- Compared with MCS (the store version, 9 streams 32 KB apart): there one stream over the 8 ways added 11.7 cycles per iteration (16.7 vs 5.0), here going from 8 to 9 lines per set adds only 0.64. MCS now counts its store misses (l1d_store_misses 10,724 warm, 1.31 per iteration), so a store miss there costs about 8.9 cycles, against about 0.37 per load miss in the 9-per-set variant here ((69,323 - 64,100) / (14,813 - 729)). Store misses are much more expensive than load misses on Firestorm in this pattern; the reason below is an inference: a store that misses must get its line (and the victim, now dirty, must be written back) before it can leave the in-order store queue, so once the queue fills the loop waits for each miss; a load miss only holds its own result, and out-of-order execution keeps issuing the independent loads behind it. That is why MCS showed conflicts in cycles with 9 streams, while loads need about 2x the ways (and no serial chain) to show them clearly.

## Verdict
**OK.**
OK criterion (the same as MC's, from "Conflict Misses (tune to your cache arch. by adding more streams)"; the 10% thresholds are an assumption of "clearly present"): (1) loop() inside the ROI reads more distinct same-set lines than the L1D's 8 ways, on real memory; (2) >= 10% of the loads miss L1D in warm runs; (3) warm cycles per iteration >= 10% above the same code without the conflict.
- (1) pass: 16 streams aligned to 16 KB, all in sets 0-3, arrays written before the ROI (results/MC_m1.loop.s, simd_loads 131,072 inside the ROI, data_table_walks 0).
- (2) pass: 64.1% cold (83,998), 64.0% warm (83,931).
- (3) pass: 14.75 cold, 14.70 warm cycles per iteration, versus 6.61 for the spread control and 7.82 with 8 lines per set (identical machine code).

Unchanged by the re-measurement with 9 counter groups and the scrub; all three conditions pass. MC_m1 stresses the L1D sets as desc.txt intends: with 16 same-set streams on real pages, 64% of the 131,072 loads miss (83,998 cold, 83,931 warm, versus 1 for MC; simd_loads confirms all 131,072 loads run) and the loop takes 14.7 cycles per iteration versus 6.6-7.8 for the identical machine code with the streams fitted into the ways, so the conflict misses show in both l1d_load_misses and cycles.
