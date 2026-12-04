/* M1 version of ML2_BW_st (results/ML2_BW_st_m1.notes.md). Same 1 MB array, same LFSR
 * (taps 16 14 13 11), same store (p4 = LFSR state) and the same 32,768 stores per ROI as
 * the original actually ran. Changes from the original, and why:
 * 1. Eight independent copies of the LFSR, interleaved in one loop iteration. The original's
 *    single LFSR is a serial chain (sbfx, and, eor-with-shift: 4 cycles per step on the M1),
 *    so it issued one store per ~4.5 cycles and never reached L2 bandwidth (4.50 cycles per
 *    store on 1 MB and on a 64 KB L1D-resident window alike). Copy k starts at the state the
 *    original's LFSR reaches after k*4096 steps, so together the eight copies store to
 *    exactly the original's 32,768 structs, each once, eight chains in parallel.
 * 2. arr is written (memset to 0) in main() before ROI_BEGIN(), as in the load and
 *    load/store versions, so its pages exist before the ROI (no write page faults inside it)
 *    and the array starts in L2.
 * 3. The loop counts stores directly. The original incremented count twice per pass, so it
 *    ran ITERS/2 = 32,768 iterations; this version does 4,096 iterations x 8 stores.
 * 4. IDXMASK (default 0xffff, a no-op that gcc folds into the index shift) lets the
 *    L1D-resident control in the notes be built from this same source with
 *    -DIDXMASK=0x0fff (a 64 KB window of arr).
 * ML2_BW_ld_m1 and ML2_BW_ldst_m1 use the same address generation and setup; only the
 * access in ACCESS() differs, as in the originals. */
#include <stdio.h>
#include <stdlib.h>     /* malloc, free, rand */
#include <string.h>     /* memset */

#include "common.h"

#define ASIZE    65536
#define NLFSR        8
#define ACCESSES 32768            /* stores per ROI (what the original ran) */
#define ITERS    (ACCESSES / NLFSR)

#ifndef IDXMASK
#define IDXMASK  0xffffu          /* the whole 1 MB array; the LFSR state never exceeds it */
#endif

typedef struct dude {
  int p1,p2,p3,p4;
} dude;


dude arr[ASIZE];

/* taps: 16 14 13 11; feedback polynomial: x^16 + x^14 + x^13 + x^11 + 1 (as the original) */
#define LFSR_STEP(l) ((l) = ((l) >> 1) ^ (-((l) & 1u) & 0xB400u))
#define ACCESS(l) do { LFSR_STEP(l); unsigned i_ = (l) & IDXMASK; \
                       arr[i_].p4 = (l); } while (0)

__attribute__ ((noinline))
int loop(int zero) {
  int t = 0;
  /* state of the original LFSR (seed 0xACE1) after 0, 4096, ..., 28672 steps */
  unsigned l0 = 0xACE1u, l1 = 0xB6B4u, l2 = 0xB9BCu, l3 = 0x666Cu,
           l4 = 0x10ABu, l5 = 0x9141u, l6 = 0x9B29u, l7 = 0x6488u;
  for (int count = 0; count < ITERS; count++) {
      ACCESS(l0); ACCESS(l1); ACCESS(l2); ACCESS(l3);
      ACCESS(l4); ACCESS(l5); ACCESS(l6); ACCESS(l7);
  }
  return t;
}


int main(int argc, char* argv[]) {
   argc&=10000;
   memset(arr, 0, sizeof arr);    /* real pages, in L2, before the ROI */
   ROI_BEGIN();
   int t=loop(argc);
   ROI_END();
   volatile int a = t;
}
