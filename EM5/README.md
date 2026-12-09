# EM5: five linked integer multiply chains

**Tests:** Each iteration does five multiplies that feed each other in a ring (t1*=t2 ... t5*=t1). It stresses integer multiply latency; the longest recurrence is 5 multiplies over 4 iterations, so the expected speed is 3.75 cycles per iteration, not 15.

**OK means:** loop() in the ROI does 5 `mul` per iteration forming one length-5 dependence chain; cycles/iteration = that chain's latency +-5% (15 if serial, 3.75 for the ring as coded); <= 0.01 mispredicts/iteration, 0 L1D misses.

**Original description:** Integer Execution -- Length 5 Dependency Chain each loop (with multiplies)

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, branch predictor scrubbed before each run; details in [results/EM5.notes.md](../results/EM5.notes.md)):
- Cold: 3.76 cycles/iteration, IPC 2.13; warm: 3.77 and 2.12 (4,096 iterations; 1 mispredict cold, 9 warm, all conditional: 0 return mispredicts).
- Limited by the multiply latency recurrence (5 multiplies x 3 cycles over 4 iterations), not by multiplier throughput (2.5 cycles/iteration).
- **Verdict: OK WITH NOTES.** It runs exactly at the 3.75 cycles/iteration of the ring as coded, but that ring spans 4 iterations, so it is not the 15-cycle serial chain per iteration the description's wording suggests. Use [EM5_m1](../EM5_m1/) for a serial chain of five dependent multiplies per iteration.

**Changes for the M1:** None.
- [EM5_m1](../EM5_m1/) is the M1 version: the ring runs the other way (t1*=t5 ... t5*=t4), so the five multiplies form one serial chain per iteration (15.01 cycles/iteration).
