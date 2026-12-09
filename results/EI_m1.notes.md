## Benchmark
M1 version of EI, integer execution: "Integer Execution -- 8 Independent computations per iteration". Each iteration adds i into 8 accumulators with 8 different start values (t_k += i), 8 independent 1-cycle add chains, so integer ALU throughput, not latency, should set the speed.

## Expected (written before measuring)
- Code (gcc 16.2.1 -O3 -fno-tree-vectorize static build of this source on the M1, temp folder deleted): loop() at 0x400c20. The loop body (0x400c4c-0x400ce0) runs 4 iterations per pass: `add w10,w4,#1`, `add w9,w4,#2`, 8 x `add wK,wK,w4`, 8 x `add wK,w10,wK`, `add w8,w4,#3`, `add w4,w4,#4`, 8 x `add wK,w9,wK`, 8 x `add wK,w8,wK`, `cmp w4,#0xfff`, `b.le`: 38 instructions, 32 of them accumulator adds (8 per iteration, all 8 distinct), 4 for i+1, i+2, i+3 and i+=4, then compare and branch. Scalar, no NEON, no merged accumulators, no closed form. The empty asm after each iteration emits nothing; gcc only renames registers across the 8th accumulator.
- Loop iterations per ROI: 4,096 (1,024 passes of 4). Per iteration: 9.5 instructions (38 per pass; about 38,912 + ~50 per ROI), 0.25 branches, about 0 mispredicts (1-2 per ROI, the loop exit).
- Dependences: each accumulator gets 4 dependent adds per pass (4 cycles per pass at 1-cycle latency); i+k are off those chains. So latency allows 4 cycles per pass; the front end (8 wide) 38/8 = 4.75.
- Throughput: 37 integer ALU ops plus 1 branch per pass. With Firestorm's 6 integer ALUs (branches also issue on ALU ports, assumed): 38/6 = **6.3 cycles per pass = 1.58 cycles per iteration**, 5.0 accumulator adds per cycle and 6 ALU ops per cycle, IPC 6. EI's side test (16 accumulators, 19 instructions per iteration) only reached IPC 4.73, and EI 3.99; if that ~4.5-4.7 ops/cycle ceiling holds here too, **8.1-8.4 cycles per pass (2.0-2.1 per iteration, about 3.9 adds per cycle)**. Expected range: **1.6-2.1 cycles per iteration, 6,500-8,600 cycles per ROI**.
- L1D load misses: 0 (no loads). Cold and warm the same (nothing to learn).
- Limit: integer ALU issue throughput (6 ALUs), or whatever caps EI at about 4.5 ops per cycle; not a latency chain (4 cycles per pass), not the branch (1 per 6+ cycles), not memory.

