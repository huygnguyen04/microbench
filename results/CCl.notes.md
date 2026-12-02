## Benchmark
Random control flow with large basic blocks: CCh's branch on a random 0/1 byte, but each arm is a long block of 9 dependent `t = 4t+3; t &= 0xFFF` steps ("Impossible control with large basic blocks (potentially larger penalty)").

## Expected (written before measuring)
- Loop iterations per ROI: ITERS x STEP = 8 x 256 = 2,048 (zero = argc & 10000 = 0 for argc = 1). Only randArr[0..255] is read (the array has 4,096 char entries; with seed 1, 126 of the first 256 are 1, the same prefix as CCh_st), so the same 256-outcome pattern repeats 8 times.
- Per iteration, if gcc keeps the branch: about 22-24 instructions (ldrb, the branch, 9 steps of shift/add/mask, which gcc writes as about 2 instructions per step with `ubfiz` + `add`, then i++/cmp/loop branch) and 2 branches (the data branch and the loop back-edge). A preview with `gcc -S` (gcc 16.2 -O3, unchanged source) shows gcc computes both arms and picks one with `csel`: about 41 instructions and 1 branch per iteration, and no data branch at all. That defeats the test; if the measurement confirms it, the CCh empty-asm fix goes in one arm (step 3b).
- Mispredicts: the design intent is 0.5 per iteration (1,024 per ROI). On the M1 I expect much less: CCh_st showed the predictor learns this same 256-outcome pattern in under two passes and keeps it across runs. So about 130-250 per ROI on the first run of a new binary (0.06-0.12 per iteration), then about 1-20 (the 8 inner-loop exits at most) in later runs; median about 1-20 per ROI.
- Cycles: about 18-19 per iteration, about 38,000 per ROI. Each arm is a chain of 18-19 dependent 1-cycle operations on t, and t carries from one iteration to the next. The branch condition (randArr[i]) does not depend on t, so a mispredicted branch resolves a few cycles after its ldrb, long before the t chain reaches it: the refetch (~14 cycles) overlaps with chain work already queued in the ROB, so even unlearned mispredicts should cost little. With csel both chains run in parallel, so about 19-20 cycles.
- IPC: about 1.2-1.3 (about 2 with csel, since it executes both arms).
- L1D load misses for the whole ROI: about 2-15 cold (randArr's 256 bytes are 2 lines of 128 B, the rest from the call and counter code, as in CCe and CCh_st), 0 warm.
- Limit: the t latency chain (18-19 cycles per iteration), not branch mispredicts and not memory. Risks: gcc if-converts the branch (seen in the preview), or the M1 learns the short pattern so the branch is not "impossible" on this machine; and the "larger penalty" the benchmark looks for may not appear at all, because the long blocks are a serial chain that hides the refetch.

## Changes
- CCl/bench.c: added an empty `__asm__ __volatile__("");` (emits no instruction) at the start of the `if(randArr[i])` arm, the CCh fix, with CCh's comment adapted (gcc would compute both large blocks). Without it, gcc 16.2 -O3 on ARM64 computed both 9-step chains every iteration and picked one with `csel` (first build: 1.01 branches and 42.0 instructions per iteration, see the table), so the loop had no data branch and no basic blocks to skip. The loop's work, sizes, iteration counts and data are unchanged.

## Compiled loop
Inner loop (0x400c60-0x400cb8): `ldrb` randArr[i] and the first two 0-arm steps (`ubfiz w1,w0,#2,#12; add w1,w1,#3`, twice) before `cbnz w6`; the 1 arm (0x400c08-0x400c5c) is `lsl; add` then 8 x `ubfiz; add` then `and #0xfff`, the 0 arm (0x400c78-0x400cb8) 7 more `ubfiz; add` pairs; each arm has its own i++/cmp/loop branch. 28 instructions when the byte is 1, 23 when it is 0, 2 branches either way; t is a serial chain of 19 (1 arm) or 18 (0 arm) 1-cycle operations per iteration. No vectorization, no csel, and gcc did not notice that 6+ steps of `(4t+3) & 0xFFF` always end at 0xFFF.
The counted call to `loop` comes right after the two `__ioctl` calls (reset, start) and before the one that stops the counters, so it is inside the ROI (the copy between `_setjmp` and `__libc_longjmp` is the uncounted warm-up path). It is the data-dependent branch between two large blocks that desc.txt describes. loop() only reads randArr, so warm and cold do the same work.

## Counters that matter
- **branch_mispredicts (0xcb)** is the main one: the test works ("impossible control") when it is near 0.5 per iteration (about 1,024 per ROI). Measured: 3 cold, 1 warm per ROI, so on the M1 the branch is learned and the test does not work as intended (see below).
- **cycles** together with mispredicts show the "larger penalty": the test works if each mispredict adds more cycles than in CCh (~14). Here the first cold run had ~200 more mispredicts than the median for only ~40 more cycles, so the penalty is hidden, not larger. **branches**: 2 per iteration (4,118 per ROI) confirms the data branch is in the loop; 1 per iteration means csel (first build).
- l1d_load_misses only checks that randArr's 2 lines stay in L1D.
- Not measured yet, by name only: flushed (squashed) instructions or uops and front-end refetch / mispredict-recovery stall cycles would show directly how much wrong-path work a large block throws away, which is what "potentially larger penalty" is about.

## Expected vs measured
Medians of 5 runs per counter group, CPU 7 at 2.988 GHz, no multiplexing. Per-iteration values are divided by 2,048 iterations. "First build" is the unchanged source (cold; warm gave the same numbers), in which gcc had turned the branch into csel; it is not committed (results/CCl.json was overwritten by the fixed build). Cold of the fixed build was its first run on the M1, warm right after it.

| Metric | Expected | First build (cold, csel) | Measured cold | Measured warm |
|---|---|---|---|---|
| Loop iterations per ROI | 2,048 | 2,048 | 2,048 | 2,048 |
| Instructions / iteration | 22-24 (41 with csel) | 42.02 (86,064) | 25.49 (52,199) | 25.49 (52,199) |
| Branches / iteration | 2 (1 with csel) | 1.01 (2,062) | 2.01 (4,118) | 2.01 (4,118) |
| Mispredicts / iteration | ~0.001-0.01 (1-20 per ROI; 130-250 on a first run); 0.5 by design | 0.004 (9) | 0.0015 (3; runs: 202, 6, 3, 1, 1) | 0.0005 (1; runs: 2, 1, 1, 1, 1) |
| Cycles / iteration | 18-19 (19-20 with csel) | 20.35 (41,669) | 18.91 (38,732) | 18.92 (38,746) |
| L1D load misses per ROI | 2-15 cold, 0 warm | 3 | 3 | 0 |
| IPC | 1.2-1.3 (~2 with csel) | 2.07 | 1.35 | 1.35 |

- Instructions: 23 + 5 x 126/256 = 25.46 per iteration, plus ~60 for the outer loop and entry, gives exactly 52,199; identical cold and warm, as are branches. My 22-24 estimate missed the two 0-arm steps gcc hoisted above the branch (they are wasted when the byte is 1).
- Mispredicts: the very first cold run had 202 for the whole ROI (about 128 expected on the first 256-outcome pass, the rest on the second), the same learning as CCh_st; after that 1-6, and the warm runs 1-2. The predictor keeps the pattern across processes, so the median is 1-3 both ways. Even the 8 inner-loop exits are predicted, as in CCh_st.
- Cycles: 18.91 per iteration = the t chain (19 cycles in the 1 arm, 18 in the 0 arm, average 18.5) plus ~0.4. The first cold run (202 mispredicts) took 38,770 cycles, only 38-52 more than the other runs (1-6 mispredicts), about 0.2 cycles per mispredict instead of ~14: the branch depends only on the ldrb, which does not wait for t, so it resolves long before the chain catches up and the refetch overlaps with the ~25 iterations of chain work already in the ROB. The large blocks make the penalty smaller here, not larger.
- csel build: both chains in parallel plus the csel = 20 cycles per iteration, 1.4 cycles slower than the branch, and IPC 2.07 only because it executes both arms.
- L1D load misses: 3 cold vs 0 warm, randArr's 2 lines plus one; they cost nothing measurable (cold and warm cycles differ by 14).

## Verdict
OK WITH NOTES. gcc -O3 turned the branch into csel, so the CCh no-instruction asm was needed; with it, the data branch between the two large blocks is inside the ROI and the numbers are clean. But the 256-outcome pattern repeats 8 times and the M1 learns it in under two passes (and remembers it across runs), and even unlearned mispredicts cost about 0.2 cycles each because the branch resolves far ahead of the 18-19-cycle t chain; so on the M1 this measures the t chain (18.9 cycles per iteration), not "impossible control with a larger penalty".
