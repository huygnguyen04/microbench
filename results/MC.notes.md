## Benchmark
Memory conflict misses: nine float streams whose bases are a multiple of the cache way size apart, read round-robin, so they compete for the same L1D sets ("Conflict Misses (tune to your cache arch. by adding more streams)").

## Expected (written before measuring)
- Layout (checked with nm on a static build of the same source on the M1): arr9, arr8, ..., arr1, arr sit in .bss in reverse order, 32 KB (8192 floats) apart, starting at 0x4a1900. 32 KB is a multiple of the M1's 16 KB way size (128 KB / 8 ways), so every array maps to the same L1D sets. ind = i & 127 touches only the first 512 B of each array = 4 lines of 128 B; 0x1900 is 128-byte aligned, so each stream uses sets 50-53. That is 9 lines per set in an 8-way set: 9 streams for 8 ways, the minimum that can conflict.
- Loop iterations per ROI: 8192 (i = 0..8191), each loading arr1[ind]..arr9[ind]; the 128-float window is swept 64 times. "Per iteration" = one execution of this loop body (9 loads). argc is unused by loop3.
- Compiled loop (gcc -S of the same source on the M1, before measuring): scalar, not vectorized (a float sum cannot be reassociated without -ffast-math): `and`, `add`, 9 `ldr s`, 9 `fadd s0`, `cmp`, `bne` = 23 instructions, 1 branch per iteration. So about 188,400 instructions and 8,192 branches per ROI.
- Mispredicts: about 0 per iteration; the exit after 8192 iterations is not learnable, so about 1-3 per ROI.
- Cycles: the 9 fadds form one serial chain through s0 (in-order FP sum), 3 cycles each on Firestorm, so about 27 cycles per iteration, about 221K per ROI. The loads do not depend on the chain, so out-of-order execution can overlap them: even if every load missed to L2 (~18 cycles), that is 9 independent misses per 27 cycles, well within ~109 in flight, so cycles should stay near 27 per iteration either way. IPC about 23 / 27 = 0.85.
- L1D load misses for the whole ROI: my main expectation is very few (about 10-50 cold, about 0 warm), not conflict misses. The arrays are never written, so on Linux every untouched .bss page is mapped by a read fault to the kernel's single shared zero page. arr1..arr8 lie in untouched pages, so their eight 512-byte windows are the same physical lines; with a physically tagged L1D they occupy one way per set, plus arr9, whose page also holds the end of .data (written by the loader and libc), so it is a real page. That is 2 physical lines per set, no conflict. Cold misses: about 4 lines for each of the two physical pages, plus a few for code and stack. If instead the arrays were backed by distinct pages, the cyclic 9-over-8 pattern would thrash: up to 73,728 misses with true LRU; with Firestorm's PLRU-like replacement maybe 30-60% of loads, tens of thousands. Even then, cycles would barely move (see above).
- Limit: the 27-cycle FP-add latency chain, not port throughput (9 loads per 27 cycles is far below 3 per cycle), branches, or cache misses.

## Changes
none. MC built and ran on ARM64 unchanged, and gcc kept the nine scalar loads per iteration. desc.txt's "tune to your cache arch" was deliberately not done (porting, not redesigning); what tuning would be needed is under "Expected vs measured".

## Compiled loop
loop3 (0x400c30-0x400c84 in the real build, read with objdump of the exact build on the M1, because run_m1.sh disassembles only a function named `loop` and results/MC.loop.s therefore holds just the call list): `and w0,w1,#0x7f`, `add w1`, 9 `ldr s,[xN, w0, sxtw #2]` (one per array), 9 `fadd s0,s0,sN` in source order, `cmp w1,#8192`, `b.ne` = 22 instructions and 1 branch per iteration. Scalar (no vectorization: the in-order float sum cannot be reassociated), no unrolling, all 73,728 loads present.
The counted `bl loop3` comes right after the two `__ioctl` calls (reset, start) and before the stop `__ioctl`, so it is inside the ROI (gcc put no copy between `_setjmp` and `__libc_longjmp`; the warm-up path jumps back to ROI_BEGIN() and reruns the same call). loop3 only reads, so warm and cold measure the same input. The code does what desc.txt describes (nine same-set streams, round-robin), but see below: on Linux the streams are not distinct physical memory.

