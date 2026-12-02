#include <stdio.h>
#include "randArr.h"
#include "common.h"

#define ASIZE 2048
#define STEP   256
#define ITERS    8

__attribute__ ((noinline))
int loop(int zero) {
  int t = 0,i,iter;
  for(iter=0; iter < ITERS; ++iter) {
    for(i=0; i < STEP + zero; i+=1) {
      if(randArr[i])  {
        // Empty volatile asm (emits no instruction): stops gcc -O3 from turning this
        // data-dependent branch into a branch-free csel (seen on ARM64), which would
        // compute both large blocks and remove the unpredictable branch this benchmark
        // is meant to test.
        __asm__ __volatile__("");
        t+=3+3*t;
        t&=0xFFF;
        t+=3+3*t;
        t&=0xFFF;
        t+=3+3*t;
        t&=0xFFF;
        t+=3+3*t;
        t&=0xFFF;
        t+=3+3*t;
        t&=0xFFF;
        t+=3+3*t;
        t&=0xFFF;
        t+=3+3*t;
        t&=0xFFF;
        t+=3+3*t;
        t&=0xFFF;
        t+=3+3*t;
        t&=0xFFF;
      } else {
        t&=0xFFF;
        t+=3+3*t;
        t&=0xFFF;
        t+=3+3*t;
        t&=0xFFF;
        t+=3+3*t;
        t&=0xFFF;
        t+=3+3*t;
        t&=0xFFF;
        t+=3+3*t;
        t&=0xFFF;
        t+=3+3*t;
        t&=0xFFF;
        t+=3+3*t;
        t&=0xFFF;
        t+=3+3*t;
        t&=0xFFF;
        t+=3+3*t;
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
