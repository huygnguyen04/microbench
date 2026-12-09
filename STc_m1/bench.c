/* M1 version of STc: consecutive scalar stores to an L1-resident block, limited by the stores
 * rather than by the loop branch (results/STc_m1.notes.md). Same 4 KB block (arr[0..1023]),
 * same 16 passes, same values (arr[i] = i), same 16,384 one-int stores. Changes, and why:
 * 1. The store loop is unrolled 8 times (#pragma GCC unroll 8), still one 4-byte str per
 *    element. STc's 4-instruction loop (str, add, cmp, b) ran at one taken branch per cycle,
 *    so it showed 1 store per cycle, half the L1D's store rate.
 * 2. Makefile: -fno-tree-vectorize as in STc (no 16-byte vector stores) and
 *    --param=aarch64-stp-policy=never (no stp pairs: one store instruction per element).
 * 3. arr is written (memset) in main() before ROI_BEGIN(): a real page, already in L1D. */
#include <stdio.h>
#include <string.h>     /* memset */
#include "common.h"

#define ASIZE 2048
#define STEP  1024
#define ITERS   16

int arr[ASIZE];

__attribute__ ((noinline))
int loop(int zero) {
  int t = 0,i,iter;
  for(iter=0; iter < ITERS; ++iter) {
#pragma GCC unroll 8
    for(i=zero; i < STEP; ++i) {
      arr[i]=i;
    }
    t+=arr[ASIZE-1-zero];
  }
  return t;
}

int main(int argc, char* argv[]) {
   argc&=10000;
   memset(arr, 0, sizeof arr);     /* real page, in L1D, before the ROI */
   ROI_BEGIN();
   int t=loop(argc);
   ROI_END();
   volatile int a = t;
}