## Counters that matter
- **l1d_load_misses** is the main one: the test worked when it is a large fraction of the 73,728 loads per ROI (thousands to tens of thousands), not a few. Here it is 1-13.
- **cycles** would show the cost of the conflict misses only if the loop were latency-sensitive to loads; with the serial 27-cycle fadd chain the loads are off the critical path, so cycles stay at about 27 per iteration with or without misses (confirmed below). instructions (22 per iteration) and branches (1) only confirm the loop ran as compiled.
- Not measured yet, by name only: L1D misses split by set or replacement-caused evictions, L2 load hits/accesses (to confirm misses are served by L2), and minor page faults (to show the zero-page mapping directly). L1 dTLB misses (0xc1) would confirm the 9 virtual pages add no TLB cost.

## Expected vs measured
Medians of 5 runs per counter group, CPU 7 at 2.988 GHz, no multiplexing. Per iteration = one execution of loop3's body (9 loads), 8,192 per ROI. Warm = one uncounted pass of the ROI first.

| Metric | Expected | Measured cold | Measured warm |
|---|---|---|---|
| Loop iterations per ROI | 8,192 | 8,192 | 8,192 |
| Instructions / iteration | 23 (miscounted; the listed instructions are 22) | 22.01 (180,267) | 22.01 (180,267) |
| Branches / iteration | 1 | 1.0006 (8,197) | 1.0006 (8,197) |
| Mispredicts / iteration | ~0 (1-3 per ROI) | 0.0001 (1) | 0.0001 (1) |
| Cycles / iteration | ~27 | 27.13 (222,235) | 27.13 (222,231) |
| L1D load misses per ROI | ~10-50 cold, ~0 warm (zero page); tens of thousands if real pages | 2 (runs 1-10) | 9 (runs 2-13) |
| IPC | ~0.85 | 0.81 | 0.81 |

- Instructions and branches match the compiled loop exactly (22 x 8,192 = 180,224, plus 43 for the call and counter start/stop), identical cold and warm. One mispredict per ROI (the loop exit). Cycles are 27.13 per iteration, the 9 x 3-cycle fadd chain, steady to within 0.4% over all 10 runs; warm-up changes nothing measurable (cold misses are already near 0).
- No conflict misses. Layout in the real build: arr9..arr1 at 0x4b1ad0 + k x 32 KB, page offset 0x1ad0, so each 512-byte window spans 5 lines (sets 53-57) and every set gets 9 virtual lines. But the arrays are never written, so arr1..arr8 lie in untouched .bss pages that the kernel maps (read fault, THP is madvise-only) to the one shared zero page: the 8 windows are the same physical lines. arr9 shares its page with the end of .data (file data ends at 0x4b18b4), a real page. So each set holds only 2 distinct physical lines, and the L1D (index from the page offset, physical tag) never has to evict. The ~2-9 misses are cold code/stack/zero-page lines.
- Confirmed with a throwaway variant on the M1 (temp folder, deleted; same build flags, same 0x02/0x8c/0xbf counters via M1ROI): the identical loop3, with main() writing 0 to all nine arrays before ROI_BEGIN() so each gets its own physical pages, measured 10,652-11,055 L1D load misses cold and 10,308-10,740 warm (about 14.5% of the 73,728 loads, roughly 3.7 misses per line per sweep), while cycles stayed at 221,340 (27.02 per iteration). The unmodified binary in the same session: 1-6 misses, 222,230 cycles. So the 9 streams do conflict once they are real memory, Firestorm's PLRU-like replacement keeps about 85% of loads hitting with 9 lines in 8 ways, and the fadd chain hides the misses completely (each L2 hit, ~18 cycles, overlaps the 27-cycle chain).
- Tuning that would be needed (not done): (1) give the arrays distinct physical pages by writing them before ROI_BEGIN() (a zeroing loop keeps the data unchanged); (2) for near-total thrashing despite PLRU, use well over 8 streams at a multiple of 16 KB apart, for example 16 streams 16 KB apart (2x the ways; at 1.25-1.5x the L1D still hits 30-40%); (3) to see the misses in cycles, remove the serial float chain (for example integer adds or several independent accumulators), so load latency rather than fadd latency limits the loop.

## Verdict
PROBLEM. The port itself is clean (builds unchanged, loop3 inside the ROI, counts match the compiled code exactly), but the benchmark does not cause conflict misses on the M1: the never-written arrays all alias the kernel's zero page, so the L1D sees 2 physical lines per set and measures 2-9 misses per ROI, and even with real pages the 9 streams give only ~10.7K misses (14.5%) that the 27-cycle fadd chain hides from the cycle count.

