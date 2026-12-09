## Benchmark
Conflict misses with stores: nine float arrays whose bases are a multiple of the cache way size apart, written round-robin, so their lines compete for the same L1D sets ("Confict Misses with Stores (tune to your cache arch)"); the store-only sibling of MC.

## Expected (written before measuring)
- Layout (nm of a static build of the same source with the same flags on the M1, temp folder deleted): identical to MC. arr9, arr8, ..., arr1, arr sit in .bss in reverse order, 32 KB (8192 floats) apart, arr9 at 0x4b1ad0. 32 KB is a multiple of the M1's 16 KB way size (128 KB / 8 ways), so all nine streams map to the same L1D sets. ind = i & 127 touches only the first 512 B of each array; at page offset 0x1ad0 that window spans 5 lines of 128 B (sets 53-57), so every one of those sets gets 9 lines for 8 ways: the minimum that can conflict. arr is never used.
- Loop iterations per ROI: 8192 (i = 0..8191), each storing (float)i to arr1[ind]..arr9[ind]; the 128-float window is swept 64 times. "Per iteration" = one execution of this loop body (9 stores). argc is unused by loop3.
- Compiled loop (gcc -S of the same source on the M1, before measuring): scalar, not vectorized: `scvtf`, `and`, `add`, 9 `str s31,[xN, w0, sxtw 2]`, `cmp`, `bne` = 14 instructions, 1 branch per iteration. So about 114,700 instructions (8192 x 14 plus ~40 for the call and counter start/stop) and about 8,197 branches per ROI.
- Mispredicts: about 0 per iteration; only the loop exit, about 1-3 per ROI.
- Difference from MC that matters: the stores give every written page its own physical page. In the cold run arr8..arr1 lie in .bss pages nobody has touched (arr9's page also holds the end of .data, so it is already real), so the first store to each of them inside the ROI takes a write page fault: about 8 faults per cold ROI, all in the first iteration. The fault handling (allocating and zeroing a 16 KB page) is kernel time and is not counted (user mode only), but it can leave L1D/TLB state disturbed. In the warm run the uncounted pass takes the faults. After the faults the nine windows are nine distinct physical lines per set, so unlike MC the 9-over-8 conflict is real (MC's throwaway variant with written arrays measured ~14.5% of loads missing with Firestorm's PLRU-like replacement, so I expect roughly 10K store misses per ROI here, about 1.3 per iteration, each also writing back a dirty line to L2).
- L1D load misses for the whole ROI: about 0-10 cold, about 0 warm. The loop has no loads at all, and l1d_load_misses counts loads only, so the store conflict misses will not appear in it. Only cycles can show their cost.
- Cycles: with all stores hitting, the limit is store throughput, 9 stores at 2 per cycle = 4.5 cycles per iteration (about 37K per ROI); scvtf/and/add are off any long chain. With ~1.3 store misses per iteration, each an RFO from L2 (~18 cycles), the store queue (~54 entries, about 6 iterations of stores) drains more slowly; if the L1D overlaps a few store misses I expect about 6-10 cycles per iteration (about 50-80K per ROI). IPC about 14 / 4.5 = 3.1 if no misses cost anything, about 1.4-2.3 if they do. Warm should be about the same as cold (the conflict repeats every sweep; only the 8 page faults and a few first-touch misses move to the warm-up pass).
- Limit: store throughput (2 stores per cycle), possibly stretched by store conflict misses draining from the store queue; not branches, not loads, not a latency chain.

## Changes
none. MCS built and ran on ARM64 unchanged, and gcc kept the nine scalar stores per iteration. desc.txt's "tune to your cache arch" was deliberately not done (sizes, strides and stream counts unchanged); as it stands the layout already conflicts on the M1 (see below).

## Compiled loop
loop3 (0x400be0 in the real build; results/MCS.loop.s holds only the call list because run_m1.sh disassembles a function named `loop`, so loop3 was read with gcc -S and objdump of identical builds on the M1): `scvtf s31,w1`, `and w0,w1,127`, `add w1`, 9 `str s31,[xN, w0, sxtw 2]` (one per array, arr1..arr9), `cmp w1,8192`, `b.ne` = 14 instructions, 1 branch per iteration; scalar, no unrolling, all 73,728 stores present (gcc did not drop the repeated overwrites).
The counted `bl loop3` comes right after the two `__ioctl` calls (reset, start) and right before `bl m1_roi_end` (stop), so it is inside the ROI; the warm-up pass jumps back from `m1_roi_end` to ROI_BEGIN() and reruns the same call (the first measurement used the older m1_roi.h, where gcc placed a separate copy between `_setjmp` and `__libc_longjmp`). loop3 writes the arrays but its result never depends on them, and it writes the same values every pass, so warm and cold measure the same work. It does what desc.txt describes: nine same-set store streams, round-robin.

## Counters that matter
- **l1d_store_misses** is the direct measure of this test: 10,717 cold, 10,724 warm, 14.5% of the 73,728 stores, 1.31 per iteration. That is the same miss rate MC's real-pages load copy showed for 9 lines over 8 ways (~14.5%), so Firestorm's replacement treats the store streams like the load streams; the difference is the cost (below).
- **cycles** shows that cost: 16.7 cycles per iteration, versus the store-throughput floor of 4.5-5 (9 stores at 2 per cycle) and 5.0 for the same loop with the conflict removed (throwaway variant below). 11.7 extra cycles / 1.31 store misses = about 8.9 cycles per counted store miss.
- **l1d_writebacks**: 5,794 cold, 5,791 warm dirty 64 B halves, 0.54 per counted store miss. If every counted miss evicted a dirty line there would be at least one half per miss. Inferred, not determined: part of the counted misses are second stores to a line whose refill is still under way (COUNTERS.md: those usually count again; here the next store to each line comes one iteration, ~17 cycles, later), and the rest of the dirty data stays in L1D or leaves later.
- Exact counts match loop3: simd_stores = 73,728 = 9 `str s` x 8,192, cold and warm; int_stores 3 and int_loads 4 are the ROI code alone; taken_branches 8,196 = 8,191 taken `b.ne` + 5. **l1d_load_misses** reads 0 (the loop has no loads). instructions (14 per iteration) and branches (1) confirm the loop ran as compiled; mispredicts are 1 cold, 6 warm (all conditional).
- data_table_walks 53 cold, 0 warm: inferred to come with the 8 write faults inside the cold ROI (as in MC, MIM and MIM2). Not measured, by name only: store-queue-full stall cycles, L2 accesses, minor page faults.

## Expected vs measured
Medians of 5 runs per counter group (9 groups), CPU 7 at 2.988 GHz, branch predictor scrubbed before each run, no multiplexing. Per iteration = one execution of loop3's body (9 stores), 8,192 per ROI. Warm = one uncounted pass of the ROI first.

| Metric | Expected | Measured cold | Measured warm |
|---|---|---|---|
| Loop iterations per ROI | 8,192 | 8,192 | 8,192 |
| Instructions / iteration | 14 | 14.007 (114,743) | 14.006 (114,735) |
| Branches / iteration | 1 | 1.0009 (8,199) | 1.0009 (8,199) |
| Mispredicts / iteration | ~0 (1-3 per ROI) | 0.0001 (1) | 0.0007 (6) |
| Cycles / iteration | 4.5 if all hit; ~6-10 with conflict misses | 16.79 (137,557) | 16.70 (136,780) |
| L1D store misses per ROI | ~10K (~1.3 per iteration) | 10,717 (14.5% of 73,728 stores) | 10,724 (14.5%) |
| L1D writebacks (64 B halves) per ROI | ~one dirty line per miss | 5,794 | 5,791 |
| SIMD stores (simd_stores) per ROI | 73,728 | 73,728 | 73,728 |
| L1D load misses per ROI | ~0-10 cold, ~0 warm (no loads) | 0 | 0 |
| IPC | ~3.1 if no miss cost; ~1.4-2.3 with misses | 0.83 | 0.84 |

Re-measured 2026-12-08 with 9 counter groups and the scrub (results/COUNTERS.md); previous medians: cold 137,469 cycles, 1 mispredict; warm 136,423 cycles, 1 mispredict (unscrubbed, older m1_roi.h). Instructions +13 and branches +2 come from the warm-up fix in m1_roi.h (the out-of-line `m1_roi_end` call, visible in results/MCS.loop.s); warm mispredicts 1 -> 6 come with the scrub; cycles moved by less than 0.3%.

- Instructions and branches match the compiled loop exactly (14 x 8,192 = 114,688, plus 47-55 for the call and counter start/stop). Cold has exactly 8 more instructions than warm: one per page fault (they are not stores: simd_stores is 73,728 cold and warm). The cold ROI takes the 8 write faults on arr8..arr1's untouched .bss pages (arr9's page is already real); throwaway variants confirm the count: 7 extra with only arr1..arr7 stored, 9 extra when the unused `arr` is stored too, 0 extra when main() writes the arrays before ROI_BEGIN(). The fault handling itself is kernel time and not counted, and it costs nothing visible in user cycles (the pre-written variant measured 136.4-136.8K cold, the same as warm).
- Cycles are 3.7x my all-hit estimate and well above my conflict guess: the conflict is real and expensive. Throwaway variants on the M1 (temp folder, deleted; same flags, counters 0x02/0x8c/0xbf, CPU 7 under the m1lab lock; cold and warm about equal in each):

  | Variant (only change) | Lines per set | Cycles / ROI | Cycles / iteration |
  |---|---|---|---|
  | unchanged MCS | 9 | 136-137K | 16.7 |
  | ASIZE 8192+32 (each array shifted one 128 B line, so the windows land in different sets) | <= 5 | 39-42K | 5.0 |
  | arr9 store removed (8 streams) | 8 | 43-44K | 5.4 (8 stores: floor 4) |
  | arr9, arr8 removed (7 streams) | 7 | 37-38K | 4.6 (floor 3.5) |
  | `arr` stored too (10 streams) | 10 | 277-294K | 35.4 |

  So with 8 or fewer lines per set the loop runs at about the 2-stores-per-cycle limit, and the ninth stream adds about 11.7 cycles per iteration (a tenth more than doubles that). Unlike MC, where the never-written arrays shared the zero page, stores give each array its own physical page, so the L1D really holds 9 distinct lines per set. And unlike MC's throwaway variant, where a 27-cycle fadd chain hid the misses, this loop has no other work: once the ~54-entry store queue (about 6 iterations) is full, every store that misses has to wait for its line (an RFO from L2, plus a dirty writeback of the victim), so the miss cost shows directly in cycles (the store-queue mechanism is an inference). The store-miss counter now splits the 11.7 cycles: 1.31 counted misses per iteration (my guess was ~1.3) at about 8.9 cycles each, so PLRU does no worse for stores than for loads; each store miss is simply barely overlapped (MC_m1's load misses cost about 0.4-0.7 cycles each).
