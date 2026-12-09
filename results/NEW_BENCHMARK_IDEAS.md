# Microbenchmarks we are missing (answer to Karu's question, 2026-12-09)

Question asked: "Can you think of any other microbenchmarks that might make sense... in particular, isolating memory dependence prediction could be interesting... what else might I be missing here?"

This list comes from what the current 65 directories cover, what porting them taught us about the M1, and Isaac's pointer, Zhen et al., "Benchmarking for Single Feature Attribution with Microarchitecture Cliffs" (arXiv 2602.11580, 2026). That paper calibrates gem5 against the XiangShan RTL with one-feature benchmarks. Its main idea is useful here: sweep one resource until performance hits an inflection point (a "cliff"), and read the size or latency off the knee. **Update 2026-12-09:** 16 of them are now built and measured (marked **built** below; results in each directory's README and results/DIR.sweep.md): MDP_train, MDP_rate, MDP_capacity, MDP_distance, MDP_false, MDP_persist, STLF_lat, STLF_shape, MLP_chains, WIN_rob, WIN_prf (WIN_prf_int/fp), WIN_lq, WIN_sq, EX_lat, EX_tput, TLB_sweep. The others are still proposals.

## What the suite already covers, and what it does not

Covered: conditional branch prediction (CC*), return stack (CRd/CRf; CRd_m1 found about 44-45 entries, with the stack apparently discarded on overflow), indirect branches through switch jump tables (CS1/CS3), integer and FP latency and throughput for a few operations (ED1, EF, EI, EM*), L1D/L2/DRAM latency (MD, ML2, MM), L2 bandwidth (ML2_BW_*), L1D conflicts (MC, MCS), L1I misses (MIP), stores (ST*), and one memory-dependence test (M_Dyn).

Not covered: memory dependence prediction itself, store-to-load forwarding cases, the sizes of the out-of-order window (ROB, load and store queues, scheduler, register files), memory-level parallelism, prefetchers, TLB reach, the front end beyond the return stack (BTB, history length, fetch/decode width), and several execution details (move elimination, fusion, other latencies).

## 1. Memory dependence prediction (Karu's suggestion): a family of six

What we already know about the M1:
- It speculates loads past older stores whose address is unknown.
- It records the violations it causes (`mem_order_violations`, event 0xc4, validated).
- ~~It keeps that state across processes~~ **Corrected by MDP_persist:** trained state does not survive into the next process (fixed code address untrained: 16 of 16 pairs violate, as with fresh code), and any sleep of 1 ms or more erases it. The earlier observation (results/COUNTERS.md: about 2,048 violations in the first run of a new code layout, 0 in later runs) came from different code and is not reproduced by this test; the difference is not explained.
- In M_Dyn_m1, changing aliasing cost nothing measurable (4.68 vs 4.66 cycles per iteration). So the effects only show if the test puts them on the critical path.

| Proposed directory | What it does | What it measures |
|---|---|---|
| MDP_train (**built**) | One static store-load pair. The store's address comes from a long dependent chain, so it is late. The load reads the same address every time. Counted per pass from a fresh code layout. | How many violations it takes before the load waits. The violation penalty (cycles per violation). The steady-state cost of waiting. |
| MDP_rate (**built**) | The same pair, but it aliases with probability p = 0, 0.1%, 1%, 10%, 50%, 100% (seeded), or every k-th iteration. | The predictor's policy: does one violation make the pair wait forever, or does it decay? Is there a confidence counter? |
| MDP_capacity (**built**) | N distinct static store-load pairs, each aliasing (generated code, N = 4 ... 4096). | Violations per pass against N; the knee gives the size of the predictor table (as for store sets). |
| MDP_distance (**built**) | The load aliases the store K stores back (K = 1 ... 64), with other stores between them. | Whether the predictor names a specific store or a store distance, and how far back it can reach. |
| MDP_false (**built**) | The store address is late but never aliases; the load is on the critical path. | Whether the M1 ever waits when it shouldn't (false dependences), and what that costs. |
| MDP_persist (**built**) | Train a pair, run X unrelated code (or sleep T), then run the pair again. | How long the trained state survives. This also tells us how to reset it before cold runs, the same way bp_scrub resets the branch predictor; repeatability needs that. |

Store-to-load forwarding (none of the current benchmarks put it on the critical path):

| Proposed directory | What it does | What it measures |
|---|---|---|
| STLF_lat (**built**) | A store, then a dependent load of the same address, inside a dependency chain. | Forwarding latency compared with an L1D hit (about 4 cycles). |
| STLF_shape (**built**) | 8-byte store then 4-byte load at offset 0 and 4; two 4-byte stores then one 8-byte load; loads that cross a line or page; FP/SIMD widths. | Which cases forward and which ones stall, with the stall cost. |

