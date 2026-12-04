// M1 version of MIM2 (8 independent load streams that miss L1D, 2 of them coalescing
// pairs: 8 loads to 6 lines per iteration). M1 L1D: 128 KB, 8-way, 128-byte lines,
// 128 sets. Designed together with MIM_m1 (same sizes, spacing and alignment; only the
// load offsets differ, exactly as MIM2 differs from MIM). Changes from MIM2 and why:
//  1. arr is written (memset to 0) before ROI_BEGIN(). MIM2 never wrote it, so Linux mapped
//     its untouched pages to the one shared zero page and the loads never missed
//     (results/MIM2.notes.md). The loaded values stay 0, as in MIM2.
//  2. Stream spacing 160 ints (640 B = 5 lines) instead of 128 ints (512 B = 4 lines), as
//     in MIM_m1: MIM2's 512 B spacing put 16 lines in each used 8-way set (set conflicts,
//     while desc.txt says the streams are independent like MIM's); an odd number of lines
//     spreads them over the sets. The inner step is 8 x 160 = 1,280 ints (5 KB).
//  3. ASIZE 327,680 ints (1.25 MB = 80 pages of 16 KB) instead of 65,536, as in MIM_m1, so
//     the lines touched per pass (256 x 6 = 1,536 lines = 192 KB) exceed the 128 KB L1D
//     and are served by L2. They fall in 96 of the 128 sets (the 6 used stream offsets
//     0,5,10,15,20,30 lines are distinct mod 8, the 5 KB step covers every 8th set), 16
//     lines in each, the same pressure per set as MIM_m1. The inner loop runs 256 times
//     per pass instead of 64; ITERS (32) and the 8 loads per iteration are unchanged.
//  4. arr is aligned to 128 B, so the set mapping does not depend on the linker. The
//     coalescing pairs are unchanged: arr[i+4*STEP] and arr[i+4*STEP+1] (and the same at
//     6*STEP) are 4 B apart, in the same 128-byte line in 31 of the 32 passes; at
//     iter = 31 they sit at line offsets 124 and 128 and split. MIM2 also split them in
//     exactly one pass (iter = 11, since its arr started 80 B into a line): with 32
//     passes of 4 B over a 128-byte line, one pass always splits.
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
      t += arr[i+0*STEP];
      t += arr[i+1*STEP];
      t += arr[i+2*STEP];
      t += arr[i+3*STEP];
      t += arr[i+4*STEP];
      t += arr[i+4*STEP+1];
      t += arr[i+6*STEP];
      t += arr[i+6*STEP+1];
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
