## Benchmark
M1 version of ML2. Memory latency: an L2-resident "linked list" walk where a 16-bit LFSR picks the next element of a 1 MB array and the loaded value is added into the LFSR, so each load's address depends on the previous load ("L2 resident (depending on LFSR settings) linked list traversal"). The only change from ML2: arr is written before the ROI, so its pages are real instead of the Linux shared zero page.

## Expected (written before measuring)
- Source: ML2's bench.c plus `memset(arr, 0, sizeof arr)` in main() before ROI_BEGIN() (and `#include <string.h>`). loop() is unchanged, so the compiled loop should be ML2's 8 instructions: `sbfx`, `and` (0xB400), `eor w0,w1,w0,lsr #1`, `ubfiz x1,x0,#4,#31`, `ldr w1,[x2,x1]`, `add w0,w1,w0`, `cmp w0,w4` (0xACE1), `b.ne`; 1 branch per iteration.
- Iterations: every loaded value is still 0, so the walk is the pure maximal-length LFSR (taps 16 14 13 11): **65,535 iterations per ROI** ("per iteration" = one execution of the do-while body = one load), each index 1..65535 once. About 8 x 65,535 + 36 = 524,316 instructions and 65,542 branches per ROI, the same cold and warm: the memset takes all of arr's page faults before the ROI, so ML2's 63 extra cold instructions (read faults inside the ROI) disappear.
- Mispredicts: about 0 per iteration, 1-3 per ROI (the loop exit).
- Footprint and TLB (is 1 MB the right size on the M1?): 65,536 x 16 B = 1 MB = 8,192 lines of 128 B, 8x the 128 KB L1D and 1/12 of the 12 MB L2, so it cannot stay in L1D and stays comfortably in L2 even with the other cores' traffic. It spans 65 pages of 16 KB, well under the ~160-entry L1 dTLB (2.5 MB), so after the first touches there should be no L1 dTLB misses: expected 0xc1 (L1 dTLB misses) about 0-10 per ROI warm, and the memset should leave all 65 translations in the dTLB even for the cold ROI. A bigger array would raise the miss ratio slightly (fewer chance L1D hits) but, past 2.5 MB, would add dTLB misses to every step and mix TLB latency into an L2 test; and the 16-bit LFSR fixes the element count at 65,536 anyway. So I keep 1 MB.
- L1D load misses per ROI: the LFSR order has no useful spatial locality and defeats the prefetcher; with 1/8 of the array fitting in L1D, about 7/8 to 9/10 of the loads miss: ML2's temporary real-pages copy measured 59,330-59,405 (90.5%). Expect **about 59K, cold and warm** (the memset leaves the whole array in L2 and its last 128 KB in L1D before the cold ROI, so cold is effectively warm already).
- Cycles: one dependent chain: about 8 cycles per step with an L1D hit (ML2's L1D-resident probe: 8.19) plus about 17-18 cycles of L2 latency for each of the ~90.5% steps that miss: 8.2 + 0.905 x 17.6 = **about 24 cycles per iteration**, about 1.59M cycles per ROI, IPC about 0.33. Cold within 1-2% of warm.
- Limit: the latency of the dependent load chain (memory-level parallelism of 1), with an L2 hit on most steps; not branches, port throughput or the TLB.

## Changes
Differences from the original ML2 (ML2_m1 started as a copy of ML2):
- bench.c, main(): `memset(arr, 0, sizeof arr);` before ROI_BEGIN(), plus `#include <string.h>`. Why: ML2 never writes arr, so on Linux all of its never-touched 16 KB pages map to the kernel's one shared zero page, the 1 MB walk touches only about 32 KB of physical memory, and it never misses in L1D (ML2: 0 misses warm, 446 cold). Writing zeros gives every page its own physical page while keeping every loaded value 0, so the LFSR path and the iteration count are exactly ML2's. The memset is outside the ROI and also takes arr's page faults there, so cold and warm count the same instructions.
- bench.c: a comment at the top saying this is the M1 version of ML2, what changed and why. Writing the file also dropped trailing spaces on three lines (no effect on the code).
- desc.txt: one line appended after the original line, saying the same.
- Kept on purpose: loop() (and so the compiled loop), the 1 MB array of 16-byte structs, and the 16-bit LFSR. 1 MB is 8x the M1's 128 KB L1D and 1/12 of its 12 MB L2, and its 65 pages of 16 KB fit the ~160-entry L1 dTLB (measured below: 1-4 L1 dTLB misses per ROI warm), so the walk stresses L2 latency and nothing else. A larger array would only raise the miss ratio from 90.5% toward 100%, and above 2.5 MB it would add a dTLB miss to most steps; the 16-bit LFSR also fixes the element count at 65,536.
- No temporary variant directory was made. One extra probe, outside measure_on_m1.sh, measured L1 dTLB misses (0xc1) on this exact ML2_m1 source (below); its folder on the M1 was deleted.

## Compiled loop
loop() at 0x400c20-0x400c5c (results/ML2_m1.loop.s) is ML2's loop unchanged: `sbfx`, `and` (0xB400), `eor w0,w1,w0,lsr #1` (LFSR step), `ubfiz x1,x0,#4,#31` (index x 16), `ldr w1,[x2,x1]` (arr[lfsr].p1), `add w0,w1,w0`, `cmp w0,w4` (0xACE1), `b.ne` = 8 instructions, 1 branch per iteration; scalar, not unrolled, a true dependent load chain.
In main() the memset (the call through the static-binary PLT, `bl .plt+0x30`) comes before `_setjmp` and the two `__ioctl` calls (reset, start); the counted `bl loop` comes right after them and right before `bl m1_roi_end`, so only the walk is inside the ROI. loop() only reads arr, so warm and cold measure the same input. It now does what desc.txt says: an L2-resident linked-list traversal.

## Counters that matter
- **l1d_load_misses** is the main one: the walk is L2-resident when most of the 65,535 loads miss L1D. Measured 59,400 cold and 59,329 warm (90.5-90.6% of loads), versus 444 cold and 0 warm in ML2.
- **cycles** per iteration then gives the L2 latency through the chain: 24.13 per iteration warm. With ML2's L1D-resident probe (the same chain, all L1D hits: 8.19 cycles per iteration), each L2 hit adds (24.13 - 8.19) / 0.9053 = about 17.6 cycles, as expected for the M1's L2 (16-18 cycles). instructions (8 per iteration) and branches (1) only confirm the loop ran as compiled; mispredicts are 1 per ROI cold, 6 warm (all conditional).
- Exact counts match results/ML2_m1.loop.s: int_loads 65,539 = 65,535 `ldr` + 4 for the ROI code; int_stores 3 (ROI code only); taken_branches 65,539 = 65,534 taken `b.ne` + 5.
- New counters, cold / warm: l1d_store_misses 3 / 3 and l1d_writebacks 564 / 89, so the load-only walk evicts clean lines; the ~475 extra cold writebacks are most likely dirty lines left in L1D by the memset (inferred). data_table_walks 0 / 0 (ML2 had 126 cold from its in-ROI page faults; the memset moved them out), so the ~60 cold L1 dTLB misses below all hit the L2 TLB. l1i_demand_misses 3 / 0, mem_order_violations 0.
- **L1 dTLB misses (0xc1)**, measured in an extra run (not in the committed JSON): ML2_m1's folder copied to a temporary folder on the M1, built with the same make.rules, run under the m1lab lock on CPU 7 with M1ROI_EVENTS=0x02,0x8c,0xbf,0xc1, 5 runs cold and 5 warm (M1ROI_WARMUP=1), then the folder deleted. Cold: 59, 59, 59, 61, 64 (about one per page of arr, which suggests the translations the memset loaded were evicted while the counters were set up; inferred). Warm: 3, 3, 1, 4, 3. Cycles and L1D misses in those runs matched the committed ones (warm 1,581,948-1,582,783 cycles, 59,326-59,338 misses). So the 1 MB array fits the L1 dTLB and the TLB adds nothing: even cold, ~60 misses that hit the L2 TLB cost at most a few thousand cycles out of 1.58M.
- Not measured, by name only: L2 cache load hits/misses (to confirm directly that the misses are served by L2 and not the SLC or DRAM; the 17.6-cycle cost per miss already says L2).

## Expected vs measured
Medians of 5 runs per counter group, CPU 7 at 2.988 GHz, no multiplexing, branch predictor scrubbed before each run. Per iteration = one execution of the do-while body (one load), 65,535 per ROI in all columns. Warm = one uncounted pass of the ROI first. The first column is the original ML2 measured cold (results/ML2.json, zero page, same re-measurement).

| Metric | Original ML2 cold | Expected | Measured cold | Measured warm |
|---|---|---|---|---|
| Loop iterations per ROI | 65,535 | 65,535 | 65,535 | 65,535 |
| Instructions / iteration | 8.0015 (524,379) | 8 (~524,316) | 8.0005 (524,316) | 8.0005 (524,316) |
| Branches / iteration | 1.0001 (65,542) | 1 (~65,542) | 1.0001 (65,542) | 1.0001 (65,542) |
| Mispredicts / iteration | 0.00002 (1) | ~0 (1-3 per ROI) | 0.00002 (1) | 0.00009 (6) |
| Cycles / iteration | 19.02 (1,246,610) | ~24 (~1.59M) | 24.61 (1,612,869) | 24.13 (1,581,618) |
| L1D load misses per ROI | 444 | ~59K | 59,400 (90.6%) | 59,329 (90.5%) |
| IPC | 0.42 | ~0.33 | 0.33 | 0.33 |
| L1D store misses / writebacks per ROI | 0 / 149 | - | 3 / 564 | 3 / 89 |
| Data page-table walks per ROI | 126 | - | 0 | 0 |
| int_loads / taken_branches per ROI | 65,539 / 65,539 | 65,535 + ROI code | 65,539 / 65,539 | 65,539 / 65,539 |

Re-measured 2026-12-08 with 9 counter groups and the scrub (results/COUNTERS.md); previous medians (no scrub): cold 1,584,472 cycles, 1 mispredict; warm 1,582,433 cycles, 1 mispredict. Warm cycles moved 0.05% and the misses not at all. Cold cycles rose 1.8% because three of the five cold runs were slow this time (1,612,869-1,639,346, the other two 1,583,667-1,583,919; before, one slow run): with the same instructions and misses, this looks like the cold start-up cost the scrub added in ML2_BW_ld_m1 and the other bandwidth versions (inferred), not a change in the walk. Warm mispredicts 1 to 6 (all conditional) is the scrub's warm-run pattern seen in every directory of this family, about 100 cycles at most.

- Everything matches the expectation and ML2's temporary real-pages copy (24.23 / 24.15 cycles per iteration, 59,405 / 59,330 misses): the committed M1 version now does what that copy showed.
- Instructions: 8 x 65,535 = 524,280 plus 36 for the call and counter start/stop, identical cold and warm in every run. ML2's 63 extra cold instructions (one per read page fault inside the ROI) are gone because the memset takes those faults before the ROI.
- L1D misses: 90.5% of loads, slightly above the 7/8 a random-reuse model gives; the rest hit lines still in L1D. Cold is the same as warm (+71 misses) because the memset has already placed all of arr in L2 and its last 128 KB in L1D.
- Cycles: 24.13 per iteration warm, of which about 8.2 is the chain with an L1D hit and about 17.6 per miss is L2 latency. ML2's 19.0 cycles per iteration had 0.7% misses: they were an L1D slowdown from 64 virtual pages aliasing one physical page (results/ML2.notes.md), not L2 latency. The 27% increase here (19.0 to 24.1) is the real L2 cost appearing.
- Warm-up changes little: misses -71, cycles -1.9% this time (-0.13% in the previous measurement): with the memset, the cold ROI already starts with arr in L2, but some cold runs are slower (here 3 of 5, up to 1,639,346 cycles; 1,705,867 before; 1,617,361 in the 0xc1 probe). Read the latency from warm runs.

## Verdict
**OK.**
OK criterion: (1) the walk is L2-resident: >= 80% of the 65,535 loads miss L1D warm (the 1 MB array is 8x the 128 KB L1D and 1/12 of the 12 MB L2); (2) its speed is L2 latency through a dependent chain: 20-35 cycles per load step (an L1D-hit step of the LFSR ops plus the load is ~8 cycles, plus ~0.9 x 16-18 cycles of L2 latency; DRAM would give > 100); (3) results/ML2_m1.loop.s: a scalar loop in loop() inside the ROI in which each load's address comes from the previous load's value.
- (1) pass: 90.6% of loads miss L1D cold (59,400), 90.5% warm (59,329).
- (2) pass: 24.61 cycles per step cold, 24.13 warm (about 8.2 for the L1D-hit chain plus about 17.6 per L2 hit; 0 table walks, 1-4 dTLB misses warm).
- (3) pass: ML2's 8-instruction loop unchanged (loop body at 0x400c40-0x400c5c, inside the ROI), `ldr` result feeds the next address.

OK, unchanged by the re-measurement (warm cycles within 0.05%, misses identical; the new counters show no stores, no extra writebacks and no table walks in the ROI). With arr written before the ROI, the 1 MB LFSR walk is L2-resident and latency-bound as desc.txt intends; the loop and everything else are unchanged from ML2. Cold runs are sometimes slower (3 of 5 here), but the cold median still passes; the latency is best read from warm runs.
Warm results (N=1): warm runs are within 0.05% of each other and nothing in these notes shows the numbers still moving after one pass; results/REPEATABILITY.md may re-measure them at a larger N.
