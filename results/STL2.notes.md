## Benchmark
Store bandwidth/latency with an L2-resident footprint: a 16-bit LFSR picks which 16-byte struct of a 1 MB array to store into next, 4,096 times ("Repeatedly store, L2 Cache Resident").

## Expected (written before measuring)
- Layout and code (gcc 16.2.1 -O3 static build of the same source with the same flags on the M1, temp folder deleted, before measuring): `arr` is 65,536 x 16-byte structs = 1 MB in .bss at 0x4b1ad0..0x5b1ad0. loop() is 7 instructions per iteration: `sbfx x2,x1,#0,#1`, `subs w3,w3,#1` (count, a down-counter from 4096), `and w2,w2,w5` (0xB400), `eor w1,w2,w1,lsr #1` (the LFSR step), `ubfiz x2,x1,#4,#31` (index x 16), `str w1,[x4,x2]` (arr[lfsr].p1 = lfsr), `b.ne`. One scalar 32-bit `str` per iteration: no stp, no vector store, no memset call, no unrolling. None of the stores can be dropped as overwritten (gcc cannot know the LFSR indices are distinct, and they are: the first 4,096 values of a maximal-length LFSR). After the loop, one load, `ldr w0,[x4,x0]` = arr[zero].p1 (zero = argc & 10000 = 0, so arr[0], which no store writes).
- Loop iterations per ROI: 4,096 ("per iteration" = one execution of the do-while body = one store). About 28,700 instructions (7 x 4,096 plus ~35 for the call and counter start/stop) and about 4,100 branches per ROI.
- Footprint (Python replay of the same LFSR and addresses): the 4,096 stores touch 3,324 distinct 128-byte lines = 415 KB, 3.2x the L1D and well inside the 12 MB L2, in an order with no useful locality (772 stores go to a line already written earlier in the same pass). A per-set LRU model of the 128 KB, 8-way L1D gives 3,705 line misses in the first pass and 3,644 in the second: warm-up does not help, because the second pass revisits lines in the same order and the L1D holds only the last ~1,000 of them. So about 0.9 store misses per iteration, cold and warm, each a read-for-ownership from L2 (~16-18 cycles) plus, once the L1D is full, a dirty-line writeback.
- Page faults: the 1 MB spans 65 16 KB pages; the first shares 0x4b0000-0x4b4000 with .data and the last shares with later .bss, the 63 in between are untouched. All 65 are stored to (the last new page is first hit at store #438), so a cold ROI takes 63 write page faults: about 63 extra counted instructions cold (one per fault, as MCS and ML2 saw) and some user cycles for each (MC estimated ~110). Warm takes them in the uncounted pass. No zero-page problem: the ROI writes the array, so each page gets its own physical page at the first store (step 3d does not apply; the one load reads arr[0] on the real .data page). The ROI writes arr but its stores and its result never depend on arr's contents, so warm and cold run the same work (step 3c: comparable).
- Mispredicts: about 0 per iteration; only the loop exit, about 1-3 per ROI.
- Cycles: the only dependent chain is the LFSR, sbfx -> and -> eor = about 3 cycles per iteration (the store, the ubfiz and the counter are off the chain; 1 store per 3 cycles is far below the 2-per-cycle store limit). That is the floor: about 12.3K cycles per ROI, IPC 2.3. The store misses add to it unless the core overlaps their RFOs: fully serialized at L2 latency they would add about 0.9 x 17 = 15 cycles per iteration; with a ~54-entry store queue (~54 iterations of stores, about 50 misses in flight at most) they should overlap well, but MCS suggests Firestorm overlaps store misses poorly. My estimate: about 8 cycles per iteration (range 3-18), about 33K cycles per ROI, IPC about 0.9. Cold about the same as warm plus the page-fault cost (maybe ~5-7K cycles); the kernel zeroes each faulted page, which should leave its lines in L2, so cold stores should also find their lines in L2 rather than DRAM.
- L1D load misses for the whole ROI: about 1-10 cold, about 0-1 warm. The loop has no loads; only the final arr[0] load and the call/counter code load anything. l1d_load_misses counts loads only, so the ~3,700 store misses that this benchmark is about will not appear in it; only cycles can show their cost.
- Limit: store misses to L2 (RFO latency and how many can overlap), on top of a 3-cycle LFSR chain; not branches, not loads, not port throughput.

## Changes
none. STL2 built and ran on ARM64 unchanged, and gcc kept one scalar 32-bit store per iteration (no stp, no vector store, no memset call, no dropped stores). Throwaway copies used for the probes below were measured and then deleted (not committed).

## Compiled loop
loop() at 0x400c40-0x400c58: `sbfx`, `subs` (down-counter), `and` (0xB400), `eor w1,w2,w1,lsr #1` (the LFSR step), `ubfiz x2,x1,#4,#31` (index x 16), `str w1,[x4,x2]` (arr[lfsr].p1), `b.ne` = 7 instructions, 1 branch and 1 store per iteration, scalar, not unrolled; then one `ldr` of arr[zero].p1 after the loop.
The counted `bl loop` comes right after the two `__ioctl` calls (reset, start) and right before `bl m1_roi_end`, so it is inside the ROI. All 4,096 stores are present and go to 4,096 distinct structs in 3,324 distinct lines (415 KB), so the access pattern is what desc.txt says: repeated stores over an L2-resident, L1D-exceeding footprint. The stored values and the result never depend on arr's contents, so warm and cold run the same work.

## Counters that matter
- **cycles** is the only one of our five that can show this test: if store misses to L2 cost the core anything, cycles per iteration rise above the floor of the LFSR chain (measured 4.0 with no store at all, 4.15 with the same stores kept inside 64 KB of the L1D). Measured 4.16 warm: the store misses, if they happen, cost nothing visible.
- **l1d_load_misses** is structurally blind to it: the loop has no loads and the counter counts loads only (4-5 per ROI, from the final arr[0] load and counter-code lines that the stores evicted; probes without the 415 KB footprint read 0). instructions (7 per iteration) and branches (1) only confirm the loop ran as compiled; mispredicts are 1-2 per ROI.
- What the store side would need, by name only: an L1D store-miss event (the direct measure of whether the ~3,700 stores per ROI miss L1D and go to L2), L1D dirty-line writebacks and L2 accesses/hits (to show the RFOs are served by L2 and not the SLC or DRAM), store-queue-full or store-buffer stall cycles (to show whether the misses ever back up into the core), and minor page faults (the 63 cold first-touch faults). L1 dTLB misses (0xc1) would only confirm that the 65 pages fit the dTLB.

## Expected vs measured
Medians of 5 runs per counter group, CPU 7 at 2.988 GHz, no multiplexing. Per iteration = one execution of the do-while body (one store), 4,096 per ROI. Warm = one uncounted pass of the ROI first.

| Metric | Expected | Measured cold | Measured warm |
|---|---|---|---|
| Loop iterations per ROI | 4,096 | 4,096 | 4,096 |
| Instructions / iteration | 7 (+63 per ROI cold for page faults) | 7.0247 (28,773) | 7.0093 (28,710) |
| Branches / iteration | 1 | 1.0017 (4,103) | 1.0017 (4,103) |
| Mispredicts / iteration | ~0 (1-3 per ROI) | 0.0002 (1; all runs 1) | 0.0005 (2; all runs 2) |
| Cycles / iteration | ~8 (range 3-18; floor 3) | 5.52 (22,616) | 4.16 (17,023) |
| L1D load misses per ROI | ~1-10 cold, ~0-1 warm (no loads in the loop) | 4 | 5 |
| IPC | ~0.9 (2.3 at the floor) | 1.27 | 1.69 |

- Instructions and branches match the compiled loop exactly: 7 x 4,096 = 28,672, plus 38 warm for the call and counter start/stop; 4,103 branches. Cold has exactly 63 more instructions than warm in every run, one per write page fault on the 63 untouched .bss pages of arr, as predicted (and as MCS and ML2 saw).
- Throwaway probes on the M1 (copies of STL2 measured with measure_on_m1.sh, cold and warm, then deleted; medians of 5):

  | Probe (only change) | Footprint | Instructions | Cycles / ROI | Cycles / iteration |
  |---|---|---|---|---|
  | committed STL2, warm | 3,324 lines, 415 KB | 28,710 | 17,023 | 4.16 |
  | index masked with `& 0xFFF` (gcc folds it into the ubfiz, still 7 instructions), warm | 64 KB, fits L1D | 28,710 | 16,982 | 4.15 |
  | store replaced by an empty asm that keeps lfsr live (5 instructions), cold = warm | none | 20,515 | 16,416 | 4.01 |
  | memset(arr) before ROI_BEGIN() (pre-faulted), cold = warm | 415 KB | 28,710 | 16,984 | 4.15 |

  So the loop is limited by the LFSR chain, which is 4 cycles per iteration, not the 3 I assumed (probably the `eor` with a shifted operand takes 2 cycles; inferred, not measured). The stores add about 0.14 cycles per iteration, and it makes no difference whether they stay in a 64 KB L1D-resident window or spread over 415 KB, where (by the footprint and the LRU model) about 3,700 of them must miss L1D. At one store per 4 cycles the M1 overlaps the RFOs to L2 completely; the store queue never fills. My expected 8 cycles per iteration was wrong in both parts: the floor is higher (4, not 3) and the store misses cost about nothing, not ~5.
- Cold vs warm: cold is 5,593 cycles slower (1.37 cycles per iteration), about 89 user cycles for each of the 63 page faults; the pre-faulted probe runs cold at the warm speed (16,984), so the gap is the faults, not cache state. The masked probe (4 faults) is 391 cycles slower cold, also about 98 per fault. Warm-up does not reduce the store misses (the second pass revisits the 3,324 lines in the same order, so the L1D still holds only the last ~1,000), and nothing else is left to warm: L1D load misses are 4 cold and 5 warm (the final arr[0] load and a few counter-code lines evicted by the stores). Warm has 2 mispredicts in every run instead of 1, as MC, EM5 and EF show; cause not determined (the probes showed 1 warm).

## Verdict
OK WITH NOTES. The port is clean (builds unchanged, loop inside the ROI, one scalar store per iteration, counts match the compiled code; a cold ROI also takes 63 first-touch write faults, which add 63 instructions and about 5.6K cycles that warm-up removes). The stores do cover an L2-resident 415 KB footprint as desc.txt intends, but none of our five counters counts store misses, and cycles cannot show them either: the M1 hides one L2 store miss per 4-cycle LFSR step completely (4.16 cycles per iteration versus 4.15 with the stores kept in the L1D and 4.01 with no stores), so on the M1 this benchmark measures the LFSR chain, not store misses.
