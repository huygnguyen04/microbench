# EM5_m1: one serial chain of five integer multiplies per iteration

**Tests:** M1 version of [EM5](../EM5/). Each iteration does five multiplies in which every one reads the result of the one before (t1*=t5; t2*=t1; t3*=t2; t4*=t3; t5*=t4), so the five form one serial chain per iteration and the next iteration's chain waits for the last one. It stresses integer multiply latency.

**OK means:** loop() in the ROI does 5 `mul` per iteration, each reading the previous one's result; cycles/iteration = 5 x `mul` latency (15) +-5%; <= 0.01 mispredicts/iteration, 0 L1D misses.

**Original description:** Integer Execution -- Length 5 Dependency Chain each loop (with multiplies)

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs, branch predictor scrubbed before each run; details in [results/EM5_m1.notes.md](../results/EM5_m1.notes.md)):
- Cold: 15.01 cycles/iteration, IPC 0.53; warm: 15.01 and 0.53 (4,096 iterations; taken_branches 4,101: nothing but the loop). The original EM5 measured 3.76.
- Limited by the `mul` latency along the chain: exactly 5 x 3 cycles per iteration; the same with start values that collapse to 0, so the latency does not depend on the operands.
- **Verdict: OK.** All three conditions pass cold and warm: it is the length-5 dependent multiply chain per iteration that the description names.

**Changes for the M1:**
- The ring of multiplies runs the other way (t1*=t5 ... t5*=t4 instead of t1*=t2 ... t5*=t1), so each multiply reads the value just produced: a real 5-multiply chain per iteration instead of a recurrence spread over 4 iterations.
- t5 starts at 5 instead of 2, so all five values stay odd and never collapse to 0; loop count (4,096), number of multiplies and build flags unchanged.
