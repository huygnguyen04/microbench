## Benchmark
M1 version of MIM2: memory-level parallelism with load coalescing, eight independent load streams that miss L1D and are served by L2, two of which are pairs of loads to the same 128-byte line (`+4*STEP` and `+4*STEP+1`, `+6*STEP` and `+6*STEP+1`), so each iteration issues 8 loads to 6 lines ("8 Streams independent Memory Access -- 2 coalescing ops per iteration"); the matched sibling of MIM_m1.

## Expected (written before measuring)
- Source: same as MIM_m1 except the load offsets. arr is 327,680 ints (1.25 MB, 128-byte aligned), memset to 0 before ROI_BEGIN(), so all its pages are real. 32 passes x 256 inner iterations = 8,192 iterations per ROI, 8 loads each = 65,536 loads, to streams 0,1,2,3,4,4(+1 int),6,6(+1 int) at 160 ints (640 B, 5 lines) spacing, step 1,280 ints (5 KB).
- Lines: each stream stays in one line for all 32 passes (offset 4 iter bytes in an aligned line). The pairs are 4 B apart: in the same line in passes 0-30, split in pass 31 (offsets 124 and 128), as MIM2 split them in its pass 11. So 6 distinct lines per iteration (8 in pass 31): 1,536 lines = 192 KB per pass, more than the 128 KB L1D. They fall in 96 of the 128 sets, 16 lines in each (offsets 0,5,10,15,20,30 lines are distinct mod 8, and the 40-line step reaches every 8th set; checked with a script), the same per-set pressure as MIM_m1, so nearly every line access misses L1D and is served by L2.
- Compiled loop (gcc -S on the M1 before measuring, temp folder deleted): the same 20-instruction inner loop as MIM_m1 (8 `ldr w`, 8 serial `add w0`, index add, pointer add, `cmp`, `ble`), only the precomputed offsets differ (641 and 961 ints instead of 800 and 1120); the pair loads are separate `ldr`, not an `ldp`, so coalescing is left to the hardware as desc.txt intends. 27 setup and control instructions per pass.
- "Per iteration" = one inner iteration (8 loads), 8,192 per ROI.
- Instructions: 20 per iteration, about 164,800 per ROI (20.1 per iteration), identical to MIM_m1.
- Branches: 1 per iteration, about 8,232 per ROI.
- Mispredicts: about 0 per iteration, 1-33 per ROI (the 256-trip inner exit, learned or not).
- L1D load misses per ROI: l1d_load_misses counts load instructions, and MIM2's real-pages copy showed both loads of a pair counting (98.6% of loads), so about 64,500 (98-99% of 65,536), cold and warm alike: the counter will not show the coalescing.
- Cycles: the coalescing should show here. MIM2's real-pages copy ran 6 lines per iteration at 12.5 cycles vs 16.0 for 8 lines (about 2 cycles per L2 line), so about 12.5 cycles per iteration (a bit more in pass 31): about 8,192 x 12.5 = 102K cycles per ROI, cold and warm alike, and about 6/8 = 0.75-0.8 of MIM_m1's cycles. Still above the 8-cycle add chain.
- IPC about 20 / 12.5 = 1.6.
- Limit: L1D miss handling (outstanding misses or the L2-to-L1D line fill rate), counted in lines, not loads; not the add chain, branches or set conflicts.

## Changes
New directory MIM2_m1, copied from MIM2; MIM2 and its results are unchanged. It was designed together with MIM_m1 and differs from it only in MIM2's load offsets. Differences from MIM2, and why:
- arr is written (`memset(arr, 0, sizeof arr)`, plus `#include <string.h>`) in main() before ROI_BEGIN(). MIM2 never writes arr, so 15 of its 16 pages were the kernel's shared zero page and the ROI made 144 L1D misses cold, 0 warm (results/MIM2.notes.md). The loaded values stay 0, as in MIM2.
- Stream spacing 160 ints (640 B, 5 lines) instead of 128 ints (512 B, 4 lines), through the existing STEP macro (`arr[i+j*STEP]`, the pairs `arr[i+4*STEP+1]` and `arr[i+6*STEP+1]`, inner step `8*STEP` = 1,280 ints instead of 1,024), as in MIM_m1. MIM2's 4-line spacing put 16 lines in each used 8-way set (set conflicts, while desc.txt describes independent streams like MIM's).
- ASIZE 327,680 ints (1.25 MB, 81 pages of 16 KB) instead of 65,536, as in MIM_m1, so the lines touched per pass (1,536 = 192 KB) exceed the 128 KB L1D and are served by L2. They fill 96 of the 128 sets, 16 lines each, the same per-set pressure as MIM_m1 (the 6 used stream offsets are distinct mod 8 sets and the 5 KB step reaches every 8th set; the 2 unused streams leave the other 32 sets empty). The inner loop runs 256 times per pass instead of 64 (8,192 iterations per ROI instead of 2,048); ITERS (32) and the 8 loads per iteration are unchanged.
- arr is `__attribute__((aligned(128)))` (placed at 0x4b1b80), so the set mapping does not depend on the linker. The coalescing pairs stay exactly as in MIM2: two loads 4 B apart, in the same 128-byte line in 31 of the 32 passes, split in one pass (iter 31 here, at line offsets 124 and 128; iter 11 in MIM2, whose arr started 80 B into a line). With 32 passes of 4 B over a 128-byte line, one pass always splits, whatever the alignment.
- Comment at the top of bench.c and a line appended to desc.txt saying this is the M1 version and why.

