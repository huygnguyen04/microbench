# Firestorm PMU events: validation and what run_m1.sh records

Every event below was counted inside the ROI (m1_roi.h, `M1ROI_EVENTS`, user mode, CPU 7, under the lab lock) on a test whose true count is known. Asahi kernel 7.2.12, M1 CPU 7, December 2026.

**Tests.** "k_*" are throwaway asm kernels (not committed) run by a small driver through `common.h`'s ROI_BEGIN/ROI_END, so the counter code is the same as in the benchmarks. Each kernel is a loop ending in `subs; b.ne`; per-iteration counts are (count at n = 200,000 minus count at n = 100,000) / 100,000, so the ROI overhead cancels and the expected value is read straight off the asm. Memory kernels touch one 128-byte line (or one 16 KB page) per iteration in bit-reversed order (no stride for a prefetcher), on mmap'd memory with transparent huge pages off, written before the ROI, one uncounted warm-up pass. Benchmarks were built and run as run_m1.sh does (scrub before each run); their expected counts come from their disassembly or notes, plus the ROI's own code, which is the same in every benchmark and includes the call of loop() and its return (3 calls, 2 returns, 5 taken branches, 4 integer loads, 3 integer stores, 12 integer ALU ops).

## Recorded by run_m1.sh

| Group | Events (all groups also have 0x02 cycles, 0x8c instructions) | JSON keys |
|---|---|---|
| 1 | 0x8d, 0xcb (unchanged) | branches, branch_mispredicts |
| 2 | 0xbf (unchanged) | l1d_load_misses |
| 3 | 0xc0, 0xa8 | l1d_store_misses, l1d_writebacks |
| 4 | 0xdb, 0xc4 | l1i_demand_misses, mem_order_violations |
| 5 | 0xc5, 0xc6 | cond_mispredicts, indirect_mispredicts |
| 6 | 0xc8, 0xca | return_mispredicts, indirect_call_mispredicts |
| 7 | 0x90, 0x08 | taken_branches, data_table_walks |
| 8 | 0x95, 0x96 | int_loads, int_stores |
| 9 | 0x98, 0x99 | simd_loads, simd_stores |

5 runs per group as before, so 45 counted runs per directory instead of 10: run_m1.sh took 2.36 s instead of 0.84 s for STL2b (cold) and ML2_BW_st_m1 (warm), and 11.5 s instead of 10.0 s for MIP_m1 (mostly its build). cycles and instructions still come from group 1. The JSON also has `event_names` (raw number to key). Old keys and their meaning are unchanged.

## Events tested

Verdicts: **valid** = matches the known count (exact, or within 1%); **approximate** = right behavior, count off by more; **unusable** = does not count what its name says; **untested** = no test reached it.

