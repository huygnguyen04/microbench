/* M1 version of CCh: the random outcomes never repeat within a run.
 * CCh reads the same 16,384-entry random pattern (randArr.h) 8 times, and the M1's branch
 * predictor learns part of it (cold 0.32 mispredicts per iteration, warm 0.24, against 0.5
 * for a fair coin), so the original measures partly a learned branch. Changed, and why:
 *  - The outcomes come from one long seeded array, randArr[NSEG * 131072] (1 MB of 0/1
 *    bytes; each 131,072-byte segment holds exactly half ones, in an order shuffled with
 *    splitmix64 from a fixed seed), written in main() before ROI_BEGIN(). Each pass
 *    of the ROI reads its own 131,072-byte segment once, in order (iteration iter*STEP + i),
 *    so no outcome is ever seen twice: segment 0 in a cold run, segment 1 in the counted
 *    pass of a warm run (M1ROI_WARMUP=1), and so on; a segment repeats only after NSEG
 *    passes. Same 131,072 iterations per pass (ITERS x STEP) as CCh.
 *  - randArr.h (rand_arr_args.txt) is no longer used.
 * Unchanged: loop()'s nested loops, the branch, both arms (t = 4t+3 / t = 6t-1), and the
 * empty asm that stops gcc -O3 from if-converting the branch into csel.
 * Build-time switches for the controls in results/CCh_m1.notes.md (the committed build
 * defines neither): -DPREDICTABLE fills the array with 0,1,0,1,... (the same work, a branch
 * the predictor learns), so cycles minus the control's cycles over the extra mispredicts is
 * the penalty per mispredict; -DNSEG=1 makes every pass reread the same segment. */
#include <stdio.h>
#include <stdint.h>
#include "common.h"

#define ASIZE     0
#define STEP  16384
#define ITERS     8
#define N     (ITERS * STEP)   /* outcomes per pass: 131,072 */
#ifndef NSEG
#define NSEG      8            /* passes with fresh outcomes before a segment repeats */
#endif

char randArr[NSEG * N];
int pass;                      /* which segment the next pass reads */

__attribute__ ((noinline))
int loop(int zero) {
  int t = 0,i,iter;
  const char *r = randArr + (pass++ % NSEG) * N;
  for(iter=0; iter < ITERS; ++iter) {
    for(i=0; i < STEP + zero; i+=1) {
      if(r[iter * STEP + i])  {
        // Empty volatile asm (emits no instruction): stops gcc -O3 from turning this
        // data-dependent branch into a branch-free csel (seen on ARM64), which would
        // remove the unpredictable branch this benchmark is meant to test.
        __asm__ __volatile__("");
        t+=3+3*t;
      } else {
        t-=1-5*t;
      }
    }
  }
  return t;
}

/* splitmix64: a fixed seed, so every build and run gets the same outcomes. */
static uint64_t sm_state = 0x2545F4914F6CDD1DULL;
static uint64_t splitmix64(void) {
  uint64_t z = (sm_state += 0x9E3779B97F4A7C15ULL);
  z = (z ^ (z >> 30)) * 0xBF58476D1CE4E5B9ULL;
  z = (z ^ (z >> 27)) * 0x94D049BB133111EBULL;
  return z ^ (z >> 31);
}

int main(int argc, char* argv[]) {
   argc&=10000;
   // Write every byte the ROI reads before ROI_BEGIN() (real pages, no faults in the ROI).
   // Each segment holds exactly N/2 ones in a seeded random order (Fisher-Yates shuffle),
   // so every pass runs the same instructions and the same mix of the two arms.
   for (long s = 0; s < NSEG; s++) {
     char *seg = randArr + s * N;
     for (long k = 0; k < N; k++) {
#ifdef PREDICTABLE
       seg[k] = k & 1;            // control: 0,1,0,1,... (learned by the predictor)
#else
       seg[k] = k < N / 2;
#endif
     }
#ifndef PREDICTABLE
     for (long k = N - 1; k > 0; k--) {
       long j = (long)(splitmix64() % (uint64_t)(k + 1));
       char c = seg[k]; seg[k] = seg[j]; seg[j] = c;
     }
#endif
   }
   pass = 0;
   ROI_BEGIN();
   int t=loop(argc);
   ROI_END();
   volatile int a = t;
}