## Changes
New directory EI_m1, started as a copy of EI (unchanged, with its results). Differences, all in bench.c (comment at its top); the Makefile is EI's, with `-fno-tree-vectorize`:
- 8 accumulators t1..t8 with 8 different start values (1, 89, 3, 21, 2, 7, 5, 13) instead of 16 whose start values repeat. In EI gcc merged the 16 into 6 distinct sums (equal start values, identical updates), so the loop had 6 adds per iteration, not the 8 independent computations the description names.
- `HIDE()`, an empty `__asm__("" : "+r"(t1), ..., "+r"(t8))` after every iteration: it emits no instruction, but gcc must assume all eight values changed, so it can neither merge accumulators, nor add several iterations' `i` values into one add (4i+6), nor compute a closed form, nor vectorize (it forces the values into scalar registers).
- The loop is unrolled 4 times by hand (`ITER(i) ... ITER(i+3)`, i += 4; 1,024 passes for the same ITERS = 4,096 iterations), so one taken branch and one compare cover 32 adds instead of 6.
- The return value combines the 8 accumulators (t7*t8 in place of EI's t8*t9), so none is dead.

## Compiled loop
Loop body at 0x400c4c-0x400ce0 (results/EI_m1.loop.s): `add w10,w4,#1`, `add w9,w4,#2`, 8 x `add wK,wK,w4`, 8 x `add wK,w10,wK`, `add w8,w4,#3`, `add w4,w4,#4`, 8 x `add wK,w9,wK`, 8 x `add wK,w8,wK`, `cmp w4,#0xfff`, `b.le`: 38 instructions per pass, 32 of them the accumulator adds (8 per iteration, each of the 8 chains 4 dependent adds per pass), 4 index adds, compare and branch. Scalar, no NEON, no loads, nothing merged; the asm statements emit nothing.
The counted `bl loop` comes right after the two `__ioctl` calls (reset, start) and right before `m1_roi_end`, so it is inside the ROI; loop() writes no memory, so warm and cold do the same work. It tests what the description says: 8 independent integer computations per iteration.

## Counters that matter
- **cycles** with **instructions** (IPC) is the result: here every instruction but the branch is a 1-cycle integer add with all operands ready, so instructions per cycle is integer ALU throughput. The test works when it is well above EI's 4 and near the ALU count; measured 5.98 warm, 5.41 cold (the cold median is now a slow-mode run; the two fast-mode cold runs are at 6.0).
- branches and taken_branches (1,032 and 1,028 = 1,023 taken `b.le` + 5 ROI: one per pass) confirm the unrolling exactly; mispredicts 5 cold, 7 warm per ROI (conditional: the loop exit and counter code; return and indirect 0). l1d_load_misses (0 warm, 1 cold), int_loads and int_stores (4, 3: the ROI's own code) show the loop does no memory access.
- Not recorded by run_m1.sh: the integer ALU event 0x97 (validated in results/COUNTERS.md) would count the adds directly; it needs counter 7 and cannot share a group with 0x96. The ALU-op count is read from the disassembly instead (37 integer ops per pass).

## Expected vs measured
Medians of 5 runs per counter group (45 runs per JSON), CPU 7 at 2.988 GHz, no multiplexing, branch predictor scrubbed before every run. Per iteration = one source iteration (8 accumulator adds); EI_m1 runs 4 per loop pass. Original = results/EI.json (cold, re-measured the same way). Warm = one uncounted pass first.

| Metric | Original EI cold | Expected | Measured cold | Measured warm |
|---|---|---|---|---|
| Loop iterations per ROI | 4,096 (6 adds each) | 4,096 (1,024 passes, 8 adds each) | 4,096 | 4,096 |
| Instructions / iteration | 9.01 (36,911) | 9.5 (~38,960) | 9.51 (38,957) | 9.51 (38,957) |
| Branches / iteration | 1.00 (4,104) | 0.25 | 0.252 (1,032) | 0.252 (1,032) |
| Taken branches / iteration | 1.00 (4,100) | 0.25 | 0.251 (1,028) | 0.251 (1,028) |
| Mispredicts / iteration | 0.0002 (1) | ~0 (1-2 per ROI) | 0.0012 (5) | 0.0017 (7) |
| Cycles / iteration | 2.26 (9,257) | 1.58-2.1 (6,500-8,600) | **1.757 (7,195; runs 6,493-7,257)** | **1.590 (6,512; runs 6,485-6,990)** |
| L1D load misses per ROI | 0 | 0 | 1 (runs 0-1) | 0 |
| IPC | 3.99 | 6 (4.5-4.7 if EI's cap holds) | **5.41** | **5.98** |

Re-measured 2026-12-09 with a priming run, 9 counter groups and the scrub (results/REPEATABILITY.md, results/COUNTERS.md); previous medians (2026-12-08, unprimed): cold 6,501 cycles (now 7,195), 6 mispredicts, 0 L1D load misses; warm 6,530 cycles, 8 mispredicts. Before that (agent-measured, also scrubbed): cold 6,493 cycles, 5 mispredicts; warm 6,490 cycles, 6 mispredicts.

- The cold cycle median moved +10.7% only because 3 of the 5 cold runs now fell in the slow mode (fast 6,493 and 6,510; slow 7,195, 7,212 and 7,257), so the median of 5 is a slow-mode run. EI_m1 is listed in REPEATABILITY.md as about 11% bimodal; quote its cycles with this range. Warm moved -0.3%.
- Instructions: 38 x 1,024 = 38,912 plus 45 of prologue, epilogue, call and counter code, identical cold and warm.
- **Integer adds per cycle** (warm, fast mode): 6.36 cycles per pass for 37 integer adds (32 accumulator adds + 4 index adds + the `cmp`) and 1 branch: **5.82 integer ALU ops per cycle, 5.98 with the branch; 5.03 accumulator adds per cycle** (32,768 / 6,512). That is the M1's 6 integer ALUs, all busy nearly every cycle, if the loop branch issues on one of them (Firestorm's branch units are reported to share ALU ports; consistent with 6.0, not measured separately). Latency (4 cycles per pass) and decode (38/8 = 4.75 cycles) are not the limit. The cold median (slow mode, 7.03 cycles per pass) gives 5.27 integer ALU ops and 4.55 accumulator adds per cycle; the fast-mode cold runs (6.34-6.36 cycles per pass) match warm.
- So the ~4-4.7 IPC cap in EI (2.26 cycles for 9 instructions) and in its 16-accumulator side test was not the ALU count: with one taken branch per 9-19 instructions the loop could not keep 6 ALUs fed; with 38 instructions per taken branch it does (inferred from these three points; the front-end mechanism is not identified by our counters).
- Run to run: cold runs 6,493 and 6,510 (fast), 7,195-7,257 three times (slow); warm 6,485-6,526 four times, 6,990 once (the 2026-12-08 runs had the same two modes: cold 6,493-6,501 three times and 8,323 once; warm 6,519-6,530 and 7,146-7,161), with identical instructions and mispredicts; the slow runs' cause is not determined (no recorded event differs).
- Cold vs warm: the fast-mode runs agree (cold 6,493-6,510, warm 6,485-6,526); the 683-cycle gap between the medians is the bimodal spread, not warm-up, since there is nothing to learn (no data, one loop branch). Warm mispredicts 7 vs 5 cold: the small warm increase seen in every scrubbed directory. Cold L1D load misses 1 (runs 0, 0, 1, 1, 1): loop() has no loads, so it is one of the ROI code's 4 loads (int_loads 4).

## Verdict
**OK.**
OK criterion (from the description "8 Independent computations per iteration" and the code): (1) loop() inside the ROI does 8 distinct, independent scalar integer adds per iteration (results/EI_m1.loop.s; no NEON, no merged accumulators); (2) throughput-bound: >= 5 integer ALU operations per cycle (Firestorm has 6 integer ALUs); (3) loop control and memory do not interfere: <= 0.01 mispredicts per iteration and 0 L1D load misses.
- (1) pass: 32 accumulator adds per pass, 8 per iteration, 8 distinct registers, scalar (cold and warm run the same code).
- (2) pass: 5.27 cold (slow-mode median; every cold run is >= 5.22), 5.82 warm integer ALU ops per cycle (37 per pass / 7.03 and 6.36 cycles).
- (3) mispredicts pass: 0.0012 cold, 0.0017 warm per iteration. L1D load misses: 0 warm, but 1 cold (runs 0-1), it read 0 in the 2026-12-08 run. loop() itself has no loads (results/EI_m1.loop.s), so the miss is one of the ROI code's 4 loads, the suite-wide cold effect (README), and does not interfere with the adds: pass, as for MD and MI_m1.

Verdict unchanged by the primed re-measurement. The cold cycle median is now a slow-mode run (1.757 cycles per iteration), so quote cold with its 6,493-7,257 range, or use warm. The test itself still works: EI_m1 runs 8 truly independent scalar integer additions per iteration (32 per unrolled pass) inside the ROI at 1.590 cycles per iteration warm (and 1.585-1.589 in the fast-mode cold runs): 5.0 accumulator adds and 5.8 integer operations per cycle, the M1's 6 integer ALUs nearly fully used. EI's 6 merged adds at IPC 4 were limited by the short loop body, not by the ALUs. Some runs (3 of 5 cold, 1 of 5 warm this time) land in a slower mode (about 7,000-7,300 cycles; 8,323 once on 2026-12-08) of undetermined cause. REPEATABILITY.md T6 found no counter difference between N=1 and N=16 warm-up passes beyond this spread.
