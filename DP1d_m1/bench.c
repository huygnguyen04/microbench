/* M1 version of DP1d: the working set is shrunk from 2 x 63.25 KB to 2 x 16 KB so it is
 * clearly L1D-resident, and both arrays are written before the ROI.
 * Changed from the original DP1d, and why:
 *  - ASIZE 8096 -> 2048 and ITERS 4 -> 16 (32,768 element updates per ROI instead of 32,384).
 *    The original's 126.5 KB sits at the edge of the M1's 128 KB L1D (8 ways of 16 KB): with
 *    the stack and libc data some sets need more than 8 lines, so about 140 L1D load misses
 *    per pass remained warm. 32 KB uses 2 of the 8 ways and leaves the rest free.
 *  - main() writes both arrays (memset to 0, the values the original's .bss already held)
 *    before ROI_BEGIN(), so arrB has real pages instead of the kernel's shared zero page and
 *    the page faults happen outside the ROI (PORTING_PROMPT step 3d). DP1f_m1 found that a
 *    zero-page arrB costs a few dozen warm misses per ROI by itself.
 * loop() (the -O2 scalar fmul + fadd per element), the arithmetic and the build flags are unchanged. */
#include <stdio.h>
#include <string.h>     /* memset */
#include "common.h"

#define ASIZE  2048     /* M1: was 8096 */
#define STEP    128
#define ITERS    16     /* M1: was 4 */

double arrA[ASIZE];
double arrB[ASIZE];

__attribute__ ((noinline))
double loop(int zero) {
  int i, iters;
  double t1;

  for(iters=zero; iters < ITERS; iters+=1) {
    for(i=zero; i < ASIZE; i+=1) {
      arrA[i]=arrA[i]*3.2 + arrB[i];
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
   volatile double a = t;
}
