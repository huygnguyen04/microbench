# CRf: recursive Fibonacci

**Tests:** loop() sums fib(0) .. fib(17) with a non-inlined, doubly recursive `fib`, giving 6,764 real calls and returns whose depth (at most 17) rises and falls in the Fibonacci tree pattern. It tests call/return and branch prediction on a recursive call tree.

**OK means:** (1) instructions, branches, taken branches and loads/stores match the compiled call tree (6,764 calls); (2) return mispredicts 0 (depth 17 < ~44-entry return stack); (3) mispredicts x 14 cycles < 10% of cycles and < 10 L1D misses per ROI.

**Original description:** Recursive control flow - Fibonacci

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, branch predictor scrubbed before each run; details in [results/CRf.notes.md](../results/CRf.notes.md)):
- Cold: 6.57 cycles/call, 0.028 mispredicts/call (189 per ROI); warm: 6.43 and 0.020 (136 per ROI); 0 return mispredicts, so every miss is conditional.
- Taken-branch throughput (3.24 per call, exact) and the stp/ldp register save/restore chain set the speed, as in CRd; mispredicts take about 4-6% of the time.
- **Verdict: OK.** (was OK WITH NOTES). All three conditions pass; the old note (gcc turns the second recursive call into a loop) is the same on x86 and does not change how the numbers can be used.

**Changes for the M1:** None.
