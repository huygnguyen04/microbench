# microbench: simple microbenchmarks, ported to the Apple M1

A suite of tiny C benchmarks, each built to stress one micro-architectural structure of an out-of-order core: branch prediction, the return stack, execution latency and throughput, the L1D, L2 and memory, the instruction cache, and store handling. The original suite (Tony Nowatzki, 2015; see `README`) was written for x86 and gem5. This branch (`arm64-port`) ports all 40 benchmarks to the Apple M1 (Firestorm cores, Asahi Linux) and measures each one with the hardware performance counters. For the 10 benchmarks that do not test their target on the M1, it adds an M1 version `DIR_m1` that does.

Each directory has `bench.c`, a `Makefile` and a short `README.md`: what it tests, the original description, its result on the M1 and what we changed. The full analysis of each one is in `results/DIR.notes.md`.

## How a measurement works

- `ROI_BEGIN()` / `ROI_END()` (in `common.h`) mark the region of interest. On ARM64 Linux they call `m1_roi.h`, which counts hardware events around that region only, with `perf_event_open`, user mode only.
- Counters (raw Firestorm events): `0x02` cycles, `0x8c` instructions, `0x8d` branches, `0xcb` branch mispredicts, `0xbf` L1D load misses. They are measured in two groups (`0x02,0x8c,0x8d,0xcb` and `0x02,0x8c,0xbf`), 5 runs each, so nothing is multiplexed.
- Every run is pinned to Firestorm CPU 7, under a lab lock so runs never overlap.
- **Cold or warm.** Cold: a fresh process. Warm: the region runs N times uncounted first (`M1ROI_WARMUP=N`, via setjmp/longjmp), then once counted.
- **Branch predictor scrub.** The M1's branch predictor keeps what it learned across processes, so a run's mispredicts used to depend on what ran before it. `bp_scrub` runs for about 45 ms before every counted run and leaves the predictor in one fixed state (`M1_SCRUB=0` turns it off). See `bp_scrub/REPORT.md`.

## Running it

On the M1 (needs gcc, glibc-static, python3 and the counters enabled):

```
./run_m1.sh CCh          # cold, 5 runs per counter group -> results/CCh.json
./run_m1.sh CCh 5 1      # warm, 1 uncounted pass first  -> results/CCh.warm.json
```

From another machine with ssh access to the M1 (copies the repo to a temp folder there, runs, copies the results back, deletes the folder):

```
./measure_on_m1.sh CCh
./measure_on_m1.sh CCh 5 1
```

Each run also writes `results/DIR.loop.s`, the disassembly of `loop()` and the order of the calls in `main()`, to check that the measured loop is what gcc really kept, inside the region.

## What we changed from the original suite

- **Build (`make.rules`, `common.h`, `m1_roi.h`):** ARM64 counters instead of the x86 magic markers; `-fno-ipa-pure-const` so gcc cannot move `loop()` out of the measured region; `m1_roi_end` kept out of line so gcc cannot delete the warm-up pass.
- **Per benchmark, only where gcc defeated the test:** an empty `asm` to keep a branch gcc turned into `csel` (CCh, CCe, CCl) or deleted (CCa); `-fno-tree-vectorize` where gcc vectorized a scalar test (EI, STc); `--param case-values-threshold=5` so a switch compiles to a jump table as on x86 (CS1, CS3). No benchmark's work, sizes or data were changed.
- **M1 versions (`DIR_m1`):** for MC, MIM, MIM2, ML2, ML2_BW_ld, ML2_BW_st, ML2_BW_ldst, MM, MM_st and MIP. The two common causes: arrays that are never written map to Linux's shared zero page, so they never miss in the cache; and sizes picked for x86 caches fit in the M1's larger ones (L1D 128 KB, L1I 192 KB, L2 12 MB, 16 KB pages). The originals are kept unchanged.
- **Scripts:** Python 3 and seeded data generation (`rand_c_arr.py`, `lfsr-taps.py`), `run_m1.sh`, `measure_on_m1.sh`, `bp_scrub/`, and `PORTING_PROMPT.md`, the one-shot agent prompt used to port each directory. The upstream `desc.txt` files were replaced by each directory's `README.md` (the "Original description" line keeps their text).

## The benchmarks

