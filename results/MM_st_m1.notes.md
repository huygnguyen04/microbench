## Benchmark
Memory latency with stores: walk a malloc'd linked list twice, storing to each node and loading its next pointer, meant to miss in every cache ("Non-cache resident linked-list traversal (with stores)"); M1 version of MM_st, with a 192 MB list linked in random order, the store sibling of MM_m1.

## Expected (written before measuring)
- Source: main() is identical to MM_m1's: LEN + 1 = 1,048,577 nodes of struct ll (sizeof 176, val at offset 0, _next at offset 168), one malloc each, val written, node pointers shuffled with the same fixed-seed Fisher-Yates shuffle, linked in that order, all before ROI_BEGIN(). So MM_st_m1 walks exactly the same list, in the same order, as MM_m1. loop() is MM_st's, unchanged: ITERS = 2 passes of cur->val = 7; cur = cur->_next. "Per iteration" = one node visit (one store, one load); **2,097,154 per ROI**.
- Layout and footprint: as MM_m1: 201.3 MB (192 MiB) at a 192-byte stride, 1.57M lines, 12,289 pages of 16 KB, about 10x L2 + SLC; val and _next in two adjacent, different lines of each node; random visit order, so no prefetcher can predict the next node.
- Self-modifying input: the ROI overwrites val but never reads it and leaves _next alone, so warm walks the same path with the same work.
- Compiled loop: the same as MM_st: two copies of `str w,[x]`, `ldr x,[x,#168]`, `cbnz` = 3 instructions and 1 branch per node. Instructions about 3 x 2,097,154 = 6,291,462 + ~34 = ~6,291,500 per ROI; branches ~2,097,162; mispredicts 2-3 (the list exits).
- L1D load misses per ROI: one per node (the _next load; the store to val is not counted by 0xbf), about **2.10M** (1.0 per iteration), minus the few still-cached nodes.
- Cycles: the chain is the same as MM_m1's: one DRAM access per node (~300 cycles) plus translation (nearly every node misses the L1 dTLB; ~75% miss the ~3,000-entry L2 TLB and walk, leaf PTEs in L2, ~15-25 cycles per node, about 5-8%). The store is off the chain: its address (cur) is known when the node is reached, so its line is requested (read for ownership) in parallel with the _next load, and it drains from the store buffer after retirement; at one store per ~330 cycles the store buffer never fills. The extra cost is the writeback of one dirty line per node to DRAM (~1.2 GB/s, far below bandwidth) and its interference with the reads. Expected: **about the same as MM_m1, ~300-390 cycles per node, best guess ~340** (0-5% more than MM_m1), ~710M cycles per ROI, IPC ~0.009. Cold and warm within a few percent.
- Limit: DRAM latency of the dependent _next chain (MLP 1) plus page walks, as in MM_m1; the stores add write traffic but not latency on the chain.

## Changes
Differences from the original MM_st (MM_st is unchanged; this is a new directory, MM_st_m1). They are exactly the changes made in MM_m1, with identical main() and setup code, so MM_st_m1 and MM_m1 walk the same list in the same order and differ only in the loop body, as MM_st and MM do:
- `LEN` 32768 -> 1048576 (1,048,577 nodes; 192 MiB at the 192-byte malloc stride instead of 6 MiB). The 6 MiB list fits in the M1's 12 MB L2 and 8 MB SLC; 192 MiB is about 10x L2 + SLC. Memory use ~200 MB; one ROI takes ~0.25 s.
- main() links the nodes in a random order: it mallocs them one by one as MM_st does (same values), shuffles their addresses with a Fisher-Yates shuffle driven by a fixed-seed splitmix64 generator, links them in that order and frees the temporary array, all before ROI_BEGIN(). The original's allocation order (a constant 192-byte stride) let the prefetcher run ahead: 6.3 cycles per node, and still only ~52 at 50 MB (MM_st's notes).
- Added `#include <stdint.h>`, a comment at the top of bench.c, and a line in desc.txt after the original one.
- Unchanged: struct ll, loop() (byte-identical source, the store and the `_next` load, noinline), ITERS = 2, the ROI placement, the build flags.

