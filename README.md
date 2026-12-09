# microbench: simple microbenchmarks, ported to the Apple M1

A suite of tiny C benchmarks, each built to stress one micro-architectural structure of an out-of-order core: branch prediction, the return stack, execution latency and throughput, the L1D, L2 and memory, the instruction cache, and store handling. The original suite (Tony Nowatzki, 2015; see `README`) was written for x86 and gem5. This branch (`arm64-port`) ports all 40 benchmarks to the Apple M1 (Firestorm cores, Asahi Linux) and measures each one with the hardware performance counters. Where a benchmark does not test its target on the M1, or only partly, it adds an M1 version `DIR_m1` that does (25 of them); the originals are kept unchanged. It also adds 16 new benchmarks (memory dependence prediction, store-to-load forwarding, the out-of-order window, memory-level parallelism, the TLBs and an instruction latency/throughput table; see [New benchmarks](#new-benchmarks)). All 81 directories were measured cold and warm with the same method (see below).

Each directory has `bench.c`, a `Makefile` and a short `README.md`: what it tests, the original description, its result on the M1 and what we changed. The full analysis of each one is in `results/DIR.notes.md`.

## How a measurement works

- `ROI_BEGIN()` / `ROI_END()` (in `common.h`) mark the region of interest. On ARM64 Linux they call `m1_roi.h`, which counts hardware events around that region only, with `perf_event_open`, user mode only.
- Counters (raw Firestorm events): `0x02` cycles, `0x8c` instructions, `0x8d` branches, `0xcb` branch mispredicts, `0xbf` L1D load misses, and since December 2026 also `0xc0` L1D store misses, `0xa8` L1D writebacks (64-byte units), `0xdb` L1I demand misses, `0xc4` memory-order violations, `0xc5`/`0xc6` conditional/indirect mispredicts (they add up to `0xcb`), `0xc8`/`0xca` return/indirect-call mispredicts, `0x90` taken branches, `0x08` data page-table walks (L2 TLB misses), `0x95`/`0x96` integer loads/stores and `0x98`/`0x99` SIMD/FP loads/stores. They are measured in nine groups of at most 4 events, each with cycles and instructions (`0x02,0x8c,0x8d,0xcb`, `0x02,0x8c,0xbf`, then `0x02,0x8c,` plus `0xc0,0xa8` / `0xdb,0xc4` / `0xc5,0xc6` / `0xc8,0xca` / `0x90,0x08` / `0x95,0x96` / `0x98,0x99`), 5 runs each, so nothing is multiplexed. Each event was checked against a known count; see [results/COUNTERS.md](results/COUNTERS.md) for what each one counts and which events can share a group. Every result in `results/` was measured with all nine groups.
- Every run is pinned to Firestorm CPU 7, under a lab lock so runs never overlap.
- **Cold or warm.** Cold: a fresh process. Warm: the region runs N times uncounted first (`M1ROI_WARMUP=N`, via setjmp/longjmp), then once counted.
- **Priming run.** Right after the build, the benchmark runs once uncounted, so no counted run is the first run of a freshly built binary (that run was often slower). `M1_PRIME=0` turns it off. See [results/REPEATABILITY.md](results/REPEATABILITY.md) for exactly what cold and warm reset, and the tests that checked it: other cores, other run orders, scrub on/off, and how many warm-up passes are needed.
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

The new benchmarks take parameters as `MB_*` environment variables (recorded in the JSON as `params`) and are run as a sweep over the points listed in `DIR/sweep.txt`:

```n./run_sweep_m1.sh MDP_capacity   # on the M1: every point in MDP_capacity/sweep.txt -> results/MDP_capacity.TAG.json, results/MDP_capacity.sweep.md
M1_TAG=n64 MB_PAIRS=64 ./run_m1.sh MDP_capacity 5 1   # one point by hand -> results/MDP_capacity.n64.warm.json
```

`M1_GROUPS` measures only some counter groups (for example `M1_GROUPS="1 4"`), which sweeps use to save time. Their code is generated at run time (`jit_a64.h`), so `loop.s` also holds the disassembly of the generated code.

## What we changed from the original suite

- **Build (`make.rules`, `common.h`, `m1_roi.h`):** ARM64 counters instead of the x86 magic markers; `-fno-ipa-pure-const` so gcc cannot move `loop()` out of the measured region; `m1_roi_end` kept out of line so gcc cannot delete the warm-up pass.
- **Per benchmark, only where gcc defeated the test:** an empty `asm` to keep a branch gcc turned into `csel` (CCh, CCe, CCl) or deleted (CCa); `-fno-tree-vectorize` where gcc vectorized a scalar test (EI, STc); `--param case-values-threshold=5` so a switch compiles to a jump table as on x86 (CS1, CS3). No benchmark's work, sizes or data were changed.
- **M1 versions (`DIR_m1`), 25 in all.** The originals are kept unchanged; each `_m1` README says exactly what changed.
  - Benchmarks that never touched their target on the M1: MC, MIM, MIM2, ML2, ML2_BW_ld, ML2_BW_st, ML2_BW_ldst, MM, MM_st, MIP. Causes: arrays that are never written map to Linux's shared zero page, so they never miss in the cache; sizes picked for x86 caches fit in the M1's larger ones (L1D 128 KB, L1I 192 KB, L2 12 MB, 16 KB pages); a single LFSR address chain is slower than the cache it should stress.
  - Benchmarks that tested their description only partly: CCh, CCh_st, CCl (the random pattern repeats, so the predictor learns it; now it never repeats), CRd (152 deep, not 1000), CRm (warm runs sorted already-sorted data), DP1d, DP1f (L1D misses from capacity and the zero page), DPT, DPTd (`sin(0)` fast path), EI, EM5 (gcc changed the dependence structure), MI, STc (vectorized, or limited by one taken branch per cycle), M_Dyn (a set conflict hid the dependences), STL2 (the LFSR hid the store misses).
- **Scripts:** Python 3 and seeded data generation (`rand_c_arr.py`, `lfsr-taps.py`), `run_m1.sh`, `measure_on_m1.sh`, `bp_scrub/`, and `PORTING_PROMPT.md`, the one-shot agent prompt used to port each directory. The upstream `desc.txt` files were replaced by each directory's `README.md` (the "Original description" line keeps their text).

## The benchmarks

Each benchmark has a narrow, checkable **OK criterion** ("OK means" below, and in each README), written from its original description and the code, not from the results: 2-4 conditions tied to counters or a control (for example "conditional mispredicts >= 0.45 per iteration, cold and warm"). The verdict is judged against it:

- **OK**: every condition passes.
- **OK WITH NOTES**: every condition passes, but a named caveat changes how the numbers can be used (stated in its README).
- **PROBLEM**: at least one condition fails. Every PROBLEM verdict also has an "interpretation check" in its notes (could the authors have meant something under which it passes?), and every PROBLEM directory has an `_m1` version that passes the same criterion.

Totals for the ported suite: 32 OK, 16 OK WITH NOTES, 17 PROBLEM (all 17 fixed by an `_m1` version). The 16 new benchmarks: 14 OK, 2 OK WITH NOTES (table at the end). Numbers are medians of 5 runs on the M1 with all nine counter groups, the scrub and the priming run (`results/DIR.json` is the reference; 48 directories' notes quote the previous sweep, which agrees with it within the tolerances in REPEATABILITY.md); "iter" is one iteration of the measured loop as defined in each README. One effect applies to the whole suite and is not repeated per benchmark: data written just before `ROI_BEGIN()` can still miss in the L1D in cold runs only (cause not determined; see [results/REPEATABILITY.md](results/REPEATABILITY.md)), so L1D-resident rates are read from warm runs.

Other documents: [results/COUNTERS.md](results/COUNTERS.md) (what each counter counts and how it was validated), [results/REPEATABILITY.md](results/REPEATABILITY.md) (what cold and warm mean, the repeatability tests and results), [results/NEW_BENCHMARK_IDEAS.md](results/NEW_BENCHMARK_IDEAS.md) (microbenchmark ideas; 16 of them are now built).

| Benchmark | What it tests | Verdict | Key M1 result | OK means |
|---|---|---|---|---|
| [CCa](CCa/) | A branch that is never taken | OK | 4.00 cyc/iter, 35 mispredicts/ROI warm | real b.gt never taken; <=0.01 mispred/iter; cycles within 5% of no-branch build |
| [CCe](CCe/) | A data branch on alternating data | OK | 3.47 cyc/iter, 36 mispredicts/ROI warm | real cbnz, not csel; <=0.01 mispred/iter cold+warm |
| [CCh](CCh/) | Random branch; its 16K pattern repeats 8 times | PROBLEM | 0.32 / 0.24 mispred/iter cold/warm | real cbnz; cond mispredicts >= 0.45/iter cold+warm |
| [CCh_m1](CCh_m1/) | Random branch that never repeats | OK | 0.50 mispred/iter, 13.8 cyc per mispredict | real cbnz; cond mispredicts >= 0.45/iter cold+warm |
| [CCh_st](CCh_st/) | Random branch + store; 256-outcome pattern repeats | PROBLEM | 0.027 / 0.001 mispred/iter | cbnz + store in one arm; cond mispredicts >= 0.45/iter |
| [CCh_st_m1](CCh_st_m1/) | Never-repeating random branch + store | OK | 14.2 vs 14.1 cyc per mispredict with/without store | cbnz + store in one arm; cond mispredicts >= 0.45/iter |
| [CCl](CCl/) | Random branch between large blocks; pattern repeats | PROBLEM | 0.088 / 0.004 mispred/iter, 18.9 cyc/iter | cbnz between large blocks; cond mispredicts >= 0.45/iter |
| [CCl_m1](CCl_m1/) | Never-repeating random branch, large blocks | OK | 0.50 mispred/iter; penalty ~0 (15.4 if branch waits) | cbnz between large blocks; cond mispredicts >= 0.45/iter |
| [CCm](CCm/) | A branch taken once every 256 iterations | OK | 4.00 cyc/iter; taken exactly 32x per ROI | real b.eq taken 32x; <=0.01 mispred/iter; cycles within 5% of CCa |
| [CF1](CF1/) | Calls to a function that contains a loop | OK | 4.71 cyc/inner iter warm; 0 of 560 returns mispredicted | real calls; loop as written; 0 return mispredicts |
| [CRd](CRd/) | Deep recursion (152 deep, not 1000) | OK WITH NOTES | 6.71 cyc/call; 13,649 return mispredicts | counts match call tree; 1000 deep; return mispredicts > 0 |
| [CRd_m1](CRd_m1/) | Recursion 1000 deep | OK | 7.41 cyc/call; 14.7% of returns mispredicted | counts match call tree; 1000 deep; return mispredicts > 0 |
| [CRf](CRf/) | Recursive Fibonacci | OK | 6.43 cyc/call warm; 0 return mispredicts | counts match call tree; 0 return mispredicts |
| [CRm](CRm/) | Recursive merge sort, in place | OK WITH NOTES | 122 cyc/merge; 0.74 cond mispredicts/step | compare is a branch; >= 0.4 cond mispred/step on random input |
| [CRm_m1](CRm_m1/) | Merge sort of the same random data every pass | OK | 124 cyc/merge cold, 67 warm | compare is a branch; >= 0.4 cond mispred/step on random input |
| [CS1](CS1/) | 10-way switch, a new case every time | OK | 4.93 cyc/dispatch; 4 indirect mispredicts warm | one jump-table br per dispatch; warm indirect mispred <= 0.05/dispatch |
| [CS3](CS3/) | 30-value switch, a new case every third time | OK WITH NOTES | 2.19-2.23 cyc/iter (two levels); 29 indirect mispredicts cold | one jump-table br; indirect mispred <= 0.01/dispatch |
| [DP1d](DP1d/) | Data-parallel loop on doubles (126.5 KB) | OK WITH NOTES | 1.30 cyc/elem warm; 508 load + 381 store misses | 2 loads + 1 store per element; warm <= 1.46 cyc/elem |
| [DP1d_m1](DP1d_m1/) | Data-parallel doubles, L1D-resident (32 KB) | OK | 1.14 cyc/elem warm; 0 L1D misses | 2 loads + 1 store per element; warm <= 1.46 cyc/elem |
| [DP1f](DP1f/) | Data-parallel loop on floats | OK WITH NOTES | 1.14 cyc/elem warm; 33-125 zero-page misses | 2 loads + 1 store per element; warm <= 1.46 cyc/elem |
| [DP1f_m1](DP1f_m1/) | Data-parallel floats, arrays written first | OK | 1.15 cyc/elem warm; 0 L1D misses (median) | 2 loads + 1 store per element; warm <= 1.46 cyc/elem |
| [DPcvt](DPcvt/) | Data-parallel loop with float/double conversion | OK | 1.20 cyc/elem warm | fcvt/fmul/fcvt per element; warm <= 1.46 cyc/elem |
| [DPT](DPT/) | Data-parallel sin() calls (float, all-zero input) | PROBLEM | 7.06 cyc/elem warm; 35 instr per sin (sin(0) path) | 4,096 sin calls in ROI; >= 60 instr per call inside sin |
| [DPT_m1](DPT_m1/) | Data-parallel sin() on real arguments (float) | OK | 13.4 cyc/elem warm; 84.6 instr inside sin | 4,096 sin calls in ROI; >= 60 instr per call inside sin |
| [DPTd](DPTd/) | Data-parallel sin() calls (double, all-zero input) | PROBLEM | 7.20 cyc/elem warm; 35 instr per sin (sin(0) path) | 2,048 sin calls in ROI; >= 60 instr per call inside sin |
| [DPTd_m1](DPTd_m1/) | Data-parallel sin() on real arguments (double) | OK | 12.6 cyc/elem warm; 85.2 instr inside sin | 2,048 sin calls in ROI; >= 60 instr per call inside sin |
| [ED1](ED1/) | Chain of dependent integer divisions | OK | 7.01 cyc/iter (sdiv latency) | 1 sdiv/iter on the previous result; cycles = 7 +-5% |
| [EF](EF/) | 8 independent FP multiplies per iteration | OK | 4.05 cyc/iter warm (fmul latency 4) | 8 independent fmul/iter; cycles = 4 +-5% |
| [EI](EI/) | Independent integer adds (gcc merges 8 into 6) | PROBLEM | 2.26 cyc/iter; 3.5 ALU ops/cycle | 8 distinct adds/iter; >= 5 integer ALU ops/cycle |
| [EI_m1](EI_m1/) | 8 independent integer adds, unrolled | OK | 1.59 cyc/iter; 5.8 ALU ops/cycle (6 ALUs) | 8 distinct adds/iter; >= 5 integer ALU ops/cycle |
| [EM1](EM1/) | One integer multiply chain | OK | 3.01 cyc/iter (mul latency) | 1 mul/iter on the previous result; cycles = 3 +-5% |
| [EM5](EM5/) | Five multiplies in a ring spanning 4 iterations | OK WITH NOTES | 3.76 cyc/iter (ring, not a 15-cycle chain) | one length-5 mul chain; cycles = its latency +-5% |
| [EM5_m1](EM5_m1/) | Serial chain of 5 integer multiplies per iteration | OK | 15.0 cyc/iter cold and warm | 5 muls each reading the previous; cycles = 15 +-5% |
| [M_Dyn](M_Dyn/) | Changing load/store aliasing (all slots in one set) | PROBLEM | 17.4 cyc/iter; 312 order violations/ROI | 1 load + 1 store/iter; warm L1D misses <= 0.01/iter |
| [M_Dyn_m1](M_Dyn_m1/) | Changing load/store aliasing, no set conflict | OK | 4.68 cyc/iter; 0 order violations | 1 load + 1 store/iter; warm L1D misses <= 0.01/iter |
| [MC](MC/) | L1D conflict misses, 9 same-set load streams | PROBLEM | 1 L1D miss/ROI cold, 0 warm (zero page) | > 8 same-set lines on real memory; >= 10% of loads miss warm |
| [MC_m1](MC_m1/) | L1D conflict misses, 16 same-set load streams | OK | 64% of loads miss; 14.7 vs 6.6 cyc/iter control | > 8 same-set lines on real memory; >= 10% of loads miss warm |
| [MCS](MCS/) | L1D conflict misses, 9 same-set store streams | OK | 10,724 store misses (14.5%); 16.7 vs 5.0 cyc/iter | > 8 same-set lines; >= 10% of stores miss; >= 10% slower than control |
| [MD](MD/) | Linked-list pointer chase in L1D | OK | 3.02 cyc/node warm, 0 L1D misses | pointer chase; <= 1% warm misses; 3.0-3.6 cyc/node |
| [MI](MI/) | 8 independent load streams in L1D (vectorized) | OK WITH NOTES | 2.35 cyc per 8 loads warm, 0 misses | every element loaded, no load-load dependence; <= 1% warm misses |
| [MI_m1](MI_m1/) | 8 scalar independent load streams in L1D | OK | 2.98 loads/cycle warm (3 load ports) | every element loaded, no load-load dependence; <= 1% warm misses |
| [MIM](MIM/) | 8 load streams meant to miss L1D | PROBLEM | 1 warm miss of 16,384 (zero page) | 8 independent loads; >= 80% miss warm |
| [MIM_m1](MIM_m1/) | 8 load streams missing L1D, no set conflicts | OK | 100% miss; 2.00 cyc per miss (~8.5 in flight) | 8 independent loads; >= 80% miss warm |
| [MIM2](MIM2/) | 8 load streams with 2 coalescing pairs | PROBLEM | 0 warm misses (zero page) | same-line pairs as separate loads; >= 80% miss warm |
| [MIM2_m1](MIM2_m1/) | 8 load streams, 2 coalescing pairs, missing L1D | OK | 0.77 of MIM_m1's cycles (6/8 lines = 0.76) | same-line pairs as separate loads; >= 80% miss warm |
| [MIP](MIP/) | Large straight-line code region (44 KB) | PROBLEM | 0 warm L1I demand misses; fits the 192 KB L1I | region > 192 KB; >= 1.5x slower per instr than a fitting control |
| [MIP_m1](MIP_m1/) | 512 KB straight-line code region | OK WITH NOTES | 3.84 vs 1.33 cyc per 8 instr when it fits L1I | region > 192 KB; >= 1.5x slower per instr than a fitting control |
| [ML2](ML2/) | Dependent-load walk over 1 MB (L2 latency) | PROBLEM | 0 L1D load misses warm, 18.8 cyc/step (zero page) | >= 80% of loads miss L1D warm; 20-35 cyc/step; dependent chain |
| [ML2_BW_ld](ML2_BW_ld/) | Independent loads over 1 MB (L2 bandwidth) | PROBLEM | 0 L1D misses warm; 5.07 cyc/struct (LFSR-bound) | >= 0.8 load misses/struct; 1 MB >= 10% slower than 64 KB control |
| [ML2_BW_ld_m1](ML2_BW_ld_m1/) | 8 parallel LFSRs, loads (L2 bandwidth) | OK WITH NOTES | 2.02 vs 1.72 cyc/struct in L1D; 57 B/cyc | >= 0.8 load misses/struct; 1 MB >= 10% slower than 64 KB control |
| [ML2_BW_ldst](ML2_BW_ldst/) | Independent loads+stores over 1 MB | PROBLEM | 5.16 vs 5.15 cyc/struct (1 MB vs 64 KB) | >= 80% structs miss; 1 MB >= 10% slower than 64 KB control |
| [ML2_BW_ldst_m1](ML2_BW_ldst_m1/) | 8 parallel LFSRs, loads+stores | OK WITH NOTES | 2.71 vs 1.72 cyc/struct in L1D | >= 80% structs miss; 1 MB >= 10% slower than 64 KB control |
| [ML2_BW_st](ML2_BW_st/) | Independent stores over 1 MB (L2 bandwidth) | PROBLEM | 4.50 cyc/store on 1 MB and on 64 KB alike | >= 80% stores miss; 1 MB >= 10% slower than 64 KB control |
| [ML2_BW_st_m1](ML2_BW_st_m1/) | 8 parallel LFSRs, stores (L2 bandwidth) | OK WITH NOTES | 1.89 vs 1.22 cyc/store in L1D | >= 80% stores miss; 1 MB >= 10% slower than 64 KB control |
| [ML2_m1](ML2_m1/) | Dependent-load walk, 1 MB on real pages | OK | 24.1 cyc/step warm, 90.5% L1D misses | >= 80% of loads miss L1D warm; 20-35 cyc/step; dependent chain |
| [ML2_st](ML2_st/) | Dependent walk with a store per step | OK WITH NOTES | 28.0 cyc/step; 59,327 store misses | >= 80% loads and stores miss L1D; 20-40 cyc/step |
| [MM](MM/) | Linked-list walk meant to miss all caches (6 MB) | PROBLEM | 5.80 cyc/node warm, 0.10 L1D miss/load | dependent chase; >= 0.9 L1D miss/load; >= 240 cyc/node |
| [MM_m1](MM_m1/) | Linked-list walk from DRAM (192 MB, random order) | OK | 386 cyc/node; 0.76 page walks/node | dependent chase; >= 0.9 L1D miss/load; >= 240 cyc/node |
| [MM_st](MM_st/) | Linked-list walk with stores (6 MB) | PROBLEM | 6.34 cyc/node; 65K writebacks, 5 store misses | chase + 1 store/node; >= 0.9 miss/load; >= 240 cyc/node |
| [MM_st_m1](MM_st_m1/) | Linked-list walk with stores from DRAM (192 MB) | OK WITH NOTES | 358 cyc/node; 1.0 store miss/node | chase + 1 store/node; >= 0.9 miss/load; >= 240 cyc/node |
| [STc](STc/) | Consecutive stores to an L1-resident block | OK WITH NOTES | 1.05 cyc/store (taken-branch limit) | 16,384 scalar stores; no warm misses; ~1 cyc/store |
| [STc_m1](STc_m1/) | Consecutive stores, unrolled 8x | OK | 1.98 stores/cycle warm, 0 misses | 16,384 scalar stores; no warm misses; ~2 stores/cycle |
| [STL2](STL2/) | Random stores over an L2-resident array | OK WITH NOTES | 4.17 cyc/store; 0.90 store misses/store | >= 0.8 store misses/store; > 10% slower than L1D control |
| [STL2_m1](STL2_m1/) | 8 parallel LFSRs storing over 1 MB | OK | 1.92 vs 1.11 cyc/store in the L1D control | >= 0.8 store misses/store; > 10% slower than L1D control |
| [STL2b](STL2b/) | Strided stores conflicting in a few L1D sets | OK WITH NOTES | 7.02 cyc/store warm (+-7% spread); 65,537 store misses | >= 0.8 store misses/store; > 10% slower than spread variant |

## New benchmarks

Added in December 2026 (Karu's and Isaac's requests: isolate memory dependence prediction and fill the gaps a simulator needs). They live in new directories and change nothing in the ported suite. Unlike the originals they generate their loop at run time (`jit_a64.h`; shared kernels in `mdp_kernel.h`, `win_kernel.h`, `ex_kernel.h`): the memory dependence tests need code at a fresh random address in every process, so the predictor starts untrained, and the sweeps need loop bodies whose size and instructions are parameters. Each has a `sweep.txt`, and `results/DIR.sweep.md` has the full sweep table. OK criteria were written before the formal sweep, as for the other benchmarks.

| Benchmark | What it tests | Verdict | Key M1 result | OK means |
|---|---|---|---|---|
| [MDP_train](MDP_train/) | How many violations the memory dependence predictor needs to learn a store-load pair | OK | **1 violation**, then 0; a held-back load on the critical path costs 9.3 cyc | 1 store + 1 load/iter; 0 violations without aliasing; >= 1 cold with aliasing |
| [MDP_rate](MDP_rate/) | Does a learned dependence survive executions where the pair does not alias? | OK | Forgotten almost at once: aliasing every 2nd: 0 violations; every 3rd: 50%; every 4th+: 100%; ~27 cyc per isolated violation | violations <= aliasing iterations; every-iteration warm <= 1 |
| [MDP_false](MDP_false/) | Is a never-aliasing load held back behind a store with an unknown address? | OK | No (+0.3 cyc/iter vs 9.6 for a real wait); ~100 cyc lost right after training, then none | load on the critical path (alias +>= 2 cyc); 0 violations |
| [MDP_capacity](MDP_capacity/) | How many store-load pairs the predictor holds | OK | **48-52 pairs**; ~31 cyc per violation | 5 instr/pair; L1D misses <= 1%; N <= 16 warm <= 0.01 viol/pair |
| [MDP_distance](MDP_distance/) | Does it track the store instruction or the distance to it? | OK | The store: 1 violation at any distance 1-64, also when the distance alternates | K stores/iter; >= 1 cold violation; >= 96 cyc/iter |
| [MDP_persist](MDP_persist/) | What erases trained state (process switch, syscalls, sleep, other code)? | OK | Nothing carries to the next process; a 1 ms sleep erases all; syscalls do not | untrained median >= 12; training lowers it; 9 runs |
| [STLF_lat](STLF_lat/) | Store-to-load forwarding latency per width and register file | OK | Integer 4.4-5 cyc (L1D hit 3), FP/SIMD 5, GPR<->FP move 5 each way | add 1.00, chase 3.0; 0 L1D misses warm |
| [STLF_shape](STLF_shape/) | Forwarding for narrower, wider, offset, misaligned and split cases | OK | All forward at ~4.5-5 cyc except a **page crossing: 67 cyc** | 8B/8B matches STLF_lat; 0 L1D misses warm |
| [MLP_chains](MLP_chains/) | Memory-level parallelism: K independent DRAM pointer chases | OK | DRAM 320 cyc, L2 18.4; **>= 16 misses in flight** at 28 chains (limit not reached) | >= 0.95 misses/load; walks <= 1%; K=2 faster than K=1 |
| [WIN_rob](WIN_rob/) | Reorder buffer (two DRAM misses separated by N fillers) | OK WITH NOTES | Nops never fill it (front-end bound); ROB from moves: **~600-640** | ~1 memory latency at small N; 2N+4 instr; 2 misses/iter |
| [WIN_prf](WIN_prf/) | Integer and FP physical registers; move elimination | OK | **Int ~350-380, FP ~400-420** renaming registers; moves eliminated (knee 576-640 = ROB) | same as WIN_rob |
| [WIN_lq](WIN_lq/) | Load queue | OK | **~130** loads | same as WIN_rob |
| [WIN_sq](WIN_sq/) | Store queue | OK | **~105-110** stores | same as WIN_rob |
| [EX_lat](EX_lat/) | Latency of 21 single instructions | OK | add 1, mul 3, sdiv 7, fadd 3, fmul/fma 4, fdiv 10, fsqrt 13, vadd 2 | add 1.00, ldr 3.0 |
| [EX_tput](EX_tput/) | Throughput of the same instructions | OK WITH NOTES | add 5.65/cyc, mul 2, madd 1, div 0.5, FP 3.85, fdiv 1 | <= latency; < 1 cyc for pipelined ops (fails for madd: one unit) |
| [TLB_sweep](TLB_sweep/) | L1 and L2 data TLB sizes and walk cost (16 KB pages) | OK | **L1 dTLB 160-192**, L2 hit +6 cyc; **L2 TLB ~3,072**; walk ~30 cyc | 16 pages at 3.0 cyc, 0 walks; 0 walks up to 256 pages |