## 2. Size of the out-of-order window (the Cliffs paper's capacity tests)

Method: start one long-latency operation (a load that misses to DRAM, or an sdiv chain), then N independent filler instructions of one kind, then a second long-latency operation. Sweep N. While N fits, the two misses overlap; past the knee, they serialize.

| Proposed directory | Filler | Gives |
|---|---|---|
| WIN_rob (**built**) | nops or independent adds | ROB size |
| WIN_lq / WIN_sq (**built**) | independent loads / stores (L1D hits) | load queue / store queue size |
| WIN_prf_int / WIN_prf_fp (**built** as WIN_prf) | instructions that write a fresh integer / FP register | physical register file size, minus the architectural registers |
| WIN_sched | instructions that depend on the long-latency result, by port class | scheduler (reservation station) size per cluster |

## 3. Memory-level parallelism and prefetchers

| Proposed directory | What it does | Gives |
|---|---|---|
| MLP_chains (**built**) | K independent pointer chases over a DRAM-resident random list (MM_m1's layout), K = 1 ... 32 | Outstanding L1D/L2 misses (MSHRs): cycles per node fall as 1/K until the knee |
| PF_stride | Loads at a constant stride S (64 B ... 16 KB) over a large array, 1 to 16 streams | Which strides and how many streams the prefetchers follow; whether they cross 16 KB pages. MM showed a 192-byte stride being prefetched. |
| PF_l1i | Straight-line code walked in sequence vs in random 128 B blocks | The instruction prefetcher. Counter 0xdb shows sequential code misses almost never (MIP_m1). |

## 4. TLB reach and page walks

| Proposed directory | What it does | Gives |
|---|---|---|
| TLB_sweep (**built**) | One load per 16 KB page over P pages (P = 16 ... 16,384), pointer-chased so the misses are serialized | L1 dTLB (~160 entries?) and L2 TLB (~3,000?) reach, and the walk latency (0x08 counts the walks) |
| ITLB_sweep | One branch per code page over P pages | Instruction TLB reach (0xd4 validated) |

## 5. Front end

| Proposed directory | What it does | Gives |
|---|---|---|
| FE_btb | N always-taken branches spread over a footprint F | BTB capacity and organization (knee in cycles per branch) |
| FE_hist | Two correlated branches with k unrelated branches between them (the Cliffs paper's path-history test) | Branch history length |
| FE_taken | 1 to 8 instructions between taken branches | Taken branches per cycle. STc showed 1 per cycle for a short loop; does a bigger body change that? |
| FE_width | Long blocks of nops / movs / independent adds | Fetch, decode and rename width; whether movs are eliminated |
| FE_indirect | One indirect branch with T targets in random vs repeating order (T = 2 ... 256) | Indirect predictor capacity. CS1 showed a 10-target pattern learned within a pass. |

## 6. Execution details

| Proposed directory | What it does | Gives |
|---|---|---|
| EX_lat (**built**) | Dependent chains for each common operation (add, mul, madd, sdiv/udiv by width, fadd, fmul, fmadd, fdiv, fsqrt, int<->fp conversion, a few SIMD ops) | The latency table a simulator needs. Today we have only sdiv, mul and fmul. |
| EX_tput (**built**) | The same operations, independent, unrolled past the taken-branch limit | Throughput per operation, i.e. ports per class. EI_m1 showed 6 integer ALUs. |
| EX_idiom | Zero idioms (eor x,x,x), mov elimination, cmp+b.cond fusion, ldp/stp | Which of these are free |
| EX_bank | Pairs of loads to the same or different 8-byte words of one line | L1D bank conflicts (in the Cliffs paper's XiangShan they explained an L2 bandwidth drop) |
| EX_barrier | dmb, ldar/stlr, ldxr/stxr, ldadd in a loop | Cost of ordering and atomics |

## Suggested order

1. **MDP_train, MDP_rate, MDP_persist.** They isolate the memory dependence predictor, which nothing measures yet. MDP_persist is also needed for repeatability.
2. **MLP_chains, WIN_rob, WIN_lq/WIN_sq.** Window and miss-parallelism sizes are the most important simulator parameters we don't yet have.
3. **TLB_sweep, PF_stride.** They explain the MM/MM_m1 results.
4. **FE_btb, FE_hist, EX_lat/EX_tput.** These complete the parameter table.

Every new benchmark should follow the same rules as the `_m1` versions: write the arrays before the ROI, set a narrow OK criterion before measuring (results/REPEATABILITY.md and each README's "OK means" line), and for capacity tests report the whole sweep, not one point, so that the knee is the result.
