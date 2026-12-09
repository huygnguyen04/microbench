## Benchmark
M1 version of CCl, "Impossible control with large basic blocks (potentially larger penalty)": CCh's branch on a random 0/1 byte, each arm a chain of 9 dependent `t = 4t+3; t &= 0xFFF` steps, here on outcomes that never repeat within a run (CCl reread one 256-outcome pattern 8 times and the M1 learned it), so every second branch is mispredicted and the penalty of a mispredict between large blocks can be measured.

## Expected (written before measuring)
- Code (preview build with gcc 16.2 -O3 on the M1, temp folder deleted): the inner loop is CCl's, instruction for instruction: `ldrb` r[i] and two 0-arm steps hoisted above `cbnz`; the 1 arm `lsl; add` then 8 x `ubfiz; add` then `and #0xfff`, the 0 arm 7 more `ubfiz; add` pairs, each with its own i++/cmp/loop branch: 28 instructions when the byte is 1, 23 when 0, 2 branches; t is a serial chain of 19 (1 arm) or 18 (0 arm) one-cycle operations per iteration. New outside the inner loop: about 12 instructions at entry that pick the segment.
- Loop iterations per ROI: 8 x 256 = 2,048, as CCl. Each segment holds exactly 1,024 ones: instructions 2,048 x 25.5 = 52,224 plus about 80, about 52,300; branches 4,096 plus about 25, about 4,120; identical cold and warm.
- Mispredicts: 0.5 per iteration cold and warm: 1,024 per ROI, give or take about 23, plus up to 8 inner-loop exits, plus about 5-12 warm (CCl: 185 cold, 8 warm).
- Cycles: about 18.9 per iteration (CCl's 38.7K per ROI), the same as the predictable control (-DPREDICTABLE: 0,1,0,1,..., same code and arm mix). The branch depends only on its `ldrb`, not on t, so it resolves a few cycles after it is fetched, while the t chain is still several iterations behind. Even with a 14-17-cycle refetch every second iteration the front end supplies an iteration every ~11-12 cycles (0.5 x ~17 + ~3 to fetch 25 instructions), faster than the chain consumes one (18.5 cycles), so the refetch overlaps chain work already in the window. Penalty per mispredict ((cycles - control) / extra mispredicts): about 0-2 cycles, against about 14-17 in CCh_m1. IPC about 1.35.
- So I expect the large blocks to hide the penalty, not enlarge it. To show why, a temporary -DDEPENDENT pair (random and predictable) makes the branch's load address depend on t (an offset t >> 14 that is always 0), so the branch can only resolve after the chain reaches it: then each mispredict should cost about the refetch plus the load and branch (about 18-22 cycles): about 27-30 cycles per iteration random vs about 19 predictable.
- L1D load misses 0-16 (the 2 KB segment), l1d_store_misses about 0, mem_order_violations 0.
- Limit: the t chain (18.5-19 cycles per iteration), not the mispredicts.

## Changes
New directory CCl_m1, started as a copy of CCl (bench.c, Makefile; CCl is unchanged). Differences, all in bench.c (comment at its top; Makefile unchanged):
- The outcomes come from `char randArr[8 x 2,048]` (16 KB), filled in main() before ROI_BEGIN(): each 2,048-byte segment gets exactly 1,024 ones, then a Fisher-Yates shuffle driven by splitmix64 from a fixed seed. CCl read only randArr[0..255] 8 times, a pattern the M1 learned within two to four passes (185 mispredicts per ROI cold, 8 warm, against 1,024 for a fair coin).
- loop() reads segment `pass++ % 8` once, in order (`r[iter*STEP + i]`): segment 0 in a cold run, segment 1 in the counted pass of a warm run, so no outcome repeats within a run. Same 2,048 iterations per pass. `pass` is set to 0 in main() before the ROI.
- Exactly half ones per segment, so cold and warm count the same instructions and arm mix.
- rand_arr_args.txt is not copied: randArr.h is no longer used.
- `-DPREDICTABLE` (0,1,0,1,...), `-DDEPENDENT` (the branch's load index gets `+ (u >> 14)`, where u is t passed through an empty volatile asm so gcc cannot prove the offset is 0; it is always 0, but the load and so the branch now wait for the t chain) and `-DNSEG=1` are build switches for the controls below; the committed build defines none.
- Unchanged: the two large blocks (9 dependent `t = 4t+3; t &= 0xFFF` steps each) and the empty asm that stops gcc from computing both blocks and picking one with csel.

## Compiled loop
The inner loop (0x400e8c-0x400ee4, the 1 arm at 0x400e34-0x400e88) is CCl's instruction for instruction: two 0-arm steps (`ubfiz; add`) and `ldrb w6,[x3,x2]` before `cbnz w6`; the 1 arm `lsl; add` then 8 x `ubfiz; add` then `and #0xfff`, the 0 arm 7 more `ubfiz; add` pairs, each with its own i++/cmp/loop branch: 28 or 23 instructions, 2 branches, a t chain of 19 or 18 one-cycle operations. No csel. The entry adds about 12 instructions that pick the segment. The -DDEPENDENT build computes the index with `add w7,w8,w7,asr #14` from a copy of t (`mov w7,w0`) before the `ldrb`, and gcc hoists more 0-arm steps above the branch there (31.5 instructions per iteration), so it is compared only with its own predictable build.
The counted `bl loop` comes right after the two `__ioctl` calls (reset, start) and right before `bl m1_roi_end`, so it is inside the ROI. It is the random branch between two large blocks of the original description, now on outcomes the predictor has never seen.

## Counters that matter
- **cond_mispredicts / branch_mispredicts**: 0.5 per iteration (1,024 per ROI) means the branch really is unpredictable: measured 1,051 / 1,052 cold, 1,006 / 1,024 warm (indirect and return 0 in every run).
- **cycles** against the predictable control (same code, 22 mispredicts cold, 11 warm) give the penalty per mispredict between large blocks: **-0.16 cycles**, i.e. none; the -DDEPENDENT pair gives the penalty when the branch cannot resolve ahead of the chain: **15.4 cycles**. Together they show the "larger penalty" question's answer: on the M1 a mispredict between these blocks costs nothing, because the branch resolves early, and about the CCh_m1 penalty when it cannot.
- instructions and branches only confirm the loop (25.55 instructions, 2.01 branches per iteration). taken_branches 2,068 cold / 2,072 warm = 2,060 (8 x 256 + 7 outer back-edges + 5 in the ROI code) + 2 for each 256-byte block whose last byte is 1 (4 of 8 cold, 6 warm, as the counts imply; the data was not checked); int_loads 2,053 = 2,048 `ldrb` + `pass` + 4 and int_stores 4 = `pass` + 3, exactly the disassembly. l1d_load_misses (2-5), l1d_store_misses (0), mem_order_violations (0) confirm memory plays no part.
- Not recorded, by name only: flushed (squashed) uops and front-end refetch or mispredict-recovery stall cycles would show the discarded wrong-path work directly; no validated Firestorm event for them is in results/COUNTERS.md.

## Expected vs measured
Medians of 5 runs per counter group, CPU 7 at 2.988 GHz, no multiplexing, branch predictor scrubbed before every run. Per iteration = per execution of the inner loop body, 2,048 per ROI in every column. Original = results/CCl.json / CCl.warm.json (also scrubbed). The controls were temporary copies (built with -DPREDICTABLE, -DDEPENDENT, and -DDEPENDENT -DPREDICTABLE), measured with measure_on_m1.sh before the 9-group re-measurement and deleted with their results; they were not re-measured.

| Metric | Original CCl cold / warm | Expected | Measured cold | Measured warm | -DPREDICTABLE cold / warm | -DDEPENDENT cold / warm | -DDEPENDENT -DPREDICTABLE cold / warm |
|---|---|---|---|---|---|---|---|
| Loop iterations per ROI | 2,048 | 2,048 | 2,048 | 2,048 | 2,048 | 2,048 | 2,048 |
| Instructions / iteration | 25.494 / 25.494 | 25.5 (~52,300) | 25.546 (52,319) | 25.546 (52,319) | 25.546 | 31.542 | 31.542 |
| Branches / iteration | 2.012 / 2.012 | 2.01 | 2.012 (4,120) | 2.012 (4,120) | 2.012 | 2.012 | 2.012 |
| Mispredicts / iteration | 0.088 / 0.0039 | 0.5 (1,024 + up to 8) | 0.514 (1,052; runs 1,042-1,059) | 0.500 (1,024; runs 1,014-1,026) | 0.011 (22) / 0.005 (11) | 0.513 (1,050) / 0.501 (1,027) | 0.012 (25) / 0.005 (11) |
| Cycles / iteration | 18.915 / 18.928 | ~18.9 | 18.849 (38,603) | 18.846 (38,597) | 18.929 / 18.925 | 28.111 / 28.040 | 20.440 / 20.398 |
| Penalty per mispredict (cycles) | - | 0-2 (DEPENDENT: 18-22) | -0.16 | -0.16 | - | 15.33 / 15.40 | - |
| L1D load misses per ROI | 2 / 0 | 0-16 | 5 | 2 | 6 / 4 | 5 / 3 | 5 / 3 |
| IPC | 1.35 / 1.35 | ~1.35 | 1.355 | 1.356 | 1.350 | 1.122 | 1.543 |

Re-measured 2026-12-08 with 9 counter groups and the scrub (results/COUNTERS.md); previous medians (agent-measured, also scrubbed): cold 38,611 cycles, 1,050 mispredicts; warm 38,603 cycles, 1,019 mispredicts. All within 0.5%; L1D load misses 3 to 5 cold and 4 to 2 warm are single-digit noise. Instructions and branches are identical.

- Mispredicts: about 0.5 per iteration cold and warm (CCl: 0.088 and 0.004). Cold 1,052 is 28 above 1,024 (loop exits plus spread).
- **The large blocks hide the penalty; they do not enlarge it.** 1,030 more mispredicts than the control and 163 fewer cycles (38,603 vs 38,766 cold; 38,597 vs 38,758 warm): -0.16 cycles per mispredict, 0.4% of the ROI, within what the control's different code address (it was built separately) can change. Both run at the t chain's speed, 18.85-18.93 cycles per iteration for a chain of 18.5 one-cycle operations on average.
- **Why, shown by the -DDEPENDENT pair:** in the committed build the branch needs only its `ldrb`, whose address does not depend on t, so it resolves a few cycles after it enters the window, while the 18.5-cycle-per-iteration t chain is several iterations behind; the 14-cycle refetch overlaps chain work already in the window (inference from the timing: no counter sees the window). When the load index depends on t (an offset that is always 0), the same random outcomes cost 28.1 cycles per iteration against 20.4 for the same code on the learned pattern: 7,700 more cycles for 1,025 more mispredicts, **15.4 cycles per mispredict** (warm 15.4), close to CCh_m1's 13.8 (the extra ~1.5 cycles fit the longer path to the branch: shift-add of the index, then the load, before it can resolve; inference). So the penalty a large block pays depends on when the branch resolves relative to the work, and here the M1 resolves it early enough to hide it completely.
- The deppred build is 1.5 cycles per iteration slower than the plain control (20.4 vs 18.9) with 6 more instructions per iteration (gcc hoisted more 0-arm steps above the branch there); it is only used against its own random build.
- Cold vs warm: the same within 0.02% (cycles): nothing is learned, the counted pass reads new outcomes either way.
- Instructions: 52,224 in the inner loops plus 95; identical cold and warm (CCl: 52,212 with 126 ones in its 256 outcomes).

## Verdict
**OK.** (unchanged), judged against this criterion.

OK criterion (the same as CCl's, from the same description): (1) the data branch is in loop() inside the ROI with the two 9-step blocks as its arms, not if-converted: `cbnz` in results/CCl_m1.loop.s and 2 branches per iteration; (2) it is impossible to predict: conditional mispredicts >= 0.45 per iteration cold and warm; (3) the penalty between large blocks is measured: a same-code control on a learned pattern gives (cycles - control cycles) / (extra mispredicts), to compare with the plain penalty (CCh_m1: 13.8). No threshold on its size: "potentially larger" is a question, not a claim.
- (1) pass: `cbnz w6` at 0x400ea0; 2.01 branches per iteration cold and warm.
- (2) pass: 0.513 cold (cond_mispredicts 1,051), 0.491 warm (1,006).
- (3) pass: -DPREDICTABLE control, -0.16 cycles per mispredict cold and warm; the -DDEPENDENT pair, where the branch must wait for the chain, gives 15.4.

Why OK: every condition passes cold and warm. The answer to "potentially larger penalty" on the M1 is no: 1,030 more mispredicts than the learned-pattern control cost nothing, and both run at the t chain's 18.9 cycles per iteration, because the branch resolves long before the chain reaches it. Making the branch wait for the chain exposes 15.4 cycles per mispredict, about CCh_m1's 13.8. Nothing is learned between passes, so the warm result does not depend on the number of warm-up passes.
