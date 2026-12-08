# ML2_m1: dependent-load walk over a 1 MB array with real pages (L2 latency)

**Tests:** M1 version of [ML2](../ML2/). The same LFSR walk: each of 65,535 loads picks its address from the previous load's value over a 1 MB array (8x the L1D, well inside L2), so it measures L2 load latency.

**Original description:** L2 resident (depending on LFSR settings) linked list traversal

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, no branch-predictor scrub; details in [results/ML2_m1.notes.md](../results/ML2_m1.notes.md)):
- Cold: 24.18 cycles/iteration (one load), 59,400 L1D load misses per run (90.6%); warm: 24.15 and 59,329 (90.5%).
- The dependent load chain limits the speed: about 8.2 cycles per step with an L1D hit plus about 17.6 cycles per L2 hit; 1-4 L1 dTLB misses per run warm, so the TLB plays no part.
- **Verdict: OK.** With arr written before the ROI, the walk is L2-resident and latency-bound as the original description intends.

**Changes for the M1:**
- main() does `memset(arr, 0, sizeof arr)` before ROI_BEGIN(), so the array gets real pages instead of the Linux shared zero page (ML2: 0 L1D misses warm); loaded values stay 0, so the walk is unchanged.
- The memset also takes the page faults outside the ROI. loop(), the 1 MB size and the 16-bit LFSR are kept.