| Event | Name | What it counts (measured) | Test | Expected | Measured | Verdict |
|---|---|---|---|---|---|---|
| 0x01 | RETIRE_UOP | retired uops: = instructions, except ldp = 2 | k_alu, k_ldp (per iter) | 10; 4 instr | 10; 6 | valid (uops) |
| 0x8e | INST_BRANCH_CALL | bl and blr | k_call, k_blr; CRd, CRf | 2, 2; 3,069,443+3, 6,764+3 | 2, 2; 3,069,446, 6,767 | valid |
| 0x8f | INST_BRANCH_RET | ret | k_call; CRd, CRf | 2; 3,069,443+2, 6,764+2 | 2; 3,069,445, 6,766 | valid |
| 0x90 | INST_BRANCH_TAKEN | taken branches of every kind | k_br, k_call, k_brind; STL2b | 5, 5, 3; 65,535+5 | 5, 5, 3; 65,540 | valid |
| 0x93 | INST_BRANCH_INDIR | br and blr, **not ret** | k_brind, k_blr, k_call; CS1 | 2, 2, 0; 640 | 2, 2, 0; 640 | valid |
| 0x94 | INST_BRANCH_COND | b.cond only, **not cbz/cbnz/tbz/tbnz** | k_br (3 b.cond, 3 cbz/tbz-type) | 6 if all | 3 | valid (b.cond only) |
| 0x95 | INST_INT_LD | integer load instructions (ldp = 1) | k_ld, k_ldp, k_vld; STL2b | 4, 2, 0; 256+4 | 4, 2, 0; 260 | valid |
| 0x96 | INST_INT_ST | integer store instructions (stp = 1) | k_st, k_stp; STL2b, ML2_BW_st_m1 | 4, 2; 65,536+3, 32,768+3 | 4, 2; 65,539, 32,771 | valid |
| 0x97 | INST_INT_ALU | integer ops incl. mul, sdiv, mov, adr, cmp; not branches | k_alu, k_mul, k_brind; EI, ED1 | 9, 9, 3; 32,786+12, 12,293+12 | 9, 9, 3; 32,798, 12,305 | valid |
| 0x98 | INST_SIMD_LD | SIMD/FP loads (q and d registers) | k_vld, k_dld | 4, 4 | 4, 4 | valid |
| 0x99 | INST_SIMD_ST | SIMD/FP stores | k_vst | 4 | 4 | valid |
| 0x9a | INST_SIMD_ALU | vector and scalar FP ops | k_valu, k_fp | 4, 4 | 4, 4 | valid |
| 0x9b | INST_LDST | all load + store instructions | k_ld, k_stp | 4, 2 | 4, 2 | valid |
| 0xa6 | LD_UNIT_UOP | load-unit uops, incl. replays of missing loads | k_ld; 16,384 missing loads | 4; 16,384 | 4; 31,198 | approximate |
| 0xa7 | ST_UNIT_UOP | store-unit uops | k_st; 16,384 missing stores | 4; 16,384 | 4; 16,664 | approximate |
| 0xc5 | BRANCH_COND_MISPRED_NONSPEC | mispredicted b.cond, cbz/cbnz, tbz/tbnz | random tbz, b.eq, cbz (n=100,000); CCh | = 0xcb in the same run | 49,130 = 49,130; 48,750 = 48,750; 49,970 = 49,970; CCh 41,815 = 41,815 | valid |
| 0xc6 | BRANCH_INDIR_MISPRED_NONSPEC | mispredicted br, blr **and ret** | random br, random blr, ret elsewhere; CS1 | 0xcb minus cond | 49,829 / 49,830; 49,908 / 49,909; 100,000 / 100,001; CS1 15 + 2 = 17 | valid |
| 0xc8 | BRANCH_RET_INDIR_MISPRED_NONSPEC | mispredicted ret | k_mp_ret (every ret returns elsewhere); br/blr tests; CRd | 100,000; 0; = 0xc6 (no other indirect) | 100,000; 0; 13,149 = 13,149 | valid |
| 0xca | BRANCH_CALL_INDIR_MISPRED_NONSPEC | mispredicted blr | random blr; br and ret tests | 0xcb minus 1; 0 | 49,936 / 49,937; 0 | valid |
| 0xc4 | ST_MEMORY_ORDER_VIOLATION_NONSPEC | loads that ran before an older aliasing store | 2,048 distinct (late-address store, load to the same address) pairs, first run of a new code layout; same pairs not aliasing; early-address store | 2,048; 0; 0 | 2,008-2,045 (4 layouts); 0; 0 | valid (see history note) |
| 0xc0 | L1D_CACHE_MISS_ST_NONSPEC | store instructions that miss L1D | 1 store per line, 1 MB, 2 passes; 16 KB; STL2b warm; ML2_BW_st_m1 warm; its 64 KB control | 16,384; 0; ~65,536; 29,647 (lines, from ML2_BW_ld_m1); 0 | 16,384; 0; 65,534; 29,677; 5 | valid |
| 0xa2 | L1D_CACHE_MISS_ST | speculative version of 0xc0 | same; sequential stores | 16,384; 16,384 | 16,590; 24,774 | approximate |
| 0xa8 | L1D_CACHE_WRITEBACK | dirty data written back from L1D, **in 64-byte halves** | 1 store per line, 1 MB; 2 stores in one half; 1 store in the upper half; 2 stores in different halves; loads only; STL2b; ML2_BW_st_m1 | 16,384; 16,384; 16,384; 32,768; 0; ~65,536; ~29,647 | 16,284; 16,296; 16,271; 32,643; 38; 65,446; 29,560 | valid (unit: dirty 64 B half-line, inferred) |
| 0xbf | L1D_CACHE_MISS_LD_NONSPEC | load instructions that miss L1D | 1 load per line, 1 MB, 2 passes | 16,384 | 16,365 | valid (already used) |
| 0xa3 | L1D_CACHE_MISS_LD | speculative, counts retries | same | 16,384 | 31,190 | unusable as a miss count |
| 0xc1 | L1D_TLB_MISS_NONSPEC | L1 dTLB misses | 1 load per page: 16,384 / 8,192 / 1,024 / 64 pages | 16,384; 8,192; 8,192; 0 | 16,389; 8,197; 8,126; 2 | valid (already used) |
| 0xa1 | L1D_TLB_MISS | speculative, counts retries | 8,192 pages | 8,192 | 76,492 | unusable |
| 0x05 | L1D_TLB_FILL | L1 dTLB fills, speculative | 16,384 / 8,192 / 1,024 pages | 16,384; 8,192; 8,192 | 16,581; 8,390; 11,283 | approximate |
| 0x08 | MMU_TABLE_WALK_DATA | data page-table walks = L2 TLB data misses | 1 load per page, 16,384 pages (256 MB); 8,192 (128 MB); 1,024 (16 MB, fits L2 TLB) | 16,384; <= 8,192; 0 | 16,334; 7,825; 0 | valid |
| 0x0b | L2_TLB_MISS_DATA | L2 TLB data misses, overcounts | same | 16,384; <= 8,192; 0 | 21,429; 10,722; 0 | approximate (+31%) |
| 0xdb | L1I_CACHE_MISS_DEMAND | instruction fetches that miss L1I; lines a prefetch already brought or is bringing are not counted | 512 code blocks, one per 16 KB page, random order (per pass); 1 MB code in random order; 1 MB sequential; 64 KB; MIP_m1 (4 x 4,096 lines) vs its 64 KB control | 512; <= 8,192; <= 8,192; 0; <= 16,384 vs 0 | 526; 5,420; 65; 0; 64-138 vs 0-16 | valid as demand misses; not lines fetched |
| 0xd3 | (unnamed) | about 2 per 128-byte line brought into L1I (prefetch included?) | same tests | - | 1,052 / 512 lines; 17,266 / 8,192; 15,440 / 8,192; 0; MIP_m1 26,237 / 16,384, control 0 | approximate, meaning not established |
| 0xd4 | L1I_TLB_MISS_DEMAND | L1 iTLB misses | 512 code pages, random order; 32 pages; 1 MB (64 pages) | 512; 0; 0 | 514; 0; 0 | valid |
| 0x04 | L1I_TLB_FILL | L1 iTLB fills | 512 code pages | 512 | 514 | valid |
| 0x07, 0x0a | MMU_TABLE_WALK_INSTRUCTION, L2_TLB_MISS_INSTRUCTION | - | 0 in every test: no test had more code pages than the L2 TLB holds | - | 0 | untested |
| 0xde | FETCH_RESTART | not a mispredict count; about 1 per jump to a new code block in the fetch tests | fetch tests; random tbz | - | 8,204 per 8,192 blocks; 166,657 for 48,808 mispredicts | not used |

