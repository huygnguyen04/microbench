## Benchmark
M1 version of ML2_BW_st: L2 store bandwidth, "L2 resident linked list traversal -- B/W limited (stores)": an LFSR picks pseudo-random structs of a 1 MB array (8x the L1D, well inside the 12 MB L2) and stores one field of each, with no loads. Here eight interleaved LFSRs issue the stores, so the loop sends store misses faster than L2 can absorb them.

## Expected (written before measuring)
- Code (gcc -O3 static build of this source on the M1, temp folder deleted): arr is 65,536 x 16 B = 1 MB in .bss at 0x4b1ad0. One loop pass handles 8 structs, one per LFSR copy: per copy `sbfx`, `and` (0xB400), `eor ...,lsr #1` (the LFSR step), `ubfiz` (index x 16), `add`, `str` (p4 = LFSR state); plus `subs`, `b.ne`. 50 instructions, 8 stores, no loads, 1 branch per pass; scalar, all stores present. The same address generation, in the same order, as ML2_BW_ld_m1 and ML2_BW_ldst_m1.
- "Per iteration" below = per store (one struct), 32,768 per ROI (4,096 loop passes x 8), the same count and the same structs as the original actually ran (copy k starts where the original's LFSR stood after k x 4096 steps). Per store: 6.25 instructions, 0.125 branches, about 0 mispredicts (1-3 per ROI). Per ROI about 204,800 instructions in the loop plus about 40-50 for the call and counter start/stop; about 4,100 branches.
- arr is written by memset before ROI_BEGIN(), so its pages exist (the original took 63 write faults inside the cold ROI, one counted instruction each) and cold and warm should count the same instructions; the array starts in L2, the last ~128 KB in L1D, all dirty.
- L1D load misses per ROI: about 0-10 cold and warm. The loop has no loads and l1d_load_misses counts loads only, so it cannot see the store misses. The number of store misses is taken from ML2_BW_ld_m1, which touches the same structs in the same order (same L1D residency if stores allocate in L1D, which I assume): about 29.7K of 32,768 stores (about 91%), each needing a 128-byte fill from L2 and, since every line in L1D is dirty, about one 128-byte writeback: about 7.6 MB of L1D-L2 traffic per ROI.
- Core-only rate (the L1D-resident control, a temporary copy built with -DIDXMASK=0x0fff, the same code on a 64 KB window): 40 ALU ops plus `subs`, `b.ne` per pass is about 7 cycles at 6 integer ALUs; 8 stores at 2 per cycle is 4; 50 instructions at 8 per cycle is 6.3; the LFSR chain 4. So **about 7-8 cycles per pass, 0.9-1.0 cycles per store (29K-33K per ROI), IPC about 6-7**.
- 1 MB (the committed build): the core alone would miss in L1D about once per cycle, far more than L2 can take. Store misses are expected to overlap less well than load misses (they wait in the store queue, about 50-60 entries; MCS saw store misses overlap poorly), and each one moves twice the bytes (fill plus writeback). I expect **about 2-4 cycles per store (65K-130K per ROI), IPC about 1.6-3**, clearly slower than the control; the difference over the control, divided by the ~29.7K misses, is the L2 cost per store miss, and about 256 B x 29.7K / cycles the achieved L1D-L2 traffic (about 60-120 B per cycle counting both directions). The original ran 4.50 cycles per store on 1 MB and on 64 KB alike (LFSR-bound).
- Warm about the same as cold (only the last ~1,000 lines stay in L1D). 65 pages fit the L1 dTLB.
- Limit: L1D store-miss handling (fills and dirty writebacks to L2) on the committed build; integer ALU throughput on the control.

## Changes
New directory ML2_BW_st_m1, started as a copy of ML2_BW_st (unchanged, with its results). Differences, all in bench.c (comment at its top; desc.txt has the original line plus one M1 line; Makefile unchanged):
- Eight independent copies of the original LFSR (same taps and step), interleaved in one loop pass, instead of one. The single LFSR is a 4-cycle serial chain on the M1, which held the original to one store per 4.5 cycles, the same on 1 MB and on a 64 KB L1D-resident window, so L2 never mattered. Copy k starts at the state the original reaches after k x 4096 steps (0xACE1, 0xB6B4, 0xB9BC, 0x666C, 0x10AB, 0x9141, 0x9B29, 0x6488), so the eight copies together store to exactly the original's 32,768 structs, each once. Same footprint (1 MB), same store (`p4 = LFSR state`).
- `memset(arr, 0, sizeof arr)` in main() before ROI_BEGIN(), as in the ld and ldst versions: the pages exist before the ROI (the original took 63 write faults inside the cold ROI) and the array starts in L2.
- The loop counts stores directly: 4,096 passes x 8 = 32,768, the number the original actually ran (its `count` was incremented twice per pass).
- An `IDXMASK` macro (default 0xffff, a no-op folded into the `ubfiz`), so the L1D-resident control is the same source built with `-DIDXMASK=0x0fff`.
- The same address generation, setup and loop structure as ML2_BW_ld_m1 and ML2_BW_ldst_m1; only the access differs.

## Compiled loop
loop() at 0x400c20: 12-instruction prologue (8 seeds, base of arr, 0xB400, counter), then a 50-instruction pass at 0x400c50-0x400d14: 8 x (`sbfx`, `and`, `eor ...,lsr #1`, `ubfiz x,l,#4,#31`, `add`, `str w,[x,#12]`), `subs` (down-counter from 4,096), `b.ne`; scalar, all 8 stores per pass present, no loads. The control build differs only in `ubfiz ...,#4,#12`.
The counted `bl loop` comes right after the two `__ioctl` calls (reset, start) and right before `bl m1_roi_end`, so it is inside the ROI. loop() writes the same values every pass and never reads arr, so warm and cold do the same work. It tests what desc.txt says: independent stores over an L2-resident 1 MB array, now issued faster than L2 can absorb them.

## Counters that matter
- **cycles**, read against the L1D-resident control (same code, 64 KB window): the test works when the 1 MB build is clearly slower for the same instructions. Measured warm: 61,780 vs 40,031 cycles (1.885 vs 1.222 per store).
- **l1d_load_misses** is structurally blind here (3 per ROI, from code around the call): the loop has no loads and the counter counts loads only. The number of store misses is therefore taken from ML2_BW_ld_m1's one-load-per-struct variant, which touches the same structs in the same order: 29,647 lines per ROI (this assumes stores allocate in L1D, as loads do; not measured).
- instructions (6.25 per store) and branches (0.125) only confirm the loop ran as compiled; mispredicts are 1 per ROI.
- Not measured yet, by name only: L1D store misses (to count the misses directly instead of borrowing them from ML2_BW_ld_m1), L1D dirty-line writebacks and L2 accesses (the traffic this test is about), and store-queue-full stall cycles (to show the stores backing up). L1 dTLB misses (0xc1) would confirm that the 65 pages add no TLB cost.

## Expected vs measured
Medians of 5 runs per counter group, CPU 7 at 2.988 GHz, no multiplexing. Per iteration = per store (one struct), 32,768 per ROI for every column (original: one do-while body; M1 version: 1/8 of a loop pass). Original = results/ML2_BW_st.json (cold). The last column is a throwaway variant (temporary copy measured with measure_on_m1.sh, then deleted with its results, not committed).

| Metric | Original ML2_BW_st cold | Expected | Measured cold | Measured warm | L1D control (64 KB window) cold / warm |
|---|---|---|---|---|---|
| Loop iterations per ROI | 32,768 | 32,768 | 32,768 | 32,768 | 32,768 |
| Instructions / iteration | 8.0030 (262,243) | 6.25 (+40-50 per ROI) | 6.2512 (204,840) | 6.2512 (204,840) | 6.2512 / 6.2512 |
| Branches / iteration | 1.0002 (32,775) | 0.125 | 0.1252 (4,103) | 0.1252 (4,103) | 0.1252 |
| Mispredicts / iteration | 0.00003 (1) | ~0 (1-3 per ROI) | 0.00003 (1) | 0.00003 (1) | 1 / 1 per ROI |
| Cycles / iteration | 4.67 (153,142) | 2-4 (control 0.9-1.0) | 1.895 (62,100) | 1.885 (61,780) | 1.238 (40,555) / 1.222 (40,031) |
| L1D load misses per ROI | 3 | 0-10 (no loads) | 3 | 3 | 0 / 0 |
| IPC | 1.71 | 1.6-3 (control 6-7) | 3.30 | 3.32 | 5.05 / 5.12 |

- Instructions and branches match the compiled code exactly: 50 x 4,096 = 204,800 plus 40 for the prologue, call and counter start/stop, identical cold and warm in every run (the original's 63 cold page-fault instructions are gone with the memset).
- The result, warm: 61,780 cycles on 1 MB vs 40,031 on the L1D-resident window for the same instructions: **21.7K cycles (54%) more, about 0.73 cycles per store miss** (29,647 misses, borrowed from ML2_BW_ld_m1). That is one line filled every 2.08 cycles, **61.4 B per cycle of fills from L2 (about 184 GB/s), and, if every fill evicts a dirty line (every line in L1D has been stored to), as many bytes written back: about 123 B per cycle of L1D-L2 traffic in both directions together**. The fill rate is the same ceiling ML2_BW_ld_m1's one-load-per-struct variant hits (one line per 2.01 cycles), so store misses here are limited by the same line-fill rate as load misses, and the writebacks do not visibly slow the fills.
- The original never showed this: 4.50 cycles per store on 1 MB and on 64 KB alike; this version is 2.4x faster per store on 1 MB and its cycles depend on the footprint.
- Cycles vs my range: 1.885 per store, below my 2-4 (store misses overlap better than I assumed from MCS). The control is slower than my estimate (1.22 vs 0.9-1.0 cycles per store, IPC 5.1; about 9.8 cycles per pass for 42 integer ops and 8 stores; cause not determined, the original also paid about 0.5 cycles per store beyond its LFSR chain).
- Cold vs warm: identical instructions, cycles 0.5% higher cold; the memset leaves arr in L2, so a cold ROI already exercises L2.

## Verdict
OK WITH NOTES. With eight interleaved LFSRs the stores now outrun L2: 1.885 cycles per store on the 1 MB array vs 1.222 for the same code on an L1D-resident window, one line filled from L2 every 2.08 cycles (61 B per cycle of fills, about 123 B per cycle with the writebacks), the same line-fill ceiling the load version reaches. Notes: none of our five counters sees the store misses or the writebacks; their number is taken from ML2_BW_ld_m1 (same addresses, same order) and assumes write-allocate.
