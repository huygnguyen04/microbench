# One-shot prompt: port and measure one directory on the M1

Copy everything in the box below into a coding agent, with `{DIR}` replaced by one directory name (for example `CCh`). One directory per agent run. The agent must run from this repository's root, on the `arm64-port` branch.

```text
Port the benchmark in directory {DIR} of this microbench repository so it builds and runs on our Apple M1 (ARM64, Asahi Linux), then measure it with hardware counters and save the results. Work only on {DIR}.

What is already done (do not redo it, and do not edit these files):
- common.h: on ARM64 Linux, ROI_BEGIN()/ROI_END() count hardware events around the region of interest (see m1_roi.h). The x86 MAGIC markers are not used on ARM.
- Cold or warm: by default the ROI is measured cold (the program has just started). With a warm-up count N, the code between ROI_BEGIN() and ROI_END() first runs N times uncounted (filling caches, training the branch predictor), then once counted. No source change is needed.
- make.rules: on ARM64 it adds -fno-ipa-pure-const, so gcc cannot move the loop() call outside the ROI.
- rand_c_arr.py and lfsr-taps.py run on Python 3; rand_c_arr.py is seeded, so randArr.h is the same on every build.
- run_m1.sh (runs on the M1) builds one directory, runs it pinned to Firestorm CPU 7 under the m1lab lock, and writes results/{DIR}.json (cold) or results/{DIR}.warm.json (warm), each with counter medians and every run, and results/{DIR}.loop.s (the disassembly of loop(), then the order of the calls in main()). It refuses to write the JSON if an event is missing, a run left CPU 7, or a counter group was multiplexed.
- measure_on_m1.sh (runs from any machine) copies the repository to a temporary folder on the M1 (ssh host huy@m1linux, or $M1_HOST), runs run_m1.sh there, copies back whatever result files exist (also after a failure) and deletes the temporary folder. Use it: ./measure_on_m1.sh {DIR} (cold) and ./measure_on_m1.sh {DIR} 5 1 (warm, one warm-up pass)

Steps:
1. Read {DIR}/desc.txt, {DIR}/bench.c, {DIR}/Makefile and any {DIR}/rand_arr_args.txt. BEFORE measuring, create results/{DIR}.notes.md with its first two sections (see step 5): what the benchmark tests, and your expectation for one ROI: how many loop iterations, then per iteration roughly how many instructions, branches, mispredicts and cycles, the L1D load misses for the whole ROI, and what limits the speed (a latency chain, port throughput, branch mispredicts, cache misses). Do not change this section after you see the numbers.
2. Run ./measure_on_m1.sh {DIR} (cold), then ./measure_on_m1.sh {DIR} 5 1 (warm). If it does not build or run on ARM64, fix the cause inside {DIR} only, with the smallest change that keeps what the benchmark measures (for example x86 inline assembly, x86-only headers, or missing includes). Never change the loop's work, sizes, iteration counts or data to make a number look right.
3. Check results/{DIR}.loop.s:
   a. In the "calls in main()" list, the counted call to loop (or the function the ROI measures) must come right after two __ioctl calls (reset, start) and right before the call to m1_roi_end (which stops the counters). If ROI_BEGIN()/ROI_END() sit inside loop() instead of around its call (as in CF1), these calls appear in loop()'s disassembly: then check that the measured work runs after the reset and start ioctls (0x2403, 0x2400) and before the call to m1_roi_end. If the counted work is not between them, the measurement is outside the ROI: report it.
   b. Does the compiled loop still do what desc.txt says? Look for loops that gcc removed, folded into a constant, or vectorized when the test is about scalar behavior, and for branches that gcc turned into branch-free code (csel, csinc, cset) when the test is about branches. If the compiler defeated the test, fix it inside {DIR} (bench.c, or a compiler flag in {DIR}/Makefile), in a way that restores the intended test, never by changing what is measured. For a branch turned into csel, use the fix already used in CCh/bench.c: an empty `__asm__ __volatile__("");` at the start of one arm of the if, with the same comment (adapted to the branch). For a branch gcc deleted because it could prove its direction (as in CCa, where i<zero can never be true), hide the variable from gcc inside the loop with an empty `__asm__("" : "+r"(var));`, as in CCa/bench.c. For a scalar loop that gcc vectorized, add `CFLAGS+=-fno-tree-vectorize` before the include in {DIR}/Makefile, as in EI. Then measure again.
   c. Does the code between ROI_BEGIN() and ROI_END() change its own input (for example sorting an array in place, as CRm does)? If so, the warm pass measures different input than the cold one: say so in the notes, and treat the warm numbers as not comparable.
4. Compare the measured medians in results/{DIR}.json (cold) and results/{DIR}.warm.json (warm) with your expectation from step 1. Instructions and branches should be the same cold and warm (one pass is counted either way); say what warm-up changed (usually mispredicts, cache misses, cycles) and why.
5. Finish results/{DIR}.notes.md. It has no title line, only these sections, in this order (short explanation bullets under the table are fine):
   ## Benchmark   (one line: what it tests, from desc.txt)
   ## Expected (written before measuring)   (from step 1, unchanged)
   ## Changes     (every change you made in {DIR} and why, or "none")
   ## Compiled loop   (2-4 lines: what the loop does in the assembly, whether it is inside the ROI, and whether it still tests what desc.txt says)
   ## Counters that matter   (which counters show the structure this benchmark stresses, and why: name the main one or two of the five we measure (cycles, instructions, branches, branch_mispredicts, l1d_load_misses) and what value means "the test worked"; then any event we do not measure yet that would show it better, by name only, unless its Firestorm event number is in this prompt (0xc1 = L1 dTLB misses). Never guess an event number.)
   ## Expected vs measured   (one table, rows: loop iterations, instructions, branches, mispredicts, cycles, each per iteration; L1D load misses per ROI; IPC. Columns: expected, measured cold, measured warm; if you changed the build, add a first column with the first build's numbers, since the fixed build overwrites its JSON. "Per iteration" means per execution of the measured loop body, or per call for a recursive benchmark; say which.)
   ## Verdict   (one of: OK, OK WITH NOTES, PROBLEM; plus one or two sentences)
6. Commit the {DIR} changes and the four results files (results/{DIR}.json, results/{DIR}.warm.json, results/{DIR}.loop.s, results/{DIR}.notes.md) to the current branch in one commit titled "{DIR}: port to ARM64 and measure on the M1". Do not push.

Rules:
- Do not edit files outside {DIR} and results/. If the shared files (common.h, m1_roi.h, make.rules, run_m1.sh, measure_on_m1.sh, the Python scripts) need a change, stop and report what and why instead, without committing.
- Do not leave anything on the M1. measure_on_m1.sh deletes its temporary folder. Read-only checks over ssh are fine; anything you create there, delete before you finish.
- If the M1 cannot be reached, or measuring fails and you cannot fix it inside {DIR}, stop and say so; do not invent numbers.

When you finish, report: the verdict, every change and why, the expected vs measured table, the commit hash, and anything in this prompt that was unclear or that you had to work around.

Done means: {DIR} builds and runs on the M1, loop is inside the ROI, results/{DIR}.json and results/{DIR}.warm.json exist, and results/{DIR}.notes.md explains whether the numbers match what the benchmark is meant to test.
```