Verdict: **OK** = the benchmark tests what it says on the M1; **OK WITH NOTES** = it does, with caveats in its notes; **PROBLEM** = it does not (see its `_m1` version). Numbers are medians on the M1; "iter" is one iteration of the measured loop as defined in each README.

| Benchmark | What it tests | Verdict | Key M1 result |
|---|---|---|---|
| [CCa](CCa/) | A branch that is never taken | OK WITH NOTES | 4.00 cyc/iter, 33 mispredicts/ROI cold and warm |
| [CCe](CCe/) | A data branch on alternating data | OK WITH NOTES | 3.48 cyc/iter, 33 mispredicts/ROI (all loop exits) |
| [CCh](CCh/) | A branch on random data | OK WITH NOTES | cold 0.32 mispred/iter, 7.32 cyc; warm 0.24, 6.09 |
| [CCh_st](CCh_st/) | A random branch with a store in one arm | OK WITH NOTES | cold 216 mispredicts/ROI, warm 10 |
| [CCl](CCl/) | A random branch between two large blocks | OK WITH NOTES | 18.9 cyc/iter cold and warm; cold 185 mispredicts |
| [CCm](CCm/) | A branch taken once every 256 iterations | OK | 4.00 cyc/iter, 33 mispredicts/ROI (same as CCa) |
| [CF1](CF1/) | Calls to a function that contains a loop | OK | 4.8 cyc/inner iter, 11 mispredicts/ROI cold |
| [CRd](CRd/) | Deep recursion | OK WITH NOTES | 6.72 cyc/call, 0.036 mispredicts/call (152 deep) |
| [CRf](CRf/) | Recursive Fibonacci | OK WITH NOTES | 6.58 cyc/call cold, 6.43 warm |
| [CRm](CRm/) | Recursive merge sort | OK WITH NOTES | cold 1,267 mispredicts, 123 cyc/merge |
| [CS1](CS1/) | 10-way switch, a different case every iteration | OK WITH NOTES | 5.29 / 4.93 cyc/iter cold/warm; 18 / 7 mispredicts |
| [CS3](CS3/) | 30-value switch, a new case every third iteration | OK WITH NOTES | 2.16 / 2.19 cyc/iter; 64 / 8 mispredicts |
| [DP1d](DP1d/) | Data-parallel loop on doubles | OK WITH NOTES | 1.54 / 1.33 cyc/elem cold/warm |
| [DP1f](DP1f/) | Data-parallel loop on floats | OK WITH NOTES | 1.33 / 1.19 cyc/elem, IPC 7.55 warm |
| [DPcvt](DPcvt/) | Data-parallel loop with float/double conversion | OK | 1.30 / 1.20 cyc/elem, IPC 7.54 warm |
| [DPT](DPT/) | Data-parallel sin() calls (float array) | OK WITH NOTES | 7.06 / 7.05 cyc/elem (sin(0) fast path) |
| [DPTd](DPTd/) | Data-parallel sin() calls (double array) | OK WITH NOTES | 7.31 / 7.20 cyc/elem (sin(0) fast path) |
| [ED1](ED1/) | Chain of dependent integer divisions | OK | 7.01 cyc/iter (sdiv latency), cold = warm |
| [EF](EF/) | 8 independent FP multiplies per iteration | OK | 4.10 / 4.04 cyc/iter (FMUL latency 4) |
| [EI](EI/) | Independent integer adds per iteration | OK WITH NOTES | 2.26 cyc/iter, IPC 3.99 |
| [EM1](EM1/) | One integer multiply chain | OK | 3.01 cyc/iter cold and warm (mul latency) |
| [EM5](EM5/) | Five linked integer multiply chains | OK WITH NOTES | 3.76 cyc/iter cold and warm (3.75 predicted) |
| [M_Dyn](M_Dyn/) | Loads/stores whose aliasing changes every iteration | OK WITH NOTES | 18.5 cyc/iter cold, 17.6 warm (L1D set conflict) |
| [MC](MC/) | L1D conflict misses, 9 same-set load streams | PROBLEM | 1 L1D miss/ROI cold, 0 warm (zero page) |
| [MC_m1](MC_m1/) | L1D conflict misses, 16 same-set load streams | OK | 64% of loads miss; 14.7 vs 6.6 cyc/iter spread out |
| [MCS](MCS/) | L1D conflict misses, 9 same-set store streams | OK WITH NOTES | 16.7 vs 5.0 cyc/iter with stores spread out |
| [MD](MD/) | Linked-list pointer chase in L1D | OK | 3.02 cyc/node warm, 0 L1D misses |
| [MI](MI/) | 8 independent load streams in L1D | OK WITH NOTES | 9.37 cyc/iter warm (vector loop), 0 misses |
| [MIM](MIM/) | 8 load streams meant to miss L1D | PROBLEM | 209 misses cold, 1 warm of 16,384 (zero page) |
| [MIM_m1](MIM_m1/) | 8 load streams missing L1D, no set conflicts | OK | 99.9% of loads miss; 16.0 cyc/iter |
| [MIM2](MIM2/) | 8 load streams with 2 coalescing pairs | PROBLEM | 137 misses cold, 0 warm (zero page) |
| [MIM2_m1](MIM2_m1/) | 8 load streams, 2 coalescing pairs, missing L1D | OK | 12.3 vs 16.0 cyc/iter (6 vs 8 lines) |
| [MIP](MIP/) | Large straight-line code region (I-cache misses) | PROBLEM | 24,766 cyc/pass cold = warm; 43 KB fits the 192 KB L1I |
| [MIP_m1](MIP_m1/) | 512 KB straight-line code region (I-cache misses) | OK WITH NOTES | 3.84 cyc per 8 instr vs 1.33 when it fits L1I |
| [ML2](ML2/) | Dependent-load walk over a 1 MB array (L2 latency) | PROBLEM | 18.8 cyc/load warm, 0 L1D misses (zero page) |
| [ML2_BW_ld](ML2_BW_ld/) | Independent loads over 1 MB (L2 load bandwidth) | PROBLEM | 5.07 cyc/struct warm, 0 misses; LFSR-bound |
| [ML2_BW_ld_m1](ML2_BW_ld_m1/) | 8 parallel LFSR walks, loads (L2 load bandwidth) | OK WITH NOTES | 2.02 cyc/struct warm vs 1.72 in L1D; 57 B/cyc |
| [ML2_BW_ldst](ML2_BW_ldst/) | Independent loads+stores over 1 MB (L2 bandwidth) | PROBLEM | 5.16 cyc/struct on 1 MB vs 5.15 on 64 KB |
| [ML2_BW_ldst_m1](ML2_BW_ldst_m1/) | 8 parallel LFSR walks, loads+stores (L2 bandwidth) | OK WITH NOTES | 2.75 cyc/struct warm vs 1.72 in L1D |
| [ML2_BW_st](ML2_BW_st/) | Independent stores over 1 MB (L2 store bandwidth) | PROBLEM | 4.50 cyc/store on 1 MB and on 64 KB alike |
| [ML2_BW_st_m1](ML2_BW_st_m1/) | 8 parallel LFSR walks, stores (L2 store bandwidth) | OK WITH NOTES | 1.88 cyc/store warm vs 1.22 in L1D |
| [ML2_m1](ML2_m1/) | Dependent-load walk, 1 MB with real pages | OK | 24.2 cyc/load warm, 90.5% L1D misses |
| [ML2_st](ML2_st/) | Dependent-load walk with a store per step | OK WITH NOTES | 28.0 cyc/iter warm, 90.5% L1D load misses |
| [MM](MM/) | Linked-list walk meant to miss in all caches | PROBLEM | 5.90 cyc/node cold, 5.81 warm (list fits in L2) |
| [MM_m1](MM_m1/) | Linked-list walk from DRAM (192 MB, random order) | OK | 386 cyc/node cold and warm, 2.0 L1D misses/node |
| [MM_st](MM_st/) | Linked-list walk with stores, meant to miss in all caches | PROBLEM | 6.29 cyc/node cold, 6.28 warm (list fits in L2) |
| [MM_st_m1](MM_st_m1/) | Linked-list walk with stores from DRAM (192 MB, random) | OK WITH NOTES | 361 cyc/node cold, 358 warm |
| [STc](STc/) | Consecutive stores to an L1-resident block | OK WITH NOTES | 1.05 cyc/store warm (1 taken branch/cycle) |
| [STL2](STL2/) | Random stores over an L2-resident array | OK WITH NOTES | 4.16 cyc/store warm, same as stores in L1D |
| [STL2b](STL2b/) | Strided stores conflicting in a few L1D sets | OK WITH NOTES | 7.22 cyc/store warm vs 1.17 spread over all sets |
