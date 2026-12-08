# DPTd: data-parallel loop of sin() calls (double array)

**Tests:** `arrA[i] = sin(arrA[i])` over a 128-element double array, 16 times, with no dependence between elements (the double-precision sibling of [DPT](../DPT/)). It tests how well independent library calls overlap; because arrA is all-zero .bss, every call takes glibc's tiny-argument fast path for sin(0.0), so in practice it measures call overhead plus sin's argument checks.

**Original description:** Simple Data Parallel Loop -- double sin() computation

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, branch predictor scrubbed before each run; details in [results/DPTd.notes.md](../results/DPTd.notes.md)):
- Cold: 7.31 cycles/element, 41.1 instructions/element (IPC 5.62), 34 mispredicts per ROI; warm: 7.20 cycles/element (IPC 5.71), 19 mispredicts.
- Limited by the call overhead (taken branches or sin's prologue rather than instruction count), plus one mispredicted exit per each of the 16 short inner passes.
- **Verdict: OK WITH NOTES.** Independent calls overlap as intended, but the all-zero input means the ROI measures call overhead, not the cost of computing a sine.

**Changes for the M1:** None.
- Left unfixed: the all-zero input (uninitialized .bss) sends every sin() call down the 35-instruction fast path; the polynomial code is never reached.
