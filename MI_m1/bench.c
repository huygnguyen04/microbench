/* M1 version of MI: eight scalar, independent, L1D-resident load streams (results/MI_m1.notes.md).
 * Same 8 KB int array, same 32 passes, same 8 loads per source iteration (arr[i+0..7]) and
 * the same "t += i" as the original. Changes from the original, and why:
 * 1. Eight accumulators (t0..t7), one per load stream, instead of one t. With a single t,
 *    gcc -O3 vectorized the loop (16-byte loads behind a shuffle-and-add chain), and a scalar
 *    build was bound by t's serial chain of 9 adds (9.2 cycles per 8 loads), so the original
 *    never showed the load ports. Each stream now feeds its own 1-cycle add chain.
 * 2. Makefile: -fno-tree-vectorize (keep the loads scalar) and
 *    --param=aarch64-ldp-policy=never (keep 8 separate 4-byte ldr, not 4 ldp pairs).
 * 3. The inner loop is unrolled 4 times (#pragma GCC unroll 4: 32 loads per taken branch).
 *    Each load needs an add, so 8 loads take 17 instructions (with t0 += i) plus ~4 of loop
 *    overhead; at 3 loads per cycle that needs ~7.9 instructions per cycle, the limit of the
 *    8-wide front end. Unrolled 4 times the loop needs ~6.8 per cycle, so the load ports,
 *    not the front end or the loop branch, set the speed.
 * 4. arr is filled (arr[i] = i) in main() before ROI_BEGIN(), so the ROI reads real,
 *    written pages (zero-page rule), not .bss that was never written. */
#include <stdio.h>
#include "common.h"
#define ASIZE 2048
#define STEP   128
#define ITERS   32

int arr[ASIZE];

__attribute__ ((noinline))
int loop(int zero) {
  int t0 = 0, t1 = 0, t2 = 0, t3 = 0, t4 = 0, t5 = 0, t6 = 0, t7 = 0;
  int i,iter;
  for(iter=0; iter < ITERS; ++iter) {
#pragma GCC unroll 4
    for(i=zero; i < 2048; i+=8) {
      t0 += arr[i+0];
      t1 += arr[i+1];
      t2 += arr[i+2];
      t3 += arr[i+3];
      t4 += arr[i+4];
      t5 += arr[i+5];
      t6 += arr[i+6];
      t7 += arr[i+7];
      t0 += i; //cause the paper said so!
    }
  }
  return t0 + t1 + t2 + t3 + t4 + t5 + t6 + t7;
}

int main(int argc, char* argv[]) {
   argc&=10000;
   for (int k = 0; k < ASIZE; k++)   /* real pages before the ROI */
     arr[k] = k;
   ROI_BEGIN();
   int t=loop(argc);
   ROI_END();
   volatile int a = t;
}