## Compiled loop
loop() at 0x400d60 (results/MM_st_m1.loop.s) is the same code as MM_st's: two copies of `str w,[x]` (val = 7), `ldr x,[x,#168]` (_next), `cbnz` = 3 instructions and 1 branch per node, scalar, the store kept in both passes, one dependent chain through the `_next` loads.
The mallocs and the free (setup) come before `_setjmp`, then `__ioctl`, `__ioctl` (reset, start), `bl loop`, `m1_roi_end`: the walk is inside the ROI. The ROI overwrites val, never reads it, and leaves `_next` alone, so warm walks the same path with the same work. It now does what desc.txt says: a store-and-chase walk in which every node comes from DRAM.

## Counters that matter
- **cycles** per node visit is the main one: the time of one link of the chain. The test works if this is near DRAM latency plus translation (hundreds of cycles), not the ~6 cycles of the original's prefetched, L2-resident walk. Measured 358.
- **l1d_load_misses** per node is the second: 1.0 (one `_next` load per node; the store is not counted by 0xbf) shows that no link is served from L1D.
- **l1d_store_misses** (0xc0) and **l1d_writebacks** (0xa8, dirty 64 B halves) show the stores' own cost: 2,095,065 store misses per ROI (0.999 per node: every `val` store misses L1D, unlike MM_st's 5) and 2,097,419 writebacks cold (1.000 per node: one dirty half per node goes back out).
- **data_table_walks** (0x08): 1,594,635 per ROI, 0.760 per node, the same as MM_m1 (same list, same order), as a ~3,000-entry L2 TLB over 12,289 random pages predicts.
- **0xc1 (L1 dTLB misses)**, measured in an extra run (below), not in the committed JSON: 1.97 per node. The store and the load of each node both count, and 98.7% of them miss the L1 dTLB (1 - 160/12,289 pages).
- Exact counts match results/MM_st_m1.loop.s: int_stores 2,097,157 = 2,097,154 + 3 (ROI code); int_loads 2,097,159 = 2,097,154 + 4 + 1 (main() reloading the list head after `setjmp`, inferred, as in MM); taken_branches 2,097,157 = 2 x 1,048,576 + 5. instructions (3 per node) and branches (1) confirm the loop ran as compiled; mispredicts are the list exits plus the warm setup.
- Not measured, by name only: L2 misses and SLC/DRAM accesses.

## Expected vs measured
Medians of 5 runs per counter group (9 groups, run_m1.sh), CPU 7 at 2.988 GHz, branch predictor scrubbed before each run, no multiplexing. Per iteration = one node visit (one store, one `_next` load). MM_st_m1 has 2,097,154 visits per ROI; the original MM_st had 65,538, so per-iteration numbers are compared, and the per-ROI counts are in brackets. Warm = one uncounted pass of the ROI first.

| Metric | Original MM_st cold (results/MM_st.json) | Expected | Measured cold | Measured warm |
|---|---|---|---|---|
| Loop iterations (node visits) per ROI | 65,538 | 2,097,154 | 2,097,154 | 2,097,154 |
| Instructions / iteration | 3.0005 (196,648) | 3 (~6,291,500) | 3.00002 (6,291,496) | 3.00002 (6,291,496) |
| Branches / iteration | 1.0001 (65,546) | 1 (~2,097,162) | 1.000004 (2,097,162) | 1.000004 (2,097,162) |
| Mispredicts / iteration | 0.00006 (4) | ~0 (2-3) | 0.000003 (6) | 0.000005 (11) |
| Cycles / iteration | 6.39 (418,640) | ~300-390, best guess ~340 | **358.4** (751,515,165; 0.252 s) | **357.8** (750,332,023) |
| L1D load misses per ROI | 11,639 (0.18 per node) | ~2.10M (1 per node) | 2,095,020 (0.999 per node) | 2,095,020 (0.999 per node) |
| IPC | 0.47 | ~0.009 | 0.0084 | 0.0084 |
| L1D store misses per ROI | 5 | - | 2,095,065 (0.999 per node) | 2,095,065 |
| L1D writebacks per ROI (64 B halves) | 64,705 | - | 2,097,419 (1.000 per node) | 2,097,243 |
| Data page-table walks per ROI | 2 | ~0.75 per node | 1,594,635 (0.760 per node) | 1,594,293 (0.760 per node) |
| int_stores / int_loads per ROI | 65,541 / 65,543 | 2,097,157 / 2,097,158 | 2,097,157 / 2,097,159 | 2,097,157 / 2,097,159 |

