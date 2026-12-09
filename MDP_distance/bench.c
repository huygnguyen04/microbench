/* MDP_distance: does the predictor remember WHICH store a load depends on, or how far back it is?
 * Kernel C (mdp_kernel.h): a store with a late address (MB_CHAIN multiplies), then K-1 stores to
 * other lines, then a load of the first store's address: the load aliases the store K stores back.
 * Sweep MB_K: violations (cold, untrained; warm, trained) and cycles per iteration. MB_JITTER=1 adds
 * one store every other iteration, so the distance alternates K and K+1 while the PCs stay the
 * same: a predictor that records a store distance would keep mispredicting; one that records the
 * store's PC (store sets) would not.
 * Parameters: MB_K (8, 1..500), MB_CHAIN (32: the store address resolves after ~96 cycles, longer
 * than it takes to issue the K-1 other stores), MB_JITTER (0), MB_ITERS (2048). */
#include "jit_a64.h"
#include "mdp_kernel.h"
#include "common.h"

static mdp_dist_fn fn;
static char *slot, *other;

__attribute__ ((noinline))
uint64_t loop(uint64_t iters) {
  return fn(iters, slot, other, 0, 1);
}

int main(void) {
  long K = mb_int("MB_K", 8), chain = mb_int("MB_CHAIN", 32), iters = mb_int("MB_ITERS", 2048);
  int jitter = mb_int("MB_JITTER", 0);
  if (K < 1 || K > 500 || chain < 0 || chain > 1000 || iters < 1) mb_die("bad parameters");
  slot = mb_alloc(16384, 0);
  other = mb_alloc(65536, 0);
  jit_open(4 * (chain + K + 64));
  fn = mdp_gen_dist(K, chain, jitter);
  ROI_BEGIN();
  uint64_t r = loop(iters);
  ROI_END();
  volatile uint64_t sink = r; (void)sink;
  return 0;
}