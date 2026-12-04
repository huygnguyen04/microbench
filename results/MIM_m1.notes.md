## Benchmark
M1 version of MIM: memory-level parallelism of eight independent load streams that all miss L1D and are served by L2, with the lines spread evenly over the L1D sets so the misses are capacity misses, not set conflicts ("8 Streams independent memory access, no conflicts"); designed as a matched pair with MIM2_m1.

## Expected (written before measuring)
- Source: arr is 327,680 ints (1.25 MB, 128-byte aligned), memset to 0 in main() before ROI_BEGIN(), so all 80-81 of its 16 KB pages are real. loop(zero) runs ITERS = 32 passes (iter = 0..31, zero = 0 for argc = 1); each pass walks i = iter, iter+1280, ... < 327,680 (256 inner iterations) and adds arr[i + j*160], j = 0..7. So 8,192 inner iterations per ROI, 8 loads each: 65,536 int loads. Element arr[iter + 160m] (m = 0..2,047) is in line 5m of arr for every pass (640 m + 4 iter bytes, 4 iter < 128), so each pass touches the same 2,048 lines (256 KB), 640 B apart, and the next pass moves 4 bytes along inside each line.
- Set mapping: line 5m goes to set (5m + c) mod 128; 5 is odd, so the 2,048 lines fill all 128 sets with exactly 16 each (checked with a short script). 256 KB of lines cycling through a 128 KB L1D: with LRU every load misses; with Firestorm's replacement I expect nearly all to miss too, since MIM's real-pages copy (also 16 lines per used set, cycled) missed on 99.6% of loads. MC's 9-over-8 case (85% hits) is the warning that a set only slightly over its ways can keep lines; 16 over 8 should not.
- Compiled loop (gcc -S of loop() with the same flags on the M1, before measuring, temp folder deleted): scalar, not vectorized. Inner loop .L54: 8 `ldr w` (`[x2]` and seven `[x2, xN, lsl 2]`), 8 `add w0,w0,...` into t (one serial chain), `add w3,w3,1280` (index counter), `add x2,x2,5120`, `cmp`, `ble` = 20 instructions and 1 branch per inner iteration (MIM had 19: it compared against an end pointer instead of keeping an index). Each pass adds 16 setup and 11 control instructions (27) and 1 branch.
- "Per iteration" below = one inner iteration (8 loads), 8,192 per ROI.
- Instructions: 20 per iteration; 8,192 x 20 + 32 x 27 + ~70 (prologue, call, counter start/stop) = about 164,800 per ROI (20.1 per iteration).
- Branches: 1 per iteration; 8,192 + 32 + ~8 = about 8,232 per ROI (1.005 per iteration).
- Mispredicts: about 0 per iteration; the 256-trip inner exit, 32 times per ROI, may or may not be learned: 1-33 per ROI (MIM: 33 committed, 1-2 in its real-pages copy).
- L1D load misses per ROI: about 65,000 (99% of 65,536), cold and warm alike, because the steady state misses every pass; the memset leaves the end of arr in L1D, but the first pass evicts it before it reaches it. Possible exception: if the L1D prefetcher follows the constant 640 B stride far enough ahead, loads would hit prefetched lines and the count would drop; MIM's 512 B stride was not helped (99.6% misses), so I do not expect it.
- Cycles: the add chain allows 8 cycles per iteration and the 8 loads need 2.7 at 3 per cycle; MIM's real-pages copy ran 8 misses per iteration at 16.0 cycles per iteration (2 cycles per L2 line, about 9 misses in flight), so about 16 cycles per iteration: 8,192 x 16 = about 131K cycles per ROI (44 us), cold and warm alike. Not 8 x 17 = 136 per iteration: the 8 misses are independent and overlap. TLB: 81 pages, within the ~160-entry L1 dTLB, so no TLB cost expected.
- IPC about 20 / 16 = 1.25.
- Limit: L1D miss handling, either the number of outstanding L1D misses or the L2-to-L1D fill rate (one 128-byte line per about 2 cycles); the counters cannot tell which. Not the add chain, branches or set conflicts.

