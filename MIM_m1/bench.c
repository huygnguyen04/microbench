// M1 version of MIM (8 independent load streams that miss L1D, without set conflicts).
// M1 L1D: 128 KB, 8-way, 128-byte lines, 128 sets, so addresses 16 KB apart share a set.
// Designed together with MIM2_m1 (same sizes, spacing and alignment). Changes from MIM and why:
//  1. arr is written (memset to 0) before ROI_BEGIN(). MIM never wrote it, so Linux mapped
//     its untouched pages to the one shared zero page and the loads never missed
//     (results/MIM.notes.md). The loaded values stay 0, as in MIM.
//  2. Stream spacing 160 ints (640 B = 5 lines) instead of 128 ints (512 B = 4 lines).
//     With 4 lines, MIM's lines fell in every 4th of the 128 sets, 16 lines per 8-way
//     set, so on the M1 its misses were set conflicts, while desc.txt says "no
//     conflicts". An odd number of lines spreads the streams evenly over all 128 sets.
//     The inner step is 8 x 160 = 1,280 ints (5 KB), so the 8 streams still tile arr.
//  3. ASIZE 327,680 ints (1.25 MB = 80 pages of 16 KB) instead of 65,536 (256 KB), so each
//     pass touches 256 x 8 = 2,048 lines = 256 KB, twice the L1D, 16 per set in every set:
//     the loads miss L1D because of capacity, not set conflicts, and are served by L2
//     (12 MB). 80 pages fit the ~160-entry L1 dTLB. The inner loop runs 256 times per
//     pass instead of 64; ITERS (32) and the 8 loads per iteration are unchanged.
//  4. arr is aligned to 128 B, so each stream stays in one line for all 32 passes (iter
//     moves 4 B per pass, 32 x 4 B = 128 B) and the set mapping does not depend on the
//     linker. (MIM's arr started 80 B into a line, so each stream moved to the next
//     line at pass 12.)
#include <stdio.h>
#include <string.h>
#include "common.h"
#define ASIZE 327680
#define STEP     160
#define ITERS     32

int arr[ASIZE] __attribute__((aligned(128)));

__attribute__ ((noinline))
int loop(int zero) {
  int t = 0,i,iter;
  for(iter=zero; iter < ITERS; ++iter) {
    for(i=iter; i < ASIZE; i+=8*STEP) {
      t += arr[i+0];
      t += arr[i+1*STEP];
      t += arr[i+2*STEP];
      t += arr[i+3*STEP];
      t += arr[i+4*STEP];
      t += arr[i+5*STEP];
      t += arr[i+6*STEP];
      t += arr[i+7*STEP];
    }
  }
  return t;
}

int main(int argc, char* argv[]) {
   argc&=10000;
   memset(arr, 0, sizeof arr);   // real pages, not the shared zero page (setup, not counted)
   ROI_BEGIN();
   int t=loop(argc);
   ROI_END();
   volatile int a = t;
}
