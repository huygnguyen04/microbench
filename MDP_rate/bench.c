/* MDP_rate: the predictor's policy when a store-load pair aliases only sometimes.
 * The same pair as MDP_train (mdp_kernel.h, kernel A), but the store hits the load's slot only in
 * some iterations; in the others it goes to the next line. If one violation makes the load wait
 * from then on, violations stay near 1-2 whatever the rate (and the load waits even when it would
 * not have to); if the predictor forgets (a counter that decays, or a periodic reset), violations
 * grow with the number of aliasing iterations.
 * Parameters: MB_ITERS (16384); MB_EVERY (0; k > 0: alias in every k-th iteration, i = 0, k, 2k, ...);
 * otherwise MB_RATE (0.01): each iteration aliases with this probability (random, MB_SEED 1, the same
 * pattern in every run); MB_CHAIN (8); MB_CP (0). Fresh code address in every process (jit_a64.h). */
#include "jit_a64.h"
#include "mdp_kernel.h"
#include "common.h"

static mdp_pair_fn fn;
static uint64_t *offs;
static char *slot;

__attribute__ ((noinline))
uint64_t loop(uint64_t iters) {
  return fn(iters, slot, offs, 0, 1);
}

int main(void) {
  long iters = mb_int("MB_ITERS", 16384), chain = mb_int("MB_CHAIN", 8), every = mb_int("MB_EVERY", 0);
  double rate = mb_dbl("MB_RATE", 0.01);
  int cp = mb_int("MB_CP", 0);
  if (iters < 1 || chain < 0 || chain > 1000 || every < 0) mb_die("bad parameters");
  mb_seed(mb_int("MB_SEED", 1));
  slot = mb_alloc(65536, 0);
  offs = mb_alloc(iters * 8, 0);
  long n = 0;
  for (long i = 0; i < iters; i++) {
    int a = every ? (i % every == 0) : ((mb_rand() >> 11) * 0x1.0p-53 < rate);
    offs[i] = a ? 0 : 64;
    n += a;
  }
  printf("MB aliasing iterations: %ld of %ld\n", n, iters);
  jit_open(4 * (chain + 64));
  fn = mdp_gen_pair(chain, 1, cp);
  ROI_BEGIN();
  uint64_t r = loop(iters);
  ROI_END();
  volatile uint64_t sink = r; (void)sink;
  return 0;
}