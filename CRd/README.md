# CRd: deep recursion

**Tests:** A non-inlined recursive function `rec(i) = rec(i-1) + rec(i/2)` is called for i = 0, 8, ..., 152, giving 3.07 million real calls and returns, nested up to 152 deep. It tests call/return handling, including recursion deeper than the return address stack.

**Original description:** Recursive Control Flow -- 1000 Deep

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, no predictor scrub; details in [results/CRd.notes.md](../results/CRd.notes.md)):
- Cold: 6.72 cycles/call, 0.036 mispredicts/call (110,730 per ROI); warm: 6.72 and 0.036 (111,559 per ROI).
- Taken-branch throughput (about 4.6 per call) and the stp/ldp register save/restore chain set the speed; mispredicts add only about 0.5 cycles per call. All recursive returns go to the same address, so depth beyond the 50-entry return address stack causes no misses.
- **Verdict: OK WITH NOTES.** The recursion runs exactly as compiled (3.07 M calls), but it is 152 deep, not 1000, and gcc turns the second recursive call into a loop (also on x86).

**Changes for the M1:** None.