- Warm-up changes nothing that matters (cycles -0.6%, store misses the same, the 8 page-fault instructions move to the uncounted pass): the conflict repeats on every 128-iteration sweep, so it is a steady-state effect, not a cold one.
- Tuning: not needed for the M1 for conflicts to occur. 32 KB spacing is a multiple of the 16 KB way size and 9 streams exceed the 8 ways, and the stores make the pages real. More streams would make the test stronger (not done; 10 already doubles the cost, 35 cycles per iteration).

## Verdict
**OK.**
OK criterion (from "Confict Misses with Stores (tune to your cache arch)" and the code's same-set arrays; the 10% thresholds are an assumption of "clearly present"): (1) loop3 inside the ROI stores to more distinct same-set lines than the L1D's 8 ways, on real memory; (2) >= 10% of the stores miss L1D in warm runs; (3) warm cycles per iteration >= 10% above the same stores without the conflict.
- (1) pass: 9 store streams 32 KB apart in sets 53-57 (simd_stores 73,728 = 9 x 8,192 inside the ROI); the stores give every array its own pages.
- (2) pass: l1d_store_misses 14.5% cold (10,717) and warm (10,724).
- (3) pass: 16.79 cold, 16.70 warm cycles per iteration, versus 5.0 with each array shifted one line (throwaway variant).

Changed from OK WITH NOTES: its only caveat was that no counter counted store misses, and l1d_store_misses now measures them; all three conditions pass. The port is clean (builds unchanged, loop3 inside the ROI, counts match the compiled code down to simd_stores = 73,728) and the nine store streams conflict in the M1's L1D: 10,717 store misses per ROI cold, 10,724 warm (14.5% of stores), and 16.7 cycles per iteration versus 5.0 with the same stores spread over different sets, about 8.9 cycles per store miss.
