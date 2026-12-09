/* M1 version of DP1f: both arrays are written before the ROI, so the loop is L1D-resident warm.
 * Changed from the original DP1f, and why:
 *  - main() writes arrA and arrB (memset to 0, the values the original's .bss already held)
 *    before ROI_BEGIN(). In the original, arrB is only ever read, so the 16 KB page that lies
 *    wholly inside it maps to the kernel's shared zero page. With that zero-page arrB the
 *    warm ROI had dozens of L1D load misses and store misses although the 64 KB footprint
 *    fits the 128 KB L1D; with real pages they are gone (results/DP1f_m1.notes.md has the
 *    experiments). The memset also takes the page faults before the ROI (PORTING_PROMPT 3d).
 * loop(), ASIZE, ITERS, the arithmetic and the build flags (-O2, scalar) are unchanged. */
#include <stdio.h>
#include <string.h>     /* memset */
#include "common.h"

#define ASIZE  8192
#define STEP    128
#define ITERS     2

float arrA[ASIZE];
float arrB[ASIZE];

__attribute__ ((noinline))
float loop(int zero) {
  int i, iters;
  float t1;

  for(iters=zero; iters < ITERS; iters+=1) {
    for(i=zero; i < ASIZE; i+=1) {
      arrA[i]=arrA[i]*3.2f + arrB[i];
    }
    t1+=arrA[ASIZE-1];
  }

  return t1;
}

int main(int argc, char* argv[]) {
   argc&=10000;
   memset(arrA, 0, sizeof arrA);   /* M1: real pages, faults before the ROI */
   memset(arrB, 0, sizeof arrB);
   ROI_BEGIN();
   int t=loop(argc);
   ROI_END();
   volatile float a = t;
}
