/* M1 version of DPT: sin() gets real arguments, and every pass gets the same ones.
 * Changed from the original DPT, and why:
 *  - main() fills arrA before ROI_BEGIN() with 1,024 seeded values uniform in [-pi, pi)
 *    (splitmix64, fixed seed, as in MM_m1). The original's arrA is all-zero .bss, so every
 *    call took glibc's sin(0.0) fast path (35 instructions) and never computed a sine.
 *  - loop() writes the results to arrB (unused in the original) instead of back into arrA.
 *    In place, pass 2 would get sin(x) (|x| <= 1), pass 3 sin(sin(x)) and so on, so later
 *    passes and the warm-up pass would change the input and the glibc path mix; out of
 *    place, every pass, cold or warm, computes sin of the same 1,024 values. t1 adds
 *    arrB[ASIZE-1] instead of arrA[ASIZE-1], for the same reason. arrB is zeroed first.
 * ASIZE, ITERS, the float arrays (sin() is still the double function, with fcvt around it)
 * and the build flags are unchanged. */
#include <stdio.h>
#include <stdint.h>     /* uint64_t, for the generator */
#include "common.h"
#include "math.h"

#define ASIZE  1024
#define STEP    128
#define ITERS     4

float arrA[ASIZE];
float arrB[ASIZE];

__attribute__ ((noinline))
float loop(int zero) {
  int i, iters;
  float t1;

  for(iters=zero; iters < ITERS; iters+=1) {
    for(i=zero; i < ASIZE; i+=1) {
      arrB[i]=sin(arrA[i]);   /* M1: was arrA[i]=sin(arrA[i]) */
    }
    t1+=arrB[ASIZE-1];        /* M1: was arrA[ASIZE-1] */
  }

  return t1;
}

/* M1: splitmix64, a fixed-seed generator for the input (same values on every build). */
static uint64_t rng_state = 0x9E3779B97F4A7C15ull;
static uint64_t rng_next(void) {
  uint64_t z = (rng_state += 0x9E3779B97F4A7C15ull);
  z = (z ^ (z >> 30)) * 0xBF58476D1CE4E5B9ull;
  z = (z ^ (z >> 27)) * 0x94D049BB133111EBull;
  return z ^ (z >> 31);
}
#define PI 3.14159265358979323846   /* M_PI is hidden by --std=c99 */

int main(int argc, char* argv[]) {
   argc&=10000;
   /* M1: arrA uniform in [-pi, pi): 284 of the 1,024 calls take glibc's |x| < 0.855 path,
    * 520 the 0.855 <= |x| < 2.426 path, 220 the range-reduction path (see the notes). */
   for (int i = 0; i < ASIZE; i++) {
     double u = (double)(rng_next() >> 11) * 0x1.0p-53;   /* uniform in [0, 1) */
     arrA[i] = (float)(-PI + 2.0 * PI * u);
     arrB[i] = 0.0f;
   }
   ROI_BEGIN();
   int t=loop(argc);
   ROI_END();
   volatile float a = t;
}
