# EM5: five linked integer multiply chains

**Tests:** Each iteration does five multiplies that feed each other in a ring (t1*=t2 ... t5*=t1). It stresses integer multiply latency; the longest recurrence is 5 multiplies over 4 iterations, so the expected speed is 3.75 cycles per iteration, not 15.

**Original description:** Integer Execution -- Length 5 Dependency Chain each loop (with multiplies)

**Result on the M1** (Apple M1 Firestorm core, CPU 7, medians of 5 runs; details in [results/EM5.notes.md](../results/EM5.notes.md)):
- Cold: 3.76 cycles/iteration, IPC 2.13; warm: 3.76 and 2.13 (4,096 iterations).
- Limited by the multiply latency recurrence (5 multiplies x 3 cycles over 4 iterations), not by multiplier throughput (2.5 cycles/iteration).
- **Verdict: OK WITH NOTES.** It runs exactly at the 3.75 cycles/iteration predicted from the 3-cycle `mul` latency, but the code does not form the 15-cycle serial chain per iteration that the original description suggests.

**Changes for the M1:** None.
