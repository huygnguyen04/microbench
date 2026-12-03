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
The counted `bl loop3` comes right after the two `__ioctl` calls (reset, start) and before the stop `__ioctl`, so it is inside the ROI (gcc also placed a copy between `_setjmp` and `__libc_longjmp`, which is fine). loop3 writes the arrays but its result never depends on them, and it writes the same values every pass, so warm and cold measure the same work. It does what desc.txt describes: nine same-set store streams, round-robin.

## Counters that matter
- **cycles** is the main one here: the test worked when cycles per iteration sit well above the store-throughput floor of 4.5-5 (9 stores at 2 per cycle). Measured 16.7, versus 5.0 for the same loop with the conflict removed (throwaway variant below).
- **l1d_load_misses** is structurally blind to this test: the loop has no loads, and the counter counts loads only, so it reads 0 whether or not the stores conflict. instructions (14 per iteration) and branches (1) only confirm the loop ran as compiled; mispredicts are 1 per ROI.
- Not measured yet, by name only: L1D store misses (the direct measure of this test), L1D dirty-line writebacks / L2 accesses (each conflict miss is an RFO plus a writeback), store-queue-full stall cycles, and minor page faults. L1 dTLB misses (0xc1) would only confirm that the 9 pages add no TLB cost.

## Expected vs measured
Medians of 5 runs per counter group, CPU 7 at 2.988 GHz, no multiplexing. Per iteration = one execution of loop3's body (9 stores), 8,192 per ROI. Warm = one uncounted pass of the ROI first.

| Metric | Expected | Measured cold | Measured warm |
|---|---|---|---|
| Loop iterations per ROI | 8,192 | 8,192 | 8,192 |
| Instructions / iteration | 14 | 14.005 (114,730) | 14.004 (114,722) |
| Branches / iteration | 1 | 1.0006 (8,197) | 1.0006 (8,197) |
| Mispredicts / iteration | ~0 (1-3 per ROI) | 0.0001 (1) | 0.0001 (1) |
| Cycles / iteration | 4.5 if all hit; ~6-10 with conflict misses | 16.78 (137,469) | 16.65 (136,423) |
| L1D load misses per ROI | ~0-10 cold, ~0 warm (no loads) | 0 | 0 |
| IPC | ~3.1 if no miss cost; ~1.4-2.3 with misses | 0.83 | 0.84 |

- Instructions and branches match the compiled loop exactly (14 x 8,192 = 114,688, plus ~34-42 for the call and counter start/stop). Cold has exactly 8 more instructions than warm: one per page fault. The cold ROI takes the 8 write faults on arr8..arr1's untouched .bss pages (arr9's page is already real); throwaway variants confirm the count: 7 extra with only arr1..arr7 stored, 9 extra when the unused `arr` is stored too, 0 extra when main() writes the arrays before ROI_BEGIN(). The fault handling itself is kernel time and not counted, and it costs nothing visible in user cycles (the pre-written variant measured 136.4-136.8K cold, the same as warm).
- Cycles are 3.7x my all-hit estimate and well above my conflict guess: the conflict is real and expensive. Throwaway variants on the M1 (temp folder, deleted; same flags, counters 0x02/0x8c/0xbf, CPU 7 under the m1lab lock; cold and warm about equal in each):

  | Variant (only change) | Lines per set | Cycles / ROI | Cycles / iteration |
  |---|---|---|---|
  | unchanged MCS | 9 | 136-137K | 16.7 |
  | ASIZE 8192+32 (each array shifted one 128 B line, so the windows land in different sets) | <= 5 | 39-42K | 5.0 |
  | arr9 store removed (8 streams) | 8 | 43-44K | 5.4 (8 stores: floor 4) |
  | arr9, arr8 removed (7 streams) | 7 | 37-38K | 4.6 (floor 3.5) |
  | `arr` stored too (10 streams) | 10 | 277-294K | 35.4 |

  So with 8 or fewer lines per set the loop runs at about the 2-stores-per-cycle limit, and the ninth stream adds about 11.7 cycles per iteration (a tenth more than doubles that). Unlike MC, where the never-written arrays shared the zero page, stores give each array its own physical page, so the L1D really holds 9 distinct lines per set. And unlike MC's throwaway variant, where a 27-cycle fadd chain hid the misses, this loop has no other work: once the ~54-entry store queue (about 6 iterations) is full, every store that misses has to wait for its line (an RFO from L2, plus a dirty writeback of the victim), so the miss cost shows directly in cycles. Without a store-miss counter I cannot split the 11.7 cycles into number of misses x cost per miss; my guess of ~1.3 misses per iteration (MC's 14.5% load miss rate) would mean ~9 serialized cycles per miss, so either PLRU does worse for stores or each miss is barely overlapped.
- Warm-up changes nothing that matters (cycles -0.8%, the 8 page-fault instructions move to the uncounted pass): the conflict repeats on every 128-iteration sweep, so it is a steady-state effect, not a cold one.
- Tuning: not needed for the M1 for conflicts to occur. 32 KB spacing is a multiple of the 16 KB way size and 9 streams exceed the 8 ways, and the stores make the pages real. What would make the test stronger or easier to read (not done): more streams (10 already doubles the cost, 35 cycles per iteration), and a store-miss counter instead of l1d_load_misses to count the misses directly.

## Verdict
OK WITH NOTES. The port is clean (builds unchanged, loop3 inside the ROI, counts match the compiled code) and the nine store streams do conflict in the M1's L1D: 16.7 cycles per iteration versus 5.0 with the same stores spread over different sets. But none of our five counters counts store misses (l1d_load_misses reads 0 because the loop has no loads), so the conflict is visible only in cycles, and the throwaway variants are what show that cycles reflect conflicts.
