# Branch predictor state across runs on the M1, and the scrub method

Question: CCh measured warm first and cold second gave cold 21,678 mispredicts, below warm 28,466, and mispredicts fell from run to run. Is the Firestorm branch predictor keeping state between processes, and how do we get cold and warm numbers that do not depend on what ran before, without changing the benchmark?

Setup for every number here: branch mispredicts (0xcb), user mode only, CPU 7 at 2.988 GHz, each run a fresh process pinned with `taskset -c 7`, each sequence under the lab lock. CCh retired 1,113,886 instructions and 262,168 branches in every run with or without the scrub (7 of about 1,100 post-scrub runs retired one more, most likely an interrupt in the ROI). Raw data: `experiments/data/`; scripts: `experiments/tools/`.

## Findings

1. **The predictor keeps what it learned across processes, indexed by virtual address with no process tag.** After 10 CCh runs, a new CCh process has 26.6K mispredicts; after a scrub, 41.7K. CCh with other random data (same code, same addresses) has 51.4K after CCh training against 42.9K fresh: CCh's learned outcomes are wrong for it. Moving the code removes most of the transfer (image moved by 0x11040: 45.5K vs 41.8K fresh; by 0x10000000: 38.1K vs 41.9K). The benchmarks are static and non-PIE, so `loop()` is at 0x400c20 in every one of them and they all share predictor entries.
2. **Idle does not reset it, and it is per core.** A trained CCh stays trained after 1, 10 and 60 s of sleep (28.0K, 27.6K, 27.2K), although CPU 7 powers down between runs. Training on CPU 7 does not help a run on CPU 6 (44.2K), and runs on CPU 6 do not disturb CPU 7 (28.7K).
3. **Only large unrelated programs on CPU 7 erase it.** One `python3 -c pass` left 47.7K afterwards, one `find /usr/lib` 42.4K; CCa, ED1, CCm and CS1 runs in between leave CCh's state alone (29.5K-31K).
4. **A hidden global "learning mode" causes most of the spread.** After the same random scrub, CCh comes out either at about 41K (it learns its 16K-long pattern within the run) or at 54-57K (it learns almost nothing). The mode persists across runs (50 consecutive runs stayed slow), and a random-only scrub of any length leaves it random. The mechanism is an inference (it fits a TAGE-style allocation or "trust new entries" control); it is not documented.
5. **The original anomaly is cross-run learning.** The cold block ran after ten warm runs and kept learning. Without a scrub, warm and cold differ by less than 1K.
6. **Warm-up passes, with a scrub before every run** (CCh medians):

   | Warm-up passes | 0 | 1 | 2 | 4 | 8 | 16 |
   |---|---|---|---|---|---|---|
   | Mispredicts | 41.6K | 32.4K | 30.7K | 30.2K | 29.5K | 29.5K |

   Steady state at about 4 passes (within 2% of 8 and 16). Without a scrub there is no steady state: every block keeps falling (26.8K to 24.2K).
7. **Other benchmarks.** CRm is affected more than CCh: 83 mispredicts after its own runs, 138-1,469 after other code, trending down; with the scrub 1,226-1,288 in every condition. For CS1, CCa and CCm the effect is tens of mispredicts.

## Method (now the default in run_m1.sh)

Run `bp_scrub` pinned to the measuring CPU right before every counted run, for both counter groups, cold and warm. Its code region is 1 MB of generated straight-line code (131,072 conditional branches on xorshift bits, plus indirect calls and returns) placed at 0x400310-0x50c320, covering every benchmark's text. One cycle is 32 random passes (overwrite what was learned) then 8 training passes on one fixed 16K-outcome pattern (sets the learning mode to "fast"); it runs 4 cycles: 17.3M branches, about 41-45 ms. The seed is fixed, so every scrub is identical.

Sizing: the defaults are the only robust setting found. Random-only scrubs are bimodal (41K or 55K). One cycle of 32 random passes plus training evicts too little. 16, 64, 256 or 512 random passes per cycle are bimodal (41K or 49K). 128 random passes in one cycle are usually good but with outliers up to 50K. 32 random passes with 3, 4 or 6 cycles are robust; the 4-cycle default over 49 runs gave median 41,715, range 41,181-42,486, with per-condition medians within 0.6K. Why 32 works is not known. **Re-run the validation (`experiments/tools/val.sh`) before changing any parameter.**

Alternatives tried: rotating cores 4-7 spreads the dependence over four histories (and breaks the CPU 7 rule); discarding first runs does not work (runs keep falling for 50+ runs); sleeping has no effect; "first run after a scrub" is this method.

Cost: about 45 ms per counted run; run_m1.sh with 5 reps x 2 groups goes from 0.37 s to 0.84 s; building bp_scrub takes about 1.8 s, paid on every measure_on_m1.sh call (fresh folder).

Limits: this is a fixed reference state, not an empty predictor (there is no user-level flush). The scrub also evicts L1I and part of L1D: CCh cold L1D load misses go from 6-13 to about 70, and cold cycles include that; warm runs still show 0. JSON files without `"scrub": true` are not comparable for cold mispredicts and cycles. The first run after a condition is about 0.7% high on average. Tested on one machine and kernel, CCh in depth plus CRm, CS1, CCa, CCm.

## Validation (CCh; medians, with min-max where shown, of 5 runs; "V1 / V2" = forward / reverse order of conditions)

| Before the measurement | Cold, no scrub | **Cold, scrub** | Warm (1 pass), no scrub | **Warm, scrub** |
|---|---|---|---|---|
| A: 10 warm runs | 27,488 / 25,164 | **41,418 (41,205-42,087) / 41,580** | 26,812 / 25,693 | **31,910 / 31,921** |
| B: 10 cold runs | 26,031 / 24,732 | **41,682 / 41,432** | 25,395 / 25,821 | **32,466 / 32,356** |
| C: CCh with other data x10 | 29,123 / 30,404 | **41,595 / 41,662** | 28,839 / 30,831 | **31,925 / 32,598** |
| D: 60 s idle | 22,376 (21,950-24,286) | **41,701 (41,465-42,714)** | 26,847 | **32,075** |
| E: 67M random branches | 33,140 (31,125-44,447) / 34,624 | **41,275 / 41,493** | 33,978 / 30,852 | **32,101 / 32,091** |
| F: CS1, CRm, CCa x5 each | 23,169 / 20,053 | **41,626 / 41,842** | 20,334 / 22,733 | **31,870 / 31,867** |
| All | medians 20.1K-34.6K, runs 19.9K-45.7K | **medians 41,275-41,842, runs 40,660-42,714** | medians 20.3K-34.0K | **medians 31,867-32,598, runs 31,109-32,977** |

Trend within a measurement: without the scrub, all 11 cold and all 11 warm blocks fell strictly from run to run (first run on average +3.4K above the block median). With the scrub, the mean deviation of runs 1-5 from the block median is +300, +66, -118, +8, -87 (cold) and +155, -78, -74, +8, -145 (warm): no trend. The end-to-end test of the patched run_m1.sh gave 41,492 / 41,678 cold and 31,976 / 31,936 warm.
