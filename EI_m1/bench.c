/* M1 version of EI: 8 truly independent integer additions per iteration (t_k += i, k = 1..8,
 * eight different start values), as the original description says. In the original, gcc
 * merged the 16 accumulators into 6 (several start equal and all get the same update), so
 * the loop had 6 adds. Here an empty asm after every iteration tells gcc it cannot know the
 * eight values (no instruction is generated), so it can neither merge them, nor sum the adds
 * of several iterations into one, nor vectorize them (-fno-tree-vectorize is kept too). The
 * loop body is unrolled 4 times by hand (4 iterations per pass, 32 adds per taken branch),
 * so the loop branch and counter are a small part of the work. Same ITERS = 4096 iterations
 * (results/EI_m1.notes.md). */
#include <stdio.h>
#include "common.h"

#define ASIZE 2048
#define STEP   128
#define ITERS 4096

/* Opaque to gcc, no instruction: after it, gcc must assume all eight accumulators changed. */
#define HIDE() __asm__("" : "+r"(t1), "+r"(t2), "+r"(t3), "+r"(t4), \
                            "+r"(t5), "+r"(t6), "+r"(t7), "+r"(t8))
/* One iteration: 8 independent computations. */
#define ITER(v) do { t1+=(v); t2+=(v); t3+=(v); t4+=(v); \
                     t5+=(v); t6+=(v); t7+=(v); t8+=(v); HIDE(); } while (0)

__attribute__ ((noinline))
int loop(int zero) {
  int t1 = 1;
  int t2 = 89;
  int t3 = 3;
  int t4 = 21;
  int t5 = 2;
  int t6 = 7;
  int t7 = 5;
  int t8 = 13;

  int i;

  for(i=zero; i < ITERS; i+=4) {   /* 4 iterations per pass (ITERS is a multiple of 4) */
    ITER(i);
    ITER(i+1);
    ITER(i+2);
    ITER(i+3);
  }
  return t1+t2+t3+t4+t5+t6+t7*t8;
}

int main(int argc, char* argv[]) {
   argc&=10000;
   ROI_BEGIN();
   int t=loop(argc);
   ROI_END();
   volatile int a = t;
}
