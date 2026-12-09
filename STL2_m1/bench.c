/* M1 version of STL2: random stores over an L2-resident array, issued fast enough that the
 * store misses, not the LFSR, limit the loop (results/STL2_m1.notes.md). Same 1 MB array, same
 * LFSR (taps 16 14 13 11), same store (p1 = LFSR state), and the same 4,096 structs, each
 * stored once, as the original. Changes from the original, and why:
 * 1. Eight independent copies of the LFSR, interleaved in one loop pass (as in ML2_BW_st_m1).
 *    The original's single LFSR is a serial chain of about 4 cycles per step on the M1, which
 *    hid its one L2 store miss per step completely (4.16 cycles per store on 1 MB, 4.15 with
 *    the stores kept in a 64 KB L1D-resident window). Copy k starts at the state the
 *    original's LFSR reaches after k*512 steps, so together the eight copies store to exactly
 *    the original's 4,096 structs, eight chains in parallel. The loop runs 512 passes x 8.
 * 2. arr is written (memset to 0) in main() before ROI_BEGIN(), so its pages exist before the
 *    ROI (the original took 63 write page faults inside the cold ROI) and it starts in L2.
 * 3. IDXMASK (default 0xffff, a no-op that gcc folds into the index shift) builds the
 *    L1D-resident control in the notes from this same source (-DIDXMASK=0x0fff: a 64 KB
 *    window of arr). */
#include <stdio.h>
#include <stdlib.h>     /* malloc, free, rand */
#include <string.h>     /* memset */

#include "common.h"

#define ASIZE   65536
#define NLFSR       8
#define STORES   4096            /* stores per ROI, as the original */
#define ITERS   (STORES / NLFSR)

#ifndef IDXMASK
#define IDXMASK 0xffffu          /* the whole 1 MB array; the LFSR state never exceeds it */
#endif

typedef struct dude {
  int p1,p2,p3,p4;
} dude;


dude arr[ASIZE];

/* taps: 16 14 13 11; feedback polynomial: x^16 + x^14 + x^13 + x^11 + 1 (as the original) */
#define LFSR_STEP(l) ((l) = ((l) >> 1) ^ (-((l) & 1u) & 0xB400u))
#define STORE(l) do { LFSR_STEP(l); arr[(l) & IDXMASK].p1 = (l); } while (0)

__attribute__ ((noinline))
int loop(int zero) {
  /* state of the original LFSR (seed 0xACE1) after 0, 512, ..., 3584 steps */
  unsigned l0 = 0xACE1u, l1 = 0x3CC2u, l2 = 0xF1BCu, l3 = 0x14E6u,
           l4 = 0xCB5Fu, l5 = 0xF007u, l6 = 0x98FCu, l7 = 0xEFA8u;
  for (int count = 0; count < ITERS; count++) {
      STORE(l0); STORE(l1); STORE(l2); STORE(l3);
      STORE(l4); STORE(l5); STORE(l6); STORE(l7);
  }
  return arr[zero].p1;
}


int main(int argc, char* argv[]) {
   argc&=10000;
   memset(arr, 0, sizeof arr);    /* real pages, in L2, before the ROI */
   ROI_BEGIN();
   int t=loop(argc);
   ROI_END();
   volatile int a = t;
}
