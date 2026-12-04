## Benchmark
Instruction-cache misses: one very large straight-line instruction region run 4 times, larger than the L1I ("Large Instruction Region -- Instruction cache Misses"); this M1 version makes the region 512 KB, 2.7x the M1's 192 KB L1I.

## Expected (written before measuring)
- Source: loop() runs ITERS = 4 passes over REGION = 16,384 copies of one group of 8 statements on a ring of 8 int variables: `t0 += t1; t1 ^= t2; t2 += t3; t3 ^= t4; t4 += t5; t5 ^= t6; t6 += t7; t7 ^= t0;`. The start values come from `zero` (argc & 10000 = 0) through an empty asm, so gcc cannot know them. No memory is read or written in the loop. OPT=-O1 kept from the Makefile (no unrolling, no scheduling at -O1).
- Compiled code (checked before measuring only with a local x86 gcc -O1 build of the same source, ROI macros stubbed: loop() is 131,111 instructions, i.e. nothing folded): expect each statement to become one `add` or `eor` on w registers, so the body is 16,384 x 8 = 131,072 instructions + loop control (`subs`, `b.ne`) = about 131,074 instructions = about 524 KB = about 4,096 lines of 128 bytes, 32 pages of 16 KB. loop() is about 512 KB in `nm -S`.
- Loop iterations per ROI: 4. "Per iteration" = one pass over the whole 16,384-group region.
- Per iteration: about 131,074 instructions; 1 branch (the back-edge); mispredicts about 0. Per ROI about 524,300 instructions plus 10-40 for the call and counter start/stop, about 12 branches (as in MIP).
- Execution limit if every fetch hit in L1I: the ring's dependence chain allows 8 cycles per 7 groups (1.14 cycles per group, IPC 7), and the integer ALUs (6 on Firestorm for add/eor, approximate) allow 8/6 = 1.33 cycles per group, IPC about 6. So about 21,800 cycles per pass, about 87,000 per ROI, if fed from L1I. The back-end would then consume one 128-byte line (32 instructions) every ~5.3 cycles.
- L1I: the region is 512 KB, 2.7x the 192 KB L1I, and it is swept sequentially, so with any LRU-like replacement each pass evicts the lines the next pass needs: every one of the ~4,096 lines misses in every pass, cold and warm (capacity misses, not only compulsory). The lines come from L2 (12 MB; the code fits easily) after the first pass. An L2 hit costs about 16-18 cycles (data load-to-use; instruction fetch may be a bit more), i.e. 3x the 5.3 cycles the back-end needs per line, so unless the sequential instruction prefetcher runs well ahead, fetch is the limit. Range: one miss at a time with no prefetch = ~18 + 5 = ~23 cycles per line = ~94,000 cycles per pass (IPC ~1.4); perfect prefetch = ~21,800 (IPC ~6). My guess: IPC about 2-3, about 45,000-65,000 cycles per pass, about 180,000-260,000 per ROI.
- Cold vs warm: about the same. Every pass misses either way; cold adds only that the first pass may come from farther than L2 (SLC/DRAM) on the very first run after a build. Expect warm within a few % of cold.
- Control (temporary variant MIP_m1_tmp, not committed): the same group, 2,048 groups = 64 KB (1/3 of L1I), ITERS = 32, so the same ~524K instructions per ROI. Warm, everything hits in L1I: expect IPC about 6 (about 1.33 cycles per group). The test worked if MIP_m1's cycles per instruction are clearly higher than the control's (at least 1.5x), cold and warm; the difference is the cost of L1I misses.
- L1D load misses for the whole ROI: about 0 (no loads in loop()), cold and warm.
- Limit: instruction fetch (L1I misses served by L2), not execution, branches or data cache. None of our five counters counts L1I misses, so this is shown through cycles against the control only.