Re-measured 2026-12-08 with 9 counter groups and the scrub (results/COUNTERS.md); previous medians (no scrub): cold 756,448,827 cycles, 2 mispredicts; warm 750,880,136 cycles, 3 mispredicts. Cold cycles fell 0.7%: the old cold runs were bimodal (~751M or ~756M) and the median fell on the slow side; all 5 new cold runs are 751.3M-751.7M. Warm mispredicts rose from 3 to 11 because warm runs are now scrubbed (the same +7-9 in the other directories not scrubbed before; a fixed per-ROI cost, inferred). The previous cold instruction median was 1 higher than warm (interrupt noise of 0-4 per run); all 10 new group-1 runs count exactly 6,291,496.

- The test now works: 358 cycles per node (120 ns), 56x the original's 6.4, with 1.0 L1D load miss and 1.0 store miss per node instead of 0.18 and ~0. Instructions and branches match the compiled loop exactly (3 x 2,097,154 + 34; 2,097,154 + 8), the same in every run cold and warm.
- Cold and warm agree within 0.2%. As in MM_m1, neither the link pass (cold) nor the warm-up pass leaves anything the counted walk can use. The writebacks (one dirty 64 B half per node) are about 0.53 GB/s (134 MB in 0.25 s), far below DRAM bandwidth.
- **TLB (extra run, not committed: same build, `M1ROI_EVENTS=0x02,0x8c,0xc1`, CPU 7 under the m1lab lock, 3 cold and 3 warm runs, temp folder deleted):** 4,141,060 L1 dTLB misses per ROI cold, 4,140,730 warm (1.97 per node), with 750.2M-752.4M cycles. The translation cost is the same as in MM_m1: about 25-30 cycles per node (~8% of 358), mostly page walks (0.760 per node measured, identical to MM_m1; see results/MM_m1.notes.md for how the cycles were estimated).
- **Compared with MM_m1 (same list, same order, load instead of store):** MM_st_m1 is *faster*: 358.4 vs 386.3 cycles per node cold (-7.2%), 357.8 vs 385.7 warm. That is the opposite of my expectation (0-5% slower) and of the originals (MM_st 6.4 vs MM 5.8). It is not because MM_st_m1 has no val load: a next-only variant of MM_m1 (loop() without `t+=cur->val`, measured in the same extra session) took 382 cycles per node, close to MM_m1. It is not translation either: both walk 0.760 pages per node. So adding the store to each node makes the `_next` chain about 24 cycles per node faster than a bare chase of the same list. The counters do not show why. One possibility (a guess, not tested): the store miss (counted: one per node) is handled by a path that requests the node's lines from L2/DRAM earlier, or with higher priority, than the load miss does. The dirty-line writebacks clearly do not slow it down.

## Verdict
**OK WITH NOTES.**

OK criterion (from "Non-cache resident linked-list traversal (with stores)", the same as MM_st's): (1) loop() in the ROI is the scalar dependent chase with one store and one `_next` load per node (int_stores = 1 per node + 3, int_loads = 1 per node + ROI code); (2) the nodes come from beyond the caches: >= 0.9 L1D load misses per `_next` load; (3) memory latency sets the speed: warm cycles per node >= 240 (at least 80% of the M1's ~300-cycle DRAM load-to-use latency).
- (1) pass: int_stores 2,097,157, int_loads 2,097,159, 3 scalar instructions per node, cold and warm (results/MM_st_m1.loop.s, the same loop() as MM_st).
- (2) pass: 0.999 L1D load misses per load cold and warm (2,095,020 over 2,097,154 loads); the stores miss too (0.999 per store).
- (3) pass: 358.4 cycles per node cold, 357.8 warm.

Still OK WITH NOTES, with one note fewer. On the M1, MM_st_m1 is the non-cache-resident store-and-chase walk that desc.txt describes: 358 cycles per node (DRAM latency plus ~25-30 cycles of address translation, 0.76 page walks per node), 1.0 L1D load miss and 1.0 store miss per node, cold and warm alike, against 6.4 cycles and 0.18 misses for the original. The note about cold and warm instruction medians differing by 1 is gone (all new runs count 6,291,496). Note: with stores the walk is ~7% faster per node than MM_m1's load-only chase of the same list, with the same page walks, for a reason the counters do not show, so a simulator should not assume a store miss slows this chain.
