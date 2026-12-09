/* M1 version of EM5: the five multiplies of each iteration now form one serial chain of
 * length 5 (t1*=t5; t2*=t1; t3*=t2; t4*=t3; t5*=t4: each reads the value the previous
 * statement just produced, and t5 feeds the next iteration's t1), as the original description
 * says. The original's ring runs the other way (t1*=t2 ... t5*=t1), so four of its five
 * multiplies read only old values and its longest recurrence is 5 multiplies over 4
 * iterations (3.75 cycles per iteration on the M1, not a 5-deep chain). The start values
 * are odd (t5 = 5 instead of 2) so the products stay odd and never collapse to 0; with the
 * original values every variable becomes 0 after a few dozen iterations. Same loop count,
 * same number of multiplies (results/EM5_m1.notes.md). */
#include <stdio.h>
#include "common.h"

#define ASIZE 2048
#define STEP   128
#define ITERS 4096

__attribute__ ((noinline))
int loop(int zero) {
  int t1 = 1 +zero;
  int t2 = 89+zero;
  int t3 = 3 +zero;
  int t4 = 21+zero;
  int t5 = 5 +zero;

  int i;

  for(i=zero; i < ITERS; i+=1) {
    t1*=t5;
    t2*=t1;
    t3*=t2;
    t4*=t3;
    t5*=t4;
  }
  return t1+t2+t3+t4+t5;
}

int main(int argc, char* argv[]) {
   argc&=10000;
   ROI_BEGIN();
   int t=loop(argc);
   ROI_END();
   volatile int a = t;
}