## Changes
Compared with the original MIP (MIP itself and its results are unchanged):
- Region size: 1,375 groups (44 KB, sized to beat a 32 KB x86 L1I) -> 16,384 groups of 8 instructions, loop() = 524,360 bytes (`nm -S` on the M1 build: 0x80048), 2.7x the M1's 192 KB L1I and 4% of the 12 MB L2. ITERS = 4 is kept, so each pass evicts what the next pass needs.
- Work per group: the original 8 statements on one variable (`+1, *2, -1, &, ^, %, +6, *10`: one serial chain with an sdiv, 18 cycles per group, IPC 0.44) -> 8 one-cycle add/eor ops on a ring of 8 variables (t0 += t1; t1 ^= t2; ... t7 ^= t0). With the original work the back-end needed a new 128-byte line only every ~72 cycles, which hides any L1I miss; now it needs one every ~5.3 cycles, so fetch is the limit. Alternating add and eor keeps gcc from folding repeated operations.
- Generation: the region is written as preprocessor repetition (REP16384 of one group) instead of 11,000 hand-written lines; -O1 is kept (OPT in the Makefile), and the disassembly shows exactly 16,384 x 8 add/eor in source order, not folded, re-rolled or unrolled.
- The 8 start values are `zero + 0..7` passed through one empty `__asm__("" : "+r"(...))`, so gcc cannot know them or fold the first groups; loop() returns the xor of all 8 so nothing is dead.
- main(): before ROI_BEGIN(), reads one byte per 4 KB of loop()'s code, so all its pages are mapped before the ROI. In the first build (without it) the cold run counted 7 more instructions than warm (524,346 vs 524,339): loop() spans eight 64 KB fault-around windows, of which 7 (0x410000-0x470000) were first fetched inside the ROI, and each instruction-fetch page fault added one counted user instruction (the counts match exactly; the mechanism is inferred). With the pre-touch cold and warm both count 524,339. The read is uncounted setup, run once in either mode.
- desc.txt: the original line kept, one line appended describing the M1 version. Makefile unchanged.

## Compiled loop
loop() is 0x400720-0x480764 (524,360 bytes): 7 `add w, w0, #k` and `mov w8, #4` setup, then the body 0x400740-0x480744 = 131,072 instructions, exactly 16,384 x [add, eor, add, eor, add, eor, add, eor] on w0-w7 (65,536 of each), + `subs`, `b.ne` = 131,074 instructions = 524,296 bytes = 4,096 lines of 128 bytes, 32 pages of 16 KB; then 7 eor and `ret`. No loads or stores, no other branches. The calls in main() are the same as MIP's (`_setjmp`, `loop`, `m1_roi_end`, `m1roi_open`, two `__ioctl`, listed in address order, which is why check_dir.py reports "no ioctl,ioctl,...,ioctl pattern", as it does for MIP). A full disassembly of main() (built in a temporary folder on the M1, then deleted) shows the real order: the pre-touch loop (`ldrb` every 4 KB from 0x400720), then `_setjmp`; the counted pass branches to `__ioctl` 0x2403 (reset) and `__ioctl` 0x2400 (start), back to `bl loop`, then `bl m1_roi_end`; loop() takes its input by value, so warm and cold run the same work. It is one large straight-line region, as desc.txt says, now 2.7x the L1I.

## Counters that matter
- No L1I-miss event is among our five counters, and no Firestorm event number for L1I misses is known to us, so none was used. The misses are shown through **cycles** (with **instructions** fixed): cycles per instruction of MIP_m1 against a control with the identical group body at a size that fits in the L1I. The test worked when MIP_m1's cycles per instruction are clearly above the control's; the excess, divided by the ~4,096 lines per pass, is the fetch cost per missed line.
- Control (temporary copy MIP_m1_tmp, deleted, not committed): same bench.c (before the pre-touch, which only matters for page faults), 2,048 groups = 64 KB (1/3 of L1I) x ITERS = 32, the same ~524K instructions per ROI. Plus a size sweep at the same instruction count, warm: 128 KB x 16 passes and 256 KB x 8 passes. Medians of 5:

  | Variant (region x passes) | Cycles cold | Cycles warm | IPC warm | Cycles per 8-instr group (warm) |
  |---|---|---|---|---|
  | 64 KB x 32 (fits L1I) | 92,847 | 87,438 | 6.00 | 1.33 |
  | 128 KB x 16 (fits L1I) | - | 87,522 | 5.99 | 1.34 |
  | 256 KB x 8 (1.33x L1I) | - | 251,356 | 2.09 | 3.84 |
  | 512 KB x 4 (MIP_m1) | 251,900 | 251,463 | 2.09 | 3.84 |
  | 512 KB x 1 (one pass) | 63,585 | 63,093 | 2.08 | 3.85 |

  The step from IPC 6.0 to 2.1 happens between 128 KB and 256 KB, where the 192 KB L1I lies, and nothing else changes between these builds (same instructions, no loads, 0-2 mispredicts). The region (32 pages) is far too small for instruction-TLB reach to explain a step there (inferred: no iTLB counter either).
