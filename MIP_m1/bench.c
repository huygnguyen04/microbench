/* M1 version of MIP ("Large Instruction Region -- Instruction cache Misses").
 *
 * What changed from the original MIP, and why:
 * - Size: the original region is 1,375 groups of 8 instructions = 44 KB, written to exceed a
 *   32 KB x86 L1I. It fits in the M1's 192 KB L1I, so it never misses there. Here the region is
 *   GROUPS = 16,384 groups of 8 instructions = 512 KB (2.7x the L1I, still far under the 12 MB
 *   L2), so each of the ITERS = 4 passes evicts the code the next pass needs.
 * - Work per group: the original group is one serial chain through t with an sdiv (about
 *   18 cycles per 8 instructions, IPC 0.44), so the back-end needs a new 128-byte line only
 *   every ~72 cycles and hides any L1I miss. Here each group is 8 one-cycle integer ops
 *   (add/eor) spread over 8 variables that form a ring (t0 += t1, t1 ^= t2, ..., t7 ^= t0), so
 *   the dependence chain allows about 7 instructions per cycle and the back-end wants a new
 *   line every ~5 cycles: instruction fetch, not execution, is the limit, and misses show in
 *   cycles. Mixing add and eor keeps gcc from folding repeated operations.
 * - Generation: the region is produced by preprocessor repetition (REP*) of one group instead
 *   of 11,000 hand-written lines. -O1 (the Makefile's OPT) does not unroll, re-roll or schedule,
 *   so the code is the groups in source order (checked in results/MIP_m1.loop.s).
 * - The 8 start values come from `zero` through an empty asm, so gcc cannot know them or
 *   relate them to each other and fold the first groups.
 * - main() reads one byte per 4 KB of loop()'s code before ROI_BEGIN(), so the 32 code pages
 *   are mapped before the ROI and the cold run takes no page faults in it (in the first build,
 *   without this, cold counted 7 more instructions than warm: one per 64 KB fault-around window
 *   first fetched inside the ROI).
 * Otherwise main() is unchanged; loop() is still noinline and called between ROI_BEGIN() and
 * ROI_END().
 */
#include <stdio.h>
#include "common.h"

#define ASIZE 2048
#define STEP   128
#define ITERS    4

/* One group: 8 one-cycle ops on a ring of 8 variables (8 instructions, 32 bytes). */
#define G  t0 += t1; t1 ^= t2; t2 += t3; t3 ^= t4; \
           t4 += t5; t5 ^= t6; t6 += t7; t7 ^= t0;

#define REP2(x)     x x
#define REP4(x)     REP2(REP2(x))
#define REP16(x)    REP4(REP4(x))
#define REP256(x)   REP16(REP16(x))
#define REP4096(x)  REP16(REP256(x))
#define REP16384(x) REP4(REP4096(x))

#define GROUPS 16384
#define REGION REP16384(G)   /* GROUPS copies of G */

__attribute__ ((noinline))
int loop(int zero) {
  int t0 = zero, t1 = zero + 1, t2 = zero + 2, t3 = zero + 3,
      t4 = zero + 4, t5 = zero + 5, t6 = zero + 6, t7 = zero + 7, iter;
  __asm__("" : "+r"(t0), "+r"(t1), "+r"(t2), "+r"(t3),
               "+r"(t4), "+r"(t5), "+r"(t6), "+r"(t7));
  for(iter=0; iter < ITERS; ++iter) {
    REGION
  }
  return t0 ^ t1 ^ t2 ^ t3 ^ t4 ^ t5 ^ t6 ^ t7;
}

int main(int argc, char* argv[]) {
   argc&=10000;
   /* Setup, not counted: read one byte of every 4 KB of loop()'s code so all its pages are
      mapped before the ROI. Otherwise the cold run takes instruction-fetch page faults inside
      the ROI (each adds a counted instruction, so cold and warm counts differ). */
   volatile int touch = 0;
   for (long o = 0; o < GROUPS * 32L + 4096; o += 4096)
     touch += ((volatile const char *)loop)[o];
   ROI_BEGIN();
   int t=loop(argc);
   ROI_END();
   volatile int a = t;
}
