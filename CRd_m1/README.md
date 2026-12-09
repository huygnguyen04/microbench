# CRd_m1: recursion 1000 deep

**Tests:** M1 version of [CRd](../CRd/). A non-inlined recursive function `rec(i) = rec(i-1) + rec(i/8)` is called for i = 0, 25, ..., 1000, giving 3.2 million real calls and returns, nested up to 1000 deep, so most returns happen far deeper than the return address stack. It tests call/return handling and whether depth beyond the return stack costs anything.

**OK means:** (1) instructions, branches, taken branches and loads/stores match the compiled call tree; (2) the recursion is 1000 frames deep; (3) return mispredicts > 0 (depth beyond the ~44-entry return stack exercised).

**Original description:** Recursive Control Flow -- 1000 Deep

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, branch predictor scrubbed before each run; details in [results/CRd_m1.notes.md](../results/CRd_m1.notes.md)):
- Cold: 7.41 cycles/call, 0.165 mispredicts/call (470,100 return mispredicts per ROI, 14.7% of returns); warm: 7.41 and 0.165. The same code kept within 40 frames: 5.49 cycles/call, 0 return mispredicts.
- Depth beyond the return stack costs about 14 cycles per mispredicted return, 26% of the time. A depth sweep puts the stack at about 44-45 entries; the counts fit a stack that loses its contents on overflow (inferred), which also explains CRd's 13,649.
- **Verdict: OK.** All three conditions pass: the recursion is 1000 deep with CRd's per-call code and call count, and the return-mispredict counter shows the cost of the depth directly.

**Changes for the M1:**
- loop() calls rec(i) for i = 0, 25, ..., 1000 (41 calls) instead of 0, 8, ..., 152, and the second recursive call is rec(i>>3) instead of rec(i/2), so the recursion is 1000 deep while the call count stays about the original's (3.20 M vs 3.07 M; with i/2 it would be 1.3e11), with the same per-call code shape.
- main() touches 64 KB of stack before the ROI, so the ~32 KB of frames never page-fault in it; TOP/STEP/REPS macros build the shallow control (depth <= 40) from the same source.
