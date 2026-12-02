#include <stdio.h>
#include "common.h"

#define ASIZE 2048
#define STEP   256
#define ITERS   32

__attribute__ ((noinline))
int loop(int zero) {
  int t = 0,i,iter;
  for(iter=0; iter < ITERS; ++iter) {
    for(i=zero; i < STEP; i+=1) {
      // Empty asm that claims to change zero (emits no instruction): hides from gcc that
      // i starts at zero and only grows, so gcc -O3 cannot prove i<zero is always false
      // and delete the branch (seen on ARM64), or split the loop on it (-fsplit-loops).
      // The branch stays in the loop, never taken, as this benchmark intends.
      __asm__("" : "+r"(zero));
      if(i<zero)  {
        // Empty volatile asm (emits no instruction): stops gcc -O3 from turning this
        // branch into a branch-free csel (seen on ARM64), which would
        // remove the biased branch this benchmark is meant to test.
        __asm__ __volatile__("");
        t+=3+3*t;
      } else {
        t-=1-5*t;
      }
    }
  }
  return t;
}

int main(int argc, char* argv[]) {
   argc&=10000;
   ROI_BEGIN();
   int t=loop(argc);
   ROI_END();
   volatile int a = t;
}
