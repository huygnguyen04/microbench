/* M1 version of ML2 (see results/ML2_m1.notes.md).
 * Only change from ML2: main() writes arr (memset to 0) before ROI_BEGIN().
 * Why: ML2 never writes arr, so on Linux every 16 KB page of the 1 MB array is the kernel's
 * single shared zero page; the walk then touches about 32 KB of physical memory and never
 * misses in L1D (results/ML2.notes.md: 0 misses warm). Writing zeros gives each page its own
 * physical page but keeps every loaded value 0, so the LFSR path (65,535 iterations) is the
 * same. The 1 MB footprint is kept: 8x the M1's 128 KB L1D, well inside its 12 MB L2, and its
 * 64 pages of 16 KB fit the ~160-entry L1 dTLB, so the walk measures L2 latency only. */
#include <stdio.h>
#include <stdlib.h>     /* malloc, free, rand */
#include <string.h>     /* memset */

#include "common.h"

#define ASIZE 65536
#define STEP    128
#define ITERS  4096
#define LEN    2048


typedef struct dude {
  int p1,p2,p3,p4;
} dude;


dude arr[ASIZE];
__attribute__ ((noinline))
int loop(int zero) {
  int t = 0, count=0;

  unsigned lfsr = 0xACE1u;
  do
  {
      /* taps: 16 14 13 11; feedback polynomial: x^16 + x^14 + x^13 + x^11 + 1 */
      lfsr = (lfsr >> 1) ^ (-(lfsr & 1u) & 0xB400u);
      lfsr = lfsr + arr[lfsr].p1;
  //} while(++count < ITERS);
  } while(lfsr != 0xACE1u);

  return t;
}


int main(int argc, char* argv[]) {
   argc&=10000;
   /* M1 version: give arr real pages (not the shared zero page); values stay 0. */
   memset(arr, 0, sizeof arr);
   ROI_BEGIN();
   int t=loop(argc);
   ROI_END();
   volatile int a = t;
}
