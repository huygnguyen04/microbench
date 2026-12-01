# One-shot prompt: port and measure one directory on the M1

Copy everything in the box below into a coding agent, with `{DIR}` replaced by one directory name (for example `CCh`). One directory per agent run. The agent must run from this repository's root.

```text
Port the benchmark in directory {DIR} of this microbench repository so it builds and runs on our Apple M1 (ARM64, Asahi Linux), then measure it with hardware counters and save the results. Work only on {DIR}.

What is already done (do not redo it, and do not edit these files):
- common.h: on ARM64 Linux, ROI_BEGIN()/ROI_END() count hardware events around the region of interest (see m1_roi.h). The x86 MAGIC markers are not used on ARM.
- rand_c_arr.py and lfsr-taps.py run on Python 3; rand_c_arr.py is seeded, so randArr.h is the same on every build.
- run_m1.sh (runs on the M1) builds one directory, runs it pinned to Firestorm CPU 7 under the m1lab lock, and writes results/{DIR}.json and results/{DIR}.loop.s.
- measure_on_m1.sh (runs from any machine) copies the repository to a temporary folder on the M1 (ssh host huy@m1linux, or $M1_HOST), runs run_m1.sh there, copies the two result files back and deletes the temporary folder. Use it: ./measure_on_m1.sh {DIR}

Steps:
1. Read {DIR}/desc.txt, {DIR}/bench.c, {DIR}/Makefile and any {DIR}/rand_arr_args.txt. Write down, before measuring, what the benchmark should show on an out-of-order core: per loop iteration, roughly how many instructions, branches, mispredicts and L1D load misses, and what limits its speed (a latency chain, port throughput, branch mispredicts, cache misses).
2. Run ./measure_on_m1.sh {DIR}. If it does not build or run on ARM64, fix the cause inside {DIR} only, with the smallest change that keeps what the benchmark measures (for example x86 inline assembly, x86-only headers, or missing includes). Never change the loop's work, sizes, iteration counts or data to make a number look right.
3. Check results/{DIR}.loop.s: does the compiled loop() still do what desc.txt says? Look for loops that gcc removed, folded into a constant, unrolled into something else, or vectorized when the test is about scalar behavior. If the compiler defeated the test, say so, and fix it in {DIR}/bench.c only in a way that restores the intended test (for example a volatile or an opaque input), never by changing what is measured.
4. Compare the measured medians in results/{DIR}.json with your expectation from step 1. Check "multiplexed" is false and "cpus" is [7].
5. Write results/{DIR}.notes.md with exactly these sections:
   ## Benchmark   (one line: what it tests, from desc.txt)
   ## Changes     (every change you made in {DIR} and why, or "none")
   ## Compiled loop   (2-4 lines: what the loop does in the assembly, and whether it still tests what desc.txt says)
   ## Expected vs measured   (a small table per loop iteration or per ROI: instructions, branches, mispredicts, L1D load misses, cycles; expected and measured)
   ## Verdict   (one of: OK, OK WITH NOTES, PROBLEM; plus one or two sentences)
6. Commit {DIR} changes and the three results files (results/{DIR}.json, results/{DIR}.loop.s, results/{DIR}.notes.md) to the current branch in one commit titled "{DIR}: port to ARM64 and measure on the M1". Do not push.

Rules:
- Do not edit files outside {DIR} and results/. If the shared files (common.h, m1_roi.h, make.rules, run_m1.sh, measure_on_m1.sh, the Python scripts) need a change, stop and report what and why instead.
- Do not leave anything on the M1: measure_on_m1.sh deletes its temporary folder; do not copy files there any other way.
- If the M1 cannot be reached, stop and say so; do not invent numbers.

Done means: {DIR} builds and runs on the M1, results/{DIR}.json has counter medians with multiplexed false on CPU 7, and results/{DIR}.notes.md explains whether the numbers match what the benchmark is meant to test.
```

## Notes

- Counters: two groups so the kernel never multiplexes them (`0x02,0x8c,0x8d,0xcb` and `0x02,0x8c,0xbf`). Cycles and instructions come from the first group.
- Each run is a fresh process, so caches and the branch predictor start cold for every ROI. The medians are over 5 runs per group.
- User-mode only (`exclude_kernel`): page faults and other kernel time inside the ROI are not counted.
