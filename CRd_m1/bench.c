/* M1 version of CRd: the recursion now goes 1000 deep, as the original description says
 * ("Recursive Control Flow -- 1000 Deep"); the original only reached 152. Changes:
 * 1. loop() calls rec(i) for i = 0, 25, 50, ..., 1000 (41 calls) instead of 0, 8, ..., 152,
 *    so the rec(i-1) chain reaches 1000 frames.
 * 2. The second recursive call is rec(i>>3) (= i/8, since i > 1 there) instead of
 *    rec(i/2). With i/2, rec(1000) would make about 1.3e11 calls; with i/8 the 41 calls
 *    make 3,198,080 calls in all (the original: 3,069,443), so the ROI stays about as long.
 *    Per call the work is the same: gcc turns rec(i>>3) into the same accumulator loop as
 *    rec(i/2) (one asr instead of add+asr), and there is on average one internal iteration
 *    (one real call of rec(i-1)) per call, as before. 92% of the returns now come from
 *    deeper than 50 frames (the original: 29%). i>>3 rather than i/8, because gcc compiles
 *    a signed i/8 to four instructions (it cannot see that i > 1 in the loop).
 * 3. TOP, STEP and REPS (defaults 1000, 25, 1: the committed build) let the shallow control
 *    in results/CRd_m1.notes.md be built from this same source (-DTOP=40 -DSTEP=1
 *    -DREPS=2378: 3.2 M calls, never deeper than 40 frames).
 * 4. main() touches 64 KB of stack before ROI_BEGIN() (touch_stack), so the ~32 KB of rec
 *    frames never page-fault inside the ROI. */
#include <stdio.h>
#include "common.h"

#ifndef TOP
#define TOP   1000                  /* largest i passed to rec(): the recursion depth */
#endif
#ifndef STEP
#define STEP    25
#endif
#ifndef REPS
#define REPS     1
#endif
#define ITERS (TOP / STEP + 1)      /* 41: i = 0, 25, ..., 1000 */

__attribute__ ((noinline))
int rec(int i){
  if(i==0) return 0;
  if(i==1) return 1;
  if(i<1024) {
    return rec(i-1)+rec(i>>3);   /* M1 version: i>>3 (= i/8, i > 1 here) instead of i/2 */
  } else {
    return 5;
  }
}

__attribute__ ((noinline))
int loop(int zero) {
  int t = 0,i,iter,r;
  for(r=0; r < REPS; ++r) {
    for(iter=0; iter < ITERS; ++iter) {
      t+=rec(iter*STEP);
    }
  }
  return t;
}

/* Touch 64 KB of stack below main() before the ROI, so the 1000 frames of rec (32 bytes
 * each, about 32 KB) land on pages that already exist: no page fault inside the ROI. */
__attribute__ ((noinline))
static void touch_stack(void) {
  volatile char buf[65536];
  for (int k = 0; k < (int)sizeof buf; k += 1024) buf[k] = 0;
}

int main(int argc, char* argv[]) {
   argc&=10000;
   touch_stack();
   ROI_BEGIN();
   int t=loop(argc);
   ROI_END();
   volatile int a = t;
}