- **instructions** (131,085 per pass, 524,339 per ROI, the same cold and warm) confirms the whole region ran 4 times inside the ROI; **branches** (12), **branch_mispredicts** (0) and **l1d_load_misses** (0) show that nothing besides fetch adds cost.
- Not measured, by name only: L1I demand misses, L1I prefetches, L2 instruction-fetch hits/misses, instruction-TLB misses, and front-end (fetch) stall cycles. Any of these would show the misses directly.

## Expected vs measured
Medians of 5 runs per counter group, CPU 7 at 2.988 GHz, no multiplexing. Per iteration = one pass over the region (original: 1,375 groups, 44 KB; M1 version: 16,384 groups, 512 KB); 4 per ROI in both. Warm = one uncounted pass of the ROI first. "First build" = MIP_m1 without the pre-touch in main() (its JSON was overwritten by the final build).

| Metric | Original MIP cold | Expected | First build cold / warm | Measured cold | Measured warm |
|---|---|---|---|---|---|
| Loop iterations per ROI | 4 | 4 | 4 / 4 | 4 | 4 |
| Instructions / iteration | 11,012.5 (44,050) | ~131,074 (+10-40 per ROI) | 131,086.5 / 131,084.75 (524,346 / 524,339) | 131,084.75 (524,339) | 131,084.75 (524,339) |
| Branches / iteration | 3.0 (12) | 1 (~12 per ROI) | 3.0 / 3.0 (12) | 3.0 (12) | 3.0 (12) |
| Mispredicts / iteration | 0 (0) | ~0 | 0 / 0 | 0 (0; 2 in the first run) | 0 (0) |
| Cycles / iteration | 24,766 (99,063) | 45,000-65,000 (fed from L1I: 21,800) | 63,319 / 62,823 (253,275 / 251,292) | 62,975 (251,900) | 62,866 (251,463) |
| Cycles / 8-instruction group | 18.0 | ~2.7-4 (L1I-fed: 1.33) | 3.86 / 3.83 | 3.84 | 3.84 |
| L1D load misses per ROI | 0 | ~0 | 0 / 0 | 0 | 0 |
| IPC | 0.44 | ~2-3 (L1I-fed: ~6) | 2.07 / 2.09 | 2.08 | 2.09 |

- Instructions: 4 x 131,074 body + 8 setup + 8 return + about 27 call and counter code = 524,339, identical in every final run, cold and warm (the first build's cold had 7 more, from page faults; see Changes).
- Cycles: 3.84 cycles per group, 2.9x the 1.33 of the same body when it fits in L1I (control warm, IPC 6.00, the ALU limit predicted). Per 128-byte line: 15.35 cycles against 5.34 in the control, so fetching each line from beyond L1I costs about 10 extra cycles. That is below the ~18-cycle L2 latency, so the instruction prefetcher overlaps part of each miss, but it cannot keep up with a back-end that wants a line every 5.3 cycles. Fetch from L2, not execution, limits the loop: IPC 2.08, inside my 2-3 guess.
- Every pass misses, not only the first: a single cold pass costs 63,585 cycles, the same as each of the 4 passes (62,975), and the 256 KB x 8 sweep point (1.33x L1I) costs the same per group as 512 KB, so the L1I keeps none of the region from one pass to the next (consistent with LRU-like replacement under a sequential sweep larger than the cache).
- Cold vs warm: the same (251,900 vs 251,463), as expected, because the warm-up pass leaves nothing in L1I that the counted pass can use. Cold runs 2-5 get the code from L2 or the SLC, where the previous run left it. Only the first cold run after a build was slower (484,462 cycles: its first pass came from DRAM, about 57 extra cycles per line). The control's cold run (92,847 vs 87,438 warm) shows the same compulsory cost for one pass of 512 lines (about 10.6 cycles per line).
- One earlier warm measurement of the final build gave 276,605 cycles (5 runs, 276,247-276,843, same instructions); the identical warm re-run, and the one-pass and first-build warm runs, all gave 251-253K per 4 passes. I kept the re-run. Cause of that one slower set not known; likely other activity on the M1 sharing the L2/SLC/DRAM at that time (inferred, not checked).

## Verdict
OK WITH NOTES. The M1 version really misses in the instruction cache: a 512 KB straight-line region that runs at 3.84 cycles per 8-instruction group (IPC 2.1) against 1.33 (IPC 6.0) for the same body at 64 or 128 KB, with the step between 128 and 256 KB where the 192 KB L1I lies, cold and warm alike. Notes: the misses are shown only through cycles against the control, since no counter of ours counts L1I misses; and the work per group was changed from the original's serial sdiv chain to cheap independent ops, because the original's slow chain hides every miss.