## Notes

- Counters: two groups so the kernel never multiplexes them (`0x02,0x8c,0x8d,0xcb` and `0x02,0x8c,0xbf`). Cycles and instructions come from the first group.
- Cold: each run is a fresh process, so caches start empty. The branch predictor is only partly cold: it keeps some of what it learned from the previous run of the same program (seen on CCh: 8,061 down to 7,071 mispredicts over 8 back-to-back runs). Warm (`5 1`): one uncounted pass of the ROI first, via setjmp/longjmp in m1_roi.h. The medians are over 5 runs per group.
- Measured cold vs warm: MD L1D load misses 246 cold vs 0 warm; ED1 the same both ways (nothing to learn). CCh mispredicts are order-dependent: 21,678 cold (measured right after ten warm runs) vs 28,466 warm, and 42,061 in an earlier cold run, with identical instructions and branches. Branch benchmarks' mispredict counts are not yet reproducible until runs are separated by something that resets the branch predictor.
- Which counters to measure per benchmark (Karu's third question) is answered in each notes file's "Counters that matter" section. Every run still measures the same five events, so results stay comparable across directories.
- Warm-up fix (m1_roi.h, after MI): m1_roi_end is now out of line and opaque to gcc (noinline, noipa). Before, gcc could see its longjmp and delete the warm-up call to a side-effect-free loop(), so the warm pass ran nothing; this hit CCm, CS1, CS3, ED1, EF, EI, EM1, EM5 and MC, which were re-measured. The fix adds about 5-13 counted instructions of counter code per ROI. Directories measured before the fix whose warm-up call was present keep their results.
- User-mode only (`exclude_kernel`): page faults and other kernel time inside the ROI are not counted.
- gcc 16 `-O3` on ARM64 can defeat a test in two ways seen so far: moving a side-effect-free `loop()` out of the ROI (fixed for every directory by `-fno-ipa-pure-const` in make.rules), and turning an unpredictable `if/else` into branch-free code (each directory checks this in step 3b).