## Changes
New directory MIM_m1, copied from MIM; MIM and its results are unchanged. Differences from MIM, and why:
- arr is written (`memset(arr, 0, sizeof arr)`, plus `#include <string.h>`) in main() before ROI_BEGIN(). MIM never writes arr, so 15 of its 17 pages were the kernel's shared zero page and the ROI made 214 L1D misses cold, 0 warm (results/MIM.notes.md). The loaded values stay 0, as in MIM.
- Stream spacing 160 ints (640 B, 5 lines) instead of 128 ints (512 B, 4 lines), now through the existing STEP macro (`arr[i+j*STEP]`, inner step `8*STEP` = 1,280 ints instead of 1,024). With 4-line spacing MIM's lines used only every 4th of the 128 L1D sets, 16 lines per 8-way set, so its misses were set conflicts while desc.txt says "no conflicts". An odd line spacing spreads the 2,048 lines touched per pass over all 128 sets, exactly 16 each.
- ASIZE 327,680 ints (1.25 MB, 81 pages of 16 KB) instead of 65,536 (256 KB), so each pass touches 256 KB of lines, twice the 128 KB L1D: the misses are capacity misses served by L2 (12 MB), and the pages fit the ~160-entry L1 dTLB. Same per-set pressure (16 lines over 8 ways) as MIM's real-pages copy, which missed on 99.6% of loads. The inner loop runs 256 times per pass instead of 64, so the ROI has 8,192 iterations instead of 2,048; ITERS (32) and the 8 loads per iteration are unchanged.
- arr is `__attribute__((aligned(128)))`, so each stream stays in one line for all 32 passes (iter moves 4 B per pass) and the set mapping does not depend on the linker (it placed arr at 0x4b1b80, 128-byte aligned; MIM's arr started 80 B into a line).
- Comment at the top of bench.c and a line appended to desc.txt saying this is the M1 version and why.
- MIM2_m1 was designed together with this directory: identical sizes, spacing, alignment and setup, only MIM2's two coalescing offsets differ.

## Compiled loop
loop() at 0x400c20 (results/MIM_m1.loop.s): inner loop 0x400cb0-0x400cfc is 8 `ldr w` (`[x2]` and seven `[x2, xN, lsl #2]` with offsets 160..1120 ints), 8 `add w0,w0,...` (one serial chain through t), `add w3,w3,#0x500`, `add x2,x2,x13` (5,120 B), `cmp`, `b.le` = 20 instructions, 1 branch, the same as the gcc -S output before measuring; each of the 32 passes adds 27 setup and control instructions. Scalar, not vectorized, nothing folded.
In main() the memset (the `.plt+0x30` call, a static IFUNC) comes before `_setjmp` and the two `__ioctl` calls (reset, start); `bl loop` comes right after them and right before `m1_roi_end`, so the setup is outside the ROI and the loop inside. loop() only reads arr, so warm and cold measure the same input. It issues the 8 independent loads desc.txt describes, and now they miss L1D.

## Counters that matter
- **l1d_load_misses** shows the test is happening: close to one miss per load, 65,536 per ROI (measured 65,491, 99.9%), cold and warm. In MIM (zero page) it was 214 cold, 0 warm.
- **cycles** per iteration show the memory-level parallelism: 8 misses per iteration at about 16 cycles per iteration = 2.0 cycles per miss, far below the ~17-cycle L2 latency, so about 8-9 misses are in flight on average. If the misses were serialized it would be about 136 cycles per iteration; if they hit L1D, about 8 (the add chain, as in MIM). instructions (20.1 per iteration) and branches (1.005) only confirm the loop ran as compiled.
- L1 dTLB misses (0xc1), measured once outside measure_on_m1.sh (5 runs each, cold and warm, CPU 7 under the m1lab lock, temp folder on the M1 deleted): 187-1,237 per ROI cold (the first touch of 81 pages), 9-21 warm, so TLB misses add nothing to the steady state.
- Not measured, by name only: L2 data accesses or L1D refills from L2 (to confirm every miss is served by L2, inferred here from the 1.25 MB array and the 2-cycle cost), L1D outstanding-miss occupancy or miss-buffer-full stalls (to tell whether the number of miss buffers or the L2-to-L1D fill rate sets the 2 cycles per miss), L1D prefetch requests.

## Expected vs measured
Medians of 5 runs per counter group, CPU 7 at 2.988 GHz, no multiplexing. Per iteration = one inner iteration (8 loads). The ROI of MIM_m1 has 8,192 iterations, MIM's 2,048, so compare per iteration. Warm = one uncounted pass of the ROI first. The first column is the original MIM, cold, from results/MIM.json (zero page).

| Metric | Original MIM cold | Expected | Measured cold | Measured warm |
|---|---|---|---|---|
| Loop iterations per ROI | 2,048 | 8,192 | 8,192 | 8,192 |
| Instructions / iteration | 19.50 (39,942) | 20.1 (~164,800 per ROI) | 20.11 (164,755) | 20.11 (164,755) |
| Branches / iteration | 1.020 (2,088) | 1.005 (~8,232) | 1.005 (8,232) | 1.005 (8,232) |
| Mispredicts / iteration | 0.016 (33) | ~0 (1-33 per ROI) | 0.004 (33) | 0.004 (34) |
| Cycles / iteration | 9.59 (19,639) | ~16 (~131K per ROI) | 16.82 (137,771) | 16.02 (131,210) |
| L1D load misses per ROI | 214 (0.013 per load) | ~65,000 (99% of 65,536) | 65,491 (99.93%) | 65,494 (99.94%) |
| IPC | 2.03 | ~1.25 | 1.20 | 1.26 |

- Instructions and branches match the compiled loop exactly: 8,192 x 20 + 32 x 27 = 164,704, plus 51 for the prologue, call and counter start/stop; 8,192 + 32 + 8 branches. Cold and warm are identical: the memset takes every page fault before the ROI (MIM's cold run had 15 extra instructions from zero-page read faults inside the ROI).
- The test works: 99.9% of the 65,536 loads miss L1D, cold and warm, with the 2,048 lines of each pass spread over all 128 sets (16 per set), so these are capacity misses, not the set conflicts that caused MIM's real-pages misses. The array (1.25 MB) fits L2, so the misses are served by L2 (inferred).
- Memory-level parallelism: warm 16.02 cycles per iteration = 2.00 cycles per miss (131,210 / 65,494). With a ~17-cycle L2 latency that is 65,494 x 17 / 131,210 = about 8.5 misses in flight on average: the 8 independent misses of an iteration overlap (and the next iteration's start before they finish). The limit is L1D miss handling (outstanding misses or one 128-byte fill per 2 cycles, about 64 B per cycle), not the 8-cycle add chain. This is the same rate as MIM's real-pages copy (16.05 warm with set-conflict misses), so on the M1 the cost of an L2-served miss does not depend on why it missed.
- Cold vs warm: misses are the same (the steady state misses every pass). The cold median is 5% higher (16.82 vs 16.02) because the 5 cold runs ranged 132,250-146,078 cycles, falling run by run, while warm stayed within 131,207-131,395; the 0xc1 probe's cold runs measured 131,260-131,515. So the extra cold cycles are run-to-run machine state (the state of L2 and the rest of the memory system left by the previous process), not cold misses inside the ROI; the counters cannot say more.
- Mispredicts: 33-34 per ROI, the 32 exits of the 256-trip inner loop plus one, not learned, cold and warm (about 460 cycles, 0.4% of the ROI).

## Verdict
OK. With arr written before the ROI and the streams 5 lines apart over 1.25 MB, the 8 independent streams miss L1D on 99.9% of loads with no set conflicts (16 lines in every one of the 128 sets) and are served by L2, and the misses overlap at 2.0 cycles each (about 8.5 in flight), which is the memory-level parallelism desc.txt describes; MIM on the M1 measured only the 8-cycle add chain (zero page).
