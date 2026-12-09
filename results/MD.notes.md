## Benchmark
Memory dependence: traversal of a cache-resident linked list, so each load's address comes from the previous load ("Cache resident Linked List Traversal").

## Expected (written before measuring)
- Loop iterations per ROI: ITERS x (LEN+1) = 4 x 2049 = 8,196 node visits (the list has LEN = 2048 malloc'ed nodes plus the head; the last one has _next = NULL). zero/argc is unused by loop().
- Per iteration: about 4 instructions (`ldr w` of cur->val, `add` into t, `ldr x` of cur->_next, `cbnz` on the new pointer), maybe 3 if gcc pairs the two loads into one `ldp`. Plus a few per traversal for the outer ITERS loop (4 times per ROI).
- Branches: 1 per iteration (the inner back-edge), plus about 2 per traversal.
- Mispredicts: about 0 per iteration; the inner loop exit after 2049 nodes is too long for the predictor to learn, so about 1 per traversal, about 4-8 per ROI.
- Cycles: about 3 per iteration, the M1 L1D load-to-use latency for a pointer chase with a base + immediate address (`ldr x1,[x1,#8]` needs no extra add). The val load and add are off the critical path. So about 25K cycles per ROI, plus some for cold misses.
- IPC: about 1.3 (4 instructions per 3 cycles).
- L1D load misses for the whole ROI: each node is a 16-byte struct; glibc malloc gives 32-byte chunks, so the list is contiguous in the heap at a 32-byte stride, 2049 x 32 B = about 64 KB = about 513 lines of 128 B, which fits in the 128 KB L1D. main() writes every node just before ROI_BEGIN(), so the list should mostly still be in L1D: cold misses somewhere from near 0 up to about 513 (if the counter setup syscalls evict part of it), most likely a few hundred at most and only on the first traversal; the hardware prefetcher may hide many since the stride is constant. Warm: about 0.
- Limit: the latency chain of dependent L1D loads (memory-level parallelism of 1), not port throughput, branches or cache misses. Risks: gcc could in principle compute the sum once and multiply by 4 (it normally does not), or unroll the inner loop (fine, the chain stays).

## Changes
none. MD built and ran on ARM64 unchanged; the compiled loop already tests what desc.txt says.

## Compiled loop
Inner loop (0x400c30-0x400c3c): `ldr w3,[x2]` (val), `ldr x2,[x2,#8]` (_next, base + immediate, so each load's address is the previous load's result with no extra add), `add w0,w0,w3`, `cbnz x2` back: 4 instructions and 1 branch per node; the outer ITERS loop is a `subs`/`b.ne` down-counter around it. No unrolling, no `ldp`, no folding of the 4 traversals into one.
The counted call to `loop` comes right after the two `__ioctl` calls (reset, start) and right before `bl m1_roi_end` (stop), so it is inside the ROI; the warm-up pass jumps back from `m1_roi_end` and reruns the same call (the first measurement used the older m1_roi.h, with a separate copy between `_setjmp` and `__libc_longjmp`). loop() only reads the list, so the warm pass measures the same input as the cold one. It is still a pointer-chasing chain of dependent L1D loads, as desc.txt says.

## Counters that matter
- **cycles** is the main one: cycles per node is the L1D load-to-use latency of the `ldr x2,[x2,#8]` chain. The test worked when cycles / 8,196 is about 3 with a warm cache (3.02 here) and IPC stays near 4/3, far below the machine's width.
- **l1d_load_misses** checks the "cache resident" part: near 0 warm means every load hit L1D, so the cycles really are L1D latency, not L2. **instructions** (about 4 x 8,196) confirms all four traversals ran inside the ROI.
- **int_loads** = 16,397 cold and warm: 2 loads x 8,196 nodes = 16,392, plus the 4 of the ROI code, plus 1 that main() adds inside the ROI (it reloads the list head from the stack after the start ioctl, `ldr x1,[sp,#40]`; seen in an objdump of main built in a temp folder on the M1, deleted). **taken_branches** = 8,200 = 4 x 2,048 taken `cbnz` + 3 taken `b.ne` + 5 in the ROI code. Both match the disassembly exactly.
- branches (about 1 per node) and mispredicts (conditional only: cond_mispredicts 18 cold, 8 warm; no return or indirect mispredicts) only confirm that loop control adds little.
- l1d_writebacks: 223 dirty 64 B halves cold, 0 warm, so the cold refills evict dirty data; which data is not determined. data_table_walks 4 cold and warm (no TLB cost); l1d_store_misses 0.
- Not measured, by name only: a load-latency or "cycles with a load outstanding" event, which would show the chain directly.

## Expected vs measured
Medians of 5 runs per counter group (9 groups), CPU 7 at 2.988 GHz, branch predictor scrubbed before each run, no multiplexing. Per-iteration values are divided by 8,196 node visits (4 traversals x 2049 nodes). Warm = one uncounted pass of the ROI first.

| Metric | Expected | Measured cold | Measured warm |
|---|---|---|---|
| Loop iterations per ROI | 8,196 | 8,196 | 8,196 |
| Instructions / iteration | 3-4 | 4.01 (32,828) | 4.01 (32,828) |
| Branches / iteration | ~1 | 1.00 (8,208) | 1.00 (8,208) |
| Mispredicts / iteration | ~0 (4-8 per ROI) | 0.0026 (21; runs 18-21) | 0.0010 (8; runs 8-8) |
| Cycles / iteration | ~3 | 3.35 (27,421) | 3.02 (24,747) |
| L1D load misses per ROI | 0 to ~513 cold, ~0 warm | 246 (228-284) | 0 (runs 0-8) |
| Integer loads (int_loads) per ROI | 2 x 8,196 = 16,392 + ROI code | 16,397 | 16,397 |
| L1D writebacks (64 B halves) per ROI | - | 223 (212-234) | 0 (runs 0-2) |
| IPC | ~1.3 | 1.20 | 1.33 |

Re-measured 2026-12-09 with a priming run, 9 counter groups and the scrub (results/REPEATABILITY.md, results/COUNTERS.md); previous medians (2026-12-08, unprimed): cold 200 L1D writebacks (now 223), 27,618 cycles, 18 mispredicts, 256 L1D load misses; warm 24,787 cycles, 1 writeback. Only the cold writebacks moved beyond the REPEATABILITY.md tolerance (+23 against a 20 limit); cold cycles -0.7%, warm -0.2%. Before that: cold 27,000 cycles, 5 mispredicts; warm 24,755 cycles, 5 mispredicts (unscrubbed, older m1_roi.h); instructions +13 and branches +2 since then come from the warm-up fix in m1_roi.h (out-of-line `m1_roi_end`), and the higher mispredicts come with the scrub (the unscrubbed runs started with a predictor trained by earlier runs of the same binary; inferred).

- Instructions and branches: exactly 4 and 1 per node, identical cold and warm; the extra 44 instructions and 12 branches are the call, the outer loop (4 x `subs`/`b.ne`) and the counter start/stop code.
- Cycles warm: 3.02 per node, the expected 3-cycle L1D pointer-chase latency; only about 160 cycles of the ROI are overhead. Very steady (24,747-24,820).
- Cold vs warm: cold has 246 L1D load misses (228-284 over 5 runs), about half of the list's ~513 lines, even though main() wrote every node just before ROI_BEGIN(), and writes back 223 dirty 64 B halves (212-234). The same cold-only misses on data written just before the ROI appear in MI_m1, STc_m1 and M_Dyn_m1; MI_m1's test ruled out the counter-open syscalls, and the cause is not determined. With the 13 extra cold mispredicts, the misses cost about 2,670 cycles, about 10 cycles each if the mispredicts take ~14 cycles each, less than the ~18-cycle L2 latency, so the prefetcher probably hides part of them on this constant 32-byte stride (inferred). Warm: 0 misses (two runs saw 6 and 8), 3.02 cycles per node.

## Verdict
**OK.**
OK criterion (from "Cache resident Linked List Traversal" and the 2,049-node, ~64 KB list): (1) loop() inside the ROI is a pointer chase, each load's address the previous load's result; (2) cache resident: <= 1% of node visits miss L1D in warm runs; (3) the speed is the L1D load-to-use latency: warm cycles per node within 20% of 3 (3.0-3.6).
- (1) pass: `ldr x2,[x2,#8]` feeds the next iteration (results/MD.loop.s), 2 int loads per node (int_loads 16,397 = 16,392 + 5 ROI), inside the ROI.
- (2) pass: warm 0 misses (runs 0-8, <= 0.1%); cold 246 (3.0%), see the note below.
- (3) pass: warm 3.02 cycles per node; cold 3.35, also inside the range.

Unchanged (OK), also after the primed re-measurement. All three conditions pass. The cold-only misses below are a suite-wide effect of the measurement setup, documented once in results/REPEATABILITY.md, so they are not a caveat of this benchmark. The loop is a 4-instruction pointer chase of 8,196 dependent loads inside the ROI, and warm it runs at 3.02 cycles per node with 0 L1D misses, the M1's 3-cycle L1D load-to-use latency. Note for a simulator builder: cold runs miss on about 250 loads (228-284) of the list that main() wrote just before ROI_BEGIN() (cause not determined), so take the L1D latency from the warm run.
