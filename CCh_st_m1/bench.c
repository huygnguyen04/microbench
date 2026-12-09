/* M1 version of CCh_st: the random outcomes never repeat within a run.
 * CCh_st reads only randArr[0..255], so the same 256-outcome pattern repeats 32 times;
 * the M1's branch predictor learns it within about two passes (cold 216 mispredicts per
 * ROI, warm 10, against 4,096 for a fair coin), so the store in the taken arm almost never
 * sits on a mispredicted path. Changed, and why:
 *  - The outcomes come from one long seeded array, randArr[NSEG * 8192] (64 KB of 0/1
 *    bytes; each 8,192-byte segment holds exactly half ones, in an order shuffled with
 *    splitmix64 from a fixed seed), written in main() before ROI_BEGIN(). Each pass
 *    of the ROI reads its own 8,192-byte segment once, in order (iteration iter*STEP + i),
 *    so no outcome is ever seen twice: segment 0 in a cold run, segment 1 in the counted
 *    pass of a warm run (M1ROI_WARMUP=1); a segment repeats only after NSEG passes. Same
 *    8,192 iterations per pass (ITERS x STEP) as CCh_st.
 *  - arr is written (memset to 0) before ROI_BEGIN(), so its page exists and the ROI does
 *    not take a write fault on the first store (zero-page rule, PORTING_PROMPT step 3d).
 *  - randArr.h (rand_arr_args.txt) is no longer used.
 * Unchanged: loop()'s nested loops, the branch, both arms, and the store arr[i]=t in the
 * taken arm (to the same 256 ints, arr[0..255]), so stores sit on mispredicted paths.
 * Build-time switches for the controls in results/CCh_st_m1.notes.md (the committed build
 * defines none): -DPREDICTABLE fills the array with 0,1,0,1,... (same work, a branch the
 * predictor learns); -DNOSTORE drops the store (an empty asm keeps the branch); -DNSEG=1
 * makes every pass reread the same segment. */
#include <stdio.h>
#include <stdint.h>
#include <string.h>
#include "common.h"

#define ASIZE 2048
#define STEP   256
#define ITERS   32
#define N     (ITERS * STEP)   /* outcomes per pass: 8,192 */
#ifndef NSEG
#define NSEG     8             /* passes with fresh outcomes before a segment repeats */
#endif

int arr[ASIZE];
char randArr[NSEG * N];
int pass;                      /* which segment the next pass reads */

__attribute__ ((noinline))
int loop(int zero) {
  int t = 0,i,iter;
  const char *r = randArr + (pass++ % NSEG) * N;
  for(iter=0; iter < ITERS; ++iter) {
    for(i=0; i < STEP + zero; i+=1) {
      if(r[iter * STEP + i])  {
        t+=3+3*t;
#ifdef NOSTORE
        __asm__ __volatile__("");   // control only: keeps the branch (no csel) without the store
#else
        arr[i]=t;
#endif
      } else {
        t-=1-5*t;
      }
    }
  }
  return arr[zero]+t;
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
   // Write every byte the ROI touches before ROI_BEGIN() (real pages, no faults in the ROI).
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
   memset(arr, 0, sizeof arr);
   pass = 0;
   ROI_BEGIN();
   int t=loop(argc);
   ROI_END();
   volatile int a = t;
}
