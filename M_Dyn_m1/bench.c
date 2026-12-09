/* M1 version of M_Dyn: the same changing store-to-load dependences, without L1D set
 * conflicts (results/M_Dyn_m1.notes.md). Same two LFSRs (seeds 0xACE1, 0x0143), same 32 slots,
 * same 4,096 iterations of one load (slot lfsr&31) and one store (slot lfsr2&31), so the
 * same dependence pattern. Changes from the original, and why:
 * 1. AMULT 65536 -> 32: the slots are 128 bytes (one L1D line) apart instead of 256 KB.
 *    256 KB is a multiple of the 16 KB L1D way size, so all 32 slots fell in one 8-way set,
 *    and the original's cycles (17.6 per iteration) measured that conflict (0.78 load misses
 *    per iteration), not the dependences. Now the 32 slots are 32 consecutive lines in 32
 *    different sets (arrays aligned to a line), and every access hits L1D.
 * 2. arr1 and arr2 are written (memset) in main() before ROI_BEGIN(): real pages, no page
 *    faults inside the ROI, and no slot read from the shared zero page.
 * 3. STARR (default arr1, as the original) selects the array the store goes to; building with
 *    -DSTARR=arr2 gives the no-aliasing control in the notes (same code, the loads never
 *    depend on a store). */
#include <stdio.h>
#include <stdlib.h>     /* malloc, free, rand */
#include <string.h>     /* memset */

#include "common.h"

#define AMULT    32
#define ASIZE    32
#define AMASK (ASIZE-1)
#define ITERS  4096

#ifndef STARR
#define STARR arr1
#endif

int arr1[ASIZE*AMULT] __attribute__ ((aligned (128)));
int arr2[ASIZE*AMULT] __attribute__ ((aligned (128)));

__attribute__ ((noinline))
int loop(int zero) {
  int acc1 = 1, count=0;
  int acc2 = 2;

  unsigned lfsr = 0xACE1u;
  unsigned lfsr2 = 0x0143u;

  do
  {
      /* taps: 16 14 13 11; feedback polynomial: x^16 + x^14 + x^13 + x^11 + 1 */
      lfsr = (lfsr >> 1) ^ (-(lfsr & 1u) & 0xB400u);
      acc1 += arr1[(lfsr&AMASK)*AMULT];

      //printf("write %d, ",lfsr&AMASK);

      lfsr2 = (lfsr2 >> 1) ^ (-(lfsr2 & 1u) & 0xB400u);
      acc2+=1;
      STARR[(lfsr2&AMASK)*AMULT]=acc2;

      //printf("read %d\n",lfsr&AMASK);
  } while(++count < ITERS);
  //} while(lfsr != 0xACE1u);

  return acc1;
}


int main(int argc, char* argv[]) {
   argc&=10000;
   memset(arr1, 0, sizeof arr1);   /* real pages, in L1D, before the ROI */
   memset(arr2, 0, sizeof arr2);
   ROI_BEGIN();
   int t=loop(argc);
   ROI_END();
   volatile int a = t;
}

