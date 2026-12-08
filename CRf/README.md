# CRf: recursive Fibonacci

**Tests:** loop() sums fib(0) .. fib(17) with a non-inlined, doubly recursive `fib`, giving 6,764 real calls and returns whose depth (at most 17) rises and falls in the Fibonacci tree pattern. It tests call/return and branch prediction on a recursive call tree.

**Original description:** Recursive control flow - Fibonacci

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, branch predictor scrubbed before each run; details in [results/CRf.notes.md](../results/CRf.notes.md)):
- Cold: 6.58 cycles/call, 0.029 mispredicts/call (194 per ROI); warm: 6.43 and 0.020 (135 per ROI).
- Taken-branch throughput (about 3.2 per call) and the stp/ldp register save/restore chain set the speed, as in CRd; mispredicts take about 4% of the time.
- **Verdict: OK WITH NOTES.** The recursion runs exactly as compiled (6,764 calls, depth 17) and predicts well; gcc turns the second recursive call into a loop (also on x86).

**Changes for the M1:** None.
