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
The counted call to `loop` comes right after the two `__ioctl` calls (reset, start) and before the one that stops the counters, so it is inside the ROI; a second copy between `_setjmp` and `__libc_longjmp` is the uncounted warm-up path. loop() only reads the list, so the warm pass measures the same input as the cold one. It is still a pointer-chasing chain of dependent L1D loads, as desc.txt says.

## Counters that matter
- **cycles** is the main one: cycles per node is the L1D load-to-use latency of the `ldr x2,[x2,#8]` chain. The test worked when cycles / 8,196 is about 3 with a warm cache (3.02 here) and IPC stays near 4/3, far below the machine's width.
- **l1d_load_misses** checks the "cache resident" part: near 0 warm means every load hit L1D, so the cycles really are L1D latency, not L2. **instructions** (about 4 x 8,196) confirms all four traversals ran inside the ROI.
- branches (about 1 per node) and mispredicts (about 1 per traversal) only confirm that loop control adds nothing.
- Not measured yet, by name only: a count of load uops / retired loads, and a load-latency or "cycles with a load outstanding" event, would show the chain directly; L1 dTLB misses (0xc1) would confirm the 64 KB list adds no TLB cost (it spans only a few 16 KB pages).

## Expected vs measured
Medians of 5 runs per counter group, CPU 7 at 2.988 GHz, no multiplexing. Per-iteration values are divided by 8,196 node visits (4 traversals x 2049 nodes). Warm = one uncounted pass of the ROI first.

| Metric | Expected | Measured cold | Measured warm |
|---|---|---|---|
| Loop iterations per ROI | 8,196 | 8,196 | 8,196 |
| Instructions / iteration | 3-4 | 4.00 (32,815) | 4.00 (32,815) |
| Branches / iteration | ~1 | 1.00 (8,206) | 1.00 (8,206) |
| Mispredicts / iteration | ~0 (4-8 per ROI) | 0.0006 (5) | 0.0006 (5) |
| Cycles / iteration | ~3 | 3.29 (27,000) | 3.02 (24,755) |
| L1D load misses per ROI | 0 to ~513 cold, ~0 warm | 250 | 0 |
| IPC | ~1.3 | 1.22 | 1.33 |

- Instructions and branches: exactly 4 and 1 per node, identical cold and warm; the extra ~31 instructions and 10 branches are the call, the outer loop (4 x `subs`/`b.ne`) and the counter start/stop code. Mispredicts: 5 per ROI, steady over all 10 runs, consistent with one exit mispredict per traversal plus one more.
- Cycles warm: 3.02 per node, the expected 3-cycle L1D pointer-chase latency; only about 170 cycles of the ROI are overhead. Very steady (24,740-24,870).
- Cold vs warm: warm-up changes only the cache. Cold has about 250 L1D load misses (238-250 over 5 runs), about half of the list's ~513 lines, even though main() wrote every node just before ROI_BEGIN(); most likely the counter-setup syscalls and other code between the writes and the ROI evict part of the list (inferred, not measured). Those misses cost about 2,245 cycles, about 9 cycles each, less than the ~18-cycle L2 latency, so the prefetcher probably hides part of them on this constant 32-byte stride. Warm: 0 misses (one run saw 4), 3.02 cycles per node.

## Verdict
OK. The loop is a 4-instruction pointer chase of 8,196 dependent loads inside the ROI, and warm it runs at 3.02 cycles per node with 0 L1D misses, so it measures the M1's 3-cycle L1D load-to-use latency as intended; cold adds about 250 misses (about 0.3 cycles per node) on the first traversal.
