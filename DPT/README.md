# DPT: data-parallel loop of sin() calls (float array)

**Tests:** `arrA[i] = sin(arrA[i])` over a 1,024-element float array, 4 times, with no dependence between elements. It tests how well independent library calls overlap; because arrA is all-zero .bss, every call takes glibc's tiny-argument fast path for sin(0.0), so in practice it measures call overhead plus sin's argument checks.

**Original description:** Simple Data Parallel Loop -- sin() computation

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, branch predictor not scrubbed; details in [results/DPT.notes.md](../results/DPT.notes.md)):
- Cold: 7.06 cycles/element, 44.0 instructions/element (IPC 6.23); warm: 7.05 cycles/element (IPC 6.25).
- Limited by front-end throughput of the call overhead (44 instructions and 5 taken branches per element); what costs the last ~1.5-2 cycles above those bounds is not determined.
- **Verdict: OK WITH NOTES.** Independent calls overlap as intended, but the all-zero input means the ROI measures call overhead, not the cost of computing a sine.

**Changes for the M1:** None.
- Left unfixed: the all-zero input (uninitialized .bss) sends every sin() call down the 35-instruction fast path; the polynomial code is never reached.
