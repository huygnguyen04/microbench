# CRd: deep recursion

**Tests:** A non-inlined recursive function `rec(i) = rec(i-1) + rec(i/2)` is called for i = 0, 8, ..., 152, giving 3.07 million real calls and returns, nested up to 152 deep. It tests call/return handling, including recursion deeper than the return address stack.

**OK means:** (1) instructions, branches, taken branches and loads/stores match the compiled call tree; (2) the recursion is 1000 frames deep; (3) return mispredicts > 0 (depth beyond the ~44-entry return stack exercised).

**Original description:** Recursive Control Flow -- 1000 Deep

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, branch predictor scrubbed before each run; details in [results/CRd.notes.md](../results/CRd.notes.md)):
- Cold: 6.71 cycles/call, 0.035 mispredicts/call (108,507 per ROI, of which 13,649 return mispredicts); warm: 6.71 and 0.035 (108,270).
- Taken-branch throughput (4.60 per call, exact) and the stp/ldp register save/restore chain set the speed; mispredicts add about 0.5 cycles per call. Depth beyond the ~44-entry return stack does cost return mispredicts (0.44% of returns), contrary to the old notes.
- **Verdict: OK WITH NOTES.** (1) and (3) pass, (2) fails: the recursion is 152 deep, not 1000; read as "far deeper than the return stack" it passes, but its return-stack cost is small. Use [CRd_m1](../CRd_m1/) for recursion 1000 deep.

**Changes for the M1:**
- None.
- M1 version: [CRd_m1](../CRd_m1/) recurses 1000 deep with the same per-call code and about the same call count.
