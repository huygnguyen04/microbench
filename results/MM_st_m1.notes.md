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
- **cycles** per node visit is the main one: the time of one link of the chain. The test works if this is near DRAM latency plus translation (hundreds of cycles), not the ~6 cycles of the original's prefetched, L2-resident walk. Measured 361.
- **l1d_load_misses** per node is the second: 1.0 (one `_next` load per node; the store is not counted by 0xbf) shows that no link is served from L1D. instructions (3 per node) and branches (1) confirm the loop ran as compiled; mispredicts are the list exits.
- **0xc1 (L1 dTLB misses)**, measured in an extra run (below), not in the committed JSON: 1.97 per node. The store and the load of each node both count, and 98.7% of them miss the L1 dTLB (1 - 160/12,289 pages).
- Not measured, by name only: L1D store misses and dirty-line writebacks (the stores' own cost, invisible to 0xbf), L2 TLB misses / page walks, L2 misses and SLC/DRAM accesses.

## Expected vs measured
Medians of 5 runs per counter group (measure_on_m1.sh), CPU 7 at 2.988 GHz, no multiplexing. Per iteration = one node visit (one store, one `_next` load). MM_st_m1 has 2,097,154 visits per ROI; the original MM_st had 65,538, so per-iteration numbers are compared, and the per-ROI counts are in brackets. Warm = one uncounted pass of the ROI first.

| Metric | Original MM_st cold (results/MM_st.json) | Expected | Measured cold | Measured warm |
|---|---|---|---|---|
| Loop iterations (node visits) per ROI | 65,538 | 2,097,154 | 2,097,154 | 2,097,154 |
| Instructions / iteration | 3.0005 (196,648) | 3 (~6,291,500) | 3.00002 (6,291,497) | 3.00002 (6,291,496) |
| Branches / iteration | 1.0001 (65,546) | 1 (~2,097,162) | 1.000004 (2,097,162) | 1.000004 (2,097,162) |
| Mispredicts / iteration | 0.00003 (2) | ~0 (2-3) | 0.000001 (2) | 0.000001 (3) |
| Cycles / iteration | 6.29 (412,145) | ~300-390, best guess ~340 | **360.7** (756,448,827; 0.253 s) | **358.1** (750,880,136) |
| L1D load misses per ROI | 11,671 (0.18 per node) | ~2.10M (1 per node) | 2,095,020 (0.999 per node) | 2,095,022 (0.999 per node) |
| IPC | 0.48 | ~0.009 | 0.0083 | 0.0084 |

- The test now works: 361 cycles per node (121 ns), 57x the original's 6.3, with 1.0 L1D load miss per node instead of 0.18. Branches match the compiled loop exactly (2,097,154 + 8).
- **Instructions differ by one between the cold and warm medians (6,291,497 vs 6,291,496); check_dir.py flags this.** The 3 x 2,097,154 + 34 = 6,291,496 instructions of the compiled loop and counter code are the floor. Individual runs count 0-4 more: cold 6,291,496, 497, 496, 497, 500; warm 498, 496, 496, 496, 496. MM_m1 shows the same in one warm run (+4), and all 6 runs of the extra session below counted exactly 6,291,496. The ROI lasts ~0.25 s, long enough for timer and other interrupts to land in it, and the few extra user-mode instructions are probably counted around those interrupts (inferred; not page faults, since main() writes every node before the ROI). It is noise of at most 4 in 6.3M, not a difference in work.
- Cold and warm agree within 0.7% (cycles in both are bimodal, ~751M or ~756M per run). As in MM_m1, neither the link pass (cold) nor the warm-up pass leaves anything the counted walk can use.
- **TLB (extra run, not committed: same build, `M1ROI_EVENTS=0x02,0x8c,0xc1`, CPU 7 under the m1lab lock, 3 cold and 3 warm runs, temp folder deleted):** 4,141,060 L1 dTLB misses per ROI cold, 4,140,730 warm (1.97 per node), with 750.2M-752.4M cycles. The translation cost is the same as in MM_m1: about 25-30 cycles per node (~8% of 361), mostly page walks, since ~75% of the 12,289 pages are outside the ~3,000-entry L2 TLB (see results/MM_m1.notes.md for how this was estimated).
- **Compared with MM_m1 (same list, same order, load instead of store):** MM_st_m1 is *faster*: 360.7 vs 386.3 cycles per node cold (-6.6%), 358.1 vs 385.7 warm. That is the opposite of my expectation (0-5% slower) and of the originals (MM_st 6.3 vs MM 5.9). It is not because MM_st_m1 has no val load: a next-only variant of MM_m1 (loop() without `t+=cur->val`, measured in the same extra session) took 382 cycles per node, close to MM_m1. So adding the store to each node makes the `_next` chain about 22 cycles per node faster than a bare chase of the same list. The counters do not show why. One possibility (a guess, not tested): the store miss is handled by a path that requests the node's lines from L2/DRAM earlier, or with higher priority, than the load miss does. The dirty-line writebacks (~1.2 GB/s) clearly do not slow it down.

## Verdict
OK WITH NOTES. On the M1, MM_st_m1 is the non-cache-resident store-and-chase walk that desc.txt describes: 361 cycles per node (DRAM latency plus ~25-30 cycles of address translation) and 1.0 L1D load miss per node, cold and warm alike, against 6.3 cycles and 0.18 misses for the original. Notes: the cold and warm instruction medians differ by 1 (interrupt noise, explained above), and with stores the walk is ~7% faster per node than MM_m1's, for a reason the counters do not show.