## Compiled loop
loop() at 0x400c20 (results/MIM2_m1.loop.s): byte for byte MIM_m1's code except two setup constants (`add w17,w0,#0x281` and `add w14,w0,#0x3c1`: offsets 641 and 961 ints instead of 800 and 1120). Inner loop 0x400cb0-0x400cfc: 8 `ldr w`, 8 serial `add w0`, index add, pointer add (5,120 B), `cmp`, `b.le` = 20 instructions, 1 branch; the pair loads are separate `ldr`, not an `ldp`, so coalescing is left to the hardware as desc.txt intends. 27 setup and control instructions per pass.
In main() the memset (`.plt+0x30`) comes before `_setjmp` and the two `__ioctl` calls (reset, start); `bl loop` comes right after them and right before `m1_roi_end`, so the loop is inside the ROI and the setup outside. loop() only reads arr, so warm and cold measure the same input.

## Counters that matter
- **cycles** show the coalescing: with every line access missing L1D, the cost follows the number of distinct lines fetched from L2, about 2 cycles per line. MIM2_m1 fetches 49,664 lines per ROI (6 per iteration, 8 in the split pass) against MIM_m1's 65,536 (0.758 as many), so its cycles should be about 0.76 of MIM_m1's for the same loads and instructions: measured 0.769.
- **l1d_load_misses** shows the test is happening (one miss per load, 65,536 per ROI; in MIM2 it was 136 cold, 0 warm), but it counts load instructions, so both loads of a pair count and it cannot show the coalescing itself (COUNTERS.md: a load to a line still being fetched counts again). instructions and branches are identical to MIM_m1's (164,755 and 8,232), which makes the cycle comparison direct.
- Exact counts match results/MIM2_m1.loop.s (identical to MIM_m1's): int_loads 65,543 = 65,536 separate `ldr w` (no `ldp` for the pairs) + 3 epilogue + 4 ROI; taken_branches 8,196 = 32 x 255 + 31 + 5. No new counter counts line fills (0xd3-like L1D fill events were not validated), so the 6-vs-8-line difference is still read from cycles. data_table_walks 0; l1d_writebacks 415 cold, 71 warm (as in MIM_m1, small).
- L1 dTLB misses (0xc1), measured once outside measure_on_m1.sh (5 runs each, cold and warm, CPU 7 under the m1lab lock, temp folder on the M1 deleted): 280-315 per ROI cold, 8-39 warm: no TLB cost.
- Not measured, by name only: L1D line fills or L2 data accesses (would show 6 vs 8 lines per iteration directly), L1D outstanding-miss occupancy (the memory-level parallelism itself), L1D prefetch requests.

## Expected vs measured
Medians of 5 runs per counter group (9 groups), CPU 7 at 2.988 GHz, branch predictor scrubbed before each run, no multiplexing. Per iteration = one inner iteration (8 loads). The ROI of MIM2_m1 has 8,192 iterations, MIM2's 2,048, so compare per iteration. Warm = one uncounted pass of the ROI first. The first column is the original MIM2, cold, from results/MIM2.json (zero page); the last column is MIM_m1 warm, the matched sibling with 8 distinct lines (both re-measured the same day the same way).

| Metric | Original MIM2 cold | Expected | Measured cold | Measured warm | MIM_m1 warm (8 lines) |
|---|---|---|---|---|---|
| Loop iterations per ROI | 2,048 | 8,192 | 8,192 | 8,192 | 8,192 |
| Instructions / iteration | 19.50 (39,942) | 20.1 (~164,800 per ROI) | 20.11 (164,755) | 20.11 (164,755) | 20.11 (164,755) |
| Branches / iteration | 1.020 (2,088) | 1.005 (~8,232) | 1.005 (8,232) | 1.005 (8,232) | 1.005 (8,232) |
| Mispredicts / iteration | 0.005 (11) | ~0 (1-33 per ROI) | 0.005 (40; 37-42) | 0.004 (35; 34-35) | 0.004 (35) |
| Cycles / iteration | 9.10 (18,632) | ~12.5 (~102K per ROI) | 12.57 (102,998) | 12.31 (100,873) | 16.02 (131,224) |
| L1D load misses per ROI | 136 | ~64,500 (98-99% of 65,536) | 65,475 (99.9%) | 65,532 (100%) | 65,541 |
| Integer loads (int_loads) per ROI | 16,391 | ~65,550 | 65,543 | 65,543 | 65,543 |
| IPC | 2.14 | ~1.6 | 1.60 | 1.63 | 1.26 |

Re-measured 2026-12-08 with 9 counter groups and the scrub (results/COUNTERS.md); previous medians: cold 101,229 cycles, 33 mispredicts; warm 100,855 cycles, 33 mispredicts (unscrubbed). Cold cycles +1.7% and mispredicts 33 -> 40 cold (+21%), 33 -> 35 warm (+6%): the scrub (MIM_m1, also scrubbed, shows 35-38 too); the cold runs also fell over the set (104,526 down to 102,031), see below. Warm cycles moved by 0.02%.

- Instructions and branches match the compiled loop exactly (8,192 x 20 + 32 x 27 + 51 = 164,755; 8,192 + 32 + 8 branches), identical to MIM_m1 and identical cold and warm (the memset takes the page faults before the ROI).
- Every load misses L1D (65,467-65,539 of 65,536 over the runs), cold and warm, with both loads of each pair counted, as in MIM2's real-pages copy. The 1,536 lines per pass sit 16 per set in 96 sets, so these are capacity misses served by L2 (inferred from the 1.25 MB array), not set conflicts.
- Coalescing: 12.31 cycles per iteration warm vs MIM_m1's 16.02 for the same 8 loads and the same instructions, a ratio of 0.769 (cold 0.782), close to the line ratio 49,664 / 65,536 = 0.758. Per distinct line: 2.03 cycles here vs 2.00 in MIM_m1. So the second load of each pair costs no extra L2 fill: it merges with the first one's outstanding miss, even though l1d_load_misses counts it. MIM2's real-pages copy showed the same ratio (12.45 vs 16.0).
- Memory-level parallelism: 49,664 line misses x ~17 cycles / 100,873 cycles = about 8.4 line misses in flight on average, the same as MIM_m1 (8.5): the limit is the L1D miss handling (outstanding line misses or about 2 cycles per 128-byte fill), counted in lines, not loads; not the 8-cycle add chain.
- Cold vs warm: cold is 2.1% slower (102,998 vs 100,873 cycles) with the same misses (the steady state of every pass). The cold runs fell steadily over the set, 104,526, 103,501, 102,998, 102,242, 102,031 (the first unscrubbed set was flat at 101,063-101,800; MIM_m1's first unscrubbed cold set fell the same way); cause not determined, and the warm runs are flat (100,835-100,905).
- Mispredicts: 35-40 per ROI (33 unscrubbed), all conditional: the 32 exits of the 256-trip inner loop plus a few, not learned (about 0.5% of the ROI).

## Verdict
**OK.**
OK criterion (the same as MIM2's, from "8 Streams independent Memory Access -- 2 coalescing ops per iteration"): (1) loop() inside the ROI makes 8 independent loads per iteration, two pairs of them to the same 128-byte line as separate loads; (2) >= 80% of loads miss L1D in warm runs; (3) the coalescing shows: cycles per iteration 0.70-0.85 of the same loop with 8 distinct lines (MIM_m1).
- (1) pass: 8 separate `ldr w`, offsets 641 and 961 ints next to 640 and 960 (results/MIM2_m1.loop.s; int_loads 65,543), inside the ROI.
- (2) pass: 99.9% cold (65,475), 100% warm (65,532).
- (3) pass: 0.782 cold (102,998 / 131,666), 0.769 warm (100,873 / 131,224).

Unchanged by the re-measurement with 9 counter groups and the scrub; all three conditions pass. With arr written before the ROI and the same spacing and size as MIM_m1, every load misses L1D (16 lines per used set, no set conflicts) and is served by L2, and the two coalescing pairs show up as intended: 12.3 cycles per iteration vs 16.0 for MIM_m1's 8 distinct lines, a ratio (0.77) that matches 6 vs 8 lines per iteration (0.76), at the same 2.0 cycles per line fill. The coalescing is visible in cycles only; l1d_load_misses counts both loads of each pair.