0xcb itself splits exactly: **0xcb = 0xc5 + 0xc6** in the same run in every test, and 0xc8 and 0xca are subsets of 0xc6. In group 5 the two add up to branch_mispredicts of that run (group 1's value is another run). Nearby unnamed numbers that track a tested event: 0xcd follows 0xc5 (+0.2%); 0xb5 follows 0xbf; 0xdc counts the ret mispredicts of k_mp_ret (100,000). Not used.

## Constraints found

- **Counter affinity** (tested with groups that open, fail, or open but never run):
  - counters 5-7 only (3 counters): 0x8d 0x8e 0x8f 0x90 0x93 0x94 0x95 0x98 0x99 0xbf 0xc0 0xc1 0xc4 0xc5 0xc6 0xc8 0xca 0xcb. A fourth one in a group opens but never counts: m1_roi.h prints "multiplexed":1 and the warning "counters did not run", and run_m1.sh refuses to save.
  - counter 7 only (inferred): 0x01 0x96 0x97 0x9a 0x9b. Two of them in one group: perf_event_open fails. One of them works with 0x8c, which then uses its other counter (two 0x8c plus 0x96 fail).
  - no restriction found for 0xa2 0xa6 0xa7 0xa8 0xdb 0xd3 0xd4 0x04 0x05 0x08 0x0b 0xde: any of them fits next to three 5-7 events, and six of them shared a group with 0x02 and 0x8c.
  - So a group can be larger than 4 without multiplexing: `0x02,0x8c,0x8d,0xcb,0xbf,0xa8,0xdb,0x08` opened and counted. m1_roi.h keeps only the first 8 events of M1ROI_EVENTS and ignores the rest without a message. run_m1.sh keeps groups of at most 4, as before.
- **Speculative vs non-speculative.** The NONSPEC events match the architectural count: 0xc0 (stores missing L1D), 0xbf (loads), 0xc1 (dTLB), 0xc4-0xcb (mispredicts). Their speculative counterparts count retries and wrong-path work: 0xa2 +1% to +51%, 0xa3 1.9x, 0xa1 9x, 0x0b +31%. Use the NONSPEC ones.
- **Store misses are per store, not per line.** 0xc0 counts each store instruction that misses, so two stores to a line count twice (32,771 for 16,384 lines), and a second store to a line still being fetched usually counts too (28,841 of 32,768).
- **Writebacks are per 64-byte half.** 0xa8 counts 1 for a line dirtied in one half and 2 for a line dirtied in both, so it measures dirty data in 64 B units, not evicted lines (inferred from those two tests).
- **L1I demand misses miss prefetched lines.** Sequential code (MIP_m1, 512 KB fetched 4 times, ~16,384 lines from L2) shows only 64-138 0xdb; only code the prefetcher cannot follow shows its line count. 0xdb counts fetch stalls on a missing line, not L1I fill traffic.
- **The memory-dependence predictor keeps its state across processes**, like the branch predictor, and bp_scrub does not reset it. The first run of a new code layout had 2,008-2,045 violations for 2,048 aliasing pairs; every later run of the same binary had 0, until other code ran in between (4 passes then gave 7,557 of 8,192). So cold mem_order_violations depend on what ran before. M_Dyn counts 297-303 per ROI cold and warm.
  **Not reproduced by MDP_persist (2026-12-09):** 16 trained store-load pairs at a fixed code address did not carry over into the next process (16 of 16 violate, as with fresh code, with or without the scrub), and a 1 ms sleep erased trained state within a process. The two tests used different code (here 16 learnable pairs; there 2,048 aliasing pairs from one layout); why they disagree is not determined. See MDP_persist/README.md.
- 0x94 skips cbz/cbnz/tbz/tbnz (CCh's data branch is a cbnz: 0x94 counts only its loop branch, 131,083), but 0xc5 counts their mispredicts. 0x93 skips ret; 0xc6 includes ret mispredicts.

## Known anomaly found after validation (2026-12-09)

- **0xc0 (l1d_store_misses) over-counts in a one-store-per-cycle scalar stream to an L1D-resident block.** STc (scalar `str` to a 64 KB block, one store per taken branch) reads about 6,400 per warm ROI (0.39 per store), with 0 writebacks and cycles at the taken-branch limit, while STc_m1 (the same stores to the same block, unrolled 8x) reads 0. So in that pattern 0xc0 counts something other than real misses; the cause is not determined. Cross-check store misses against `l1d_writebacks` and cycles before trusting them in similar loops.
- **0x8c (instructions) counts one extra per page fault inside the ROI**, while 0x95/0x96 (integer loads/stores) do not (M_Dyn +47, STL2 +63 in cold runs).
