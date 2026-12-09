/* MDP_capacity: how many store-load pairs the memory dependence predictor can remember.
 * MB_PAIRS (N) distinct static store-load pairs, all aliasing, in one loop body (mdp_kernel.h,
 * kernel B: each store's address takes two dependent L1D loads, about 8 cycles; each load's address
 * is ready at once). Warm (the ROI run once first, same code): if the predictor holds all N pairs,
 * violations per pair-execution are ~0; past its capacity, pairs evict each other and violations
 * come back. Cold (fresh code address in every process): violations while learning N new pairs.
 * Each iteration uses the next of up to 64 slot sets (a ring), so a load aliases only the store of
 * its own iteration (MB_RING=0: the same slots every iteration; with a short body the load then
 * also meets the previous iteration's unresolved store, which the M1 handles badly).
 * Parameters: MB_PAIRS (32, 1..4096); MB_ITERS (default max(4, 65536 / N): the same number of
 * pair executions, 65,536, at every N); MB_RING (1). */
#include "jit_a64.h"
#include "mdp_kernel.h"
#include "common.h"

static mdp_pairs_fn fn;
static uint64_t *slots, **P;

__attribute__ ((noinline))
uint64_t loop(uint64_t iters) {
  return fn(iters, slots, P);
}

int main(void) {
  long n = mb_int("MB_PAIRS", 32);
  long iters = mb_int("MB_ITERS", 65536 / n > 4 ? 65536 / n : 4);
  if (n < 1 || n > 4096 || iters < 1) mb_die("bad parameters");
  mdp_pairs_tables(&slots, &P);
  jit_open(4 * (5 * n + 64));
  fn = mdp_gen_pairs(n, mb_int("MB_RING", 1));
  ROI_BEGIN();
  uint64_t r = loop(iters);
  ROI_END();
  volatile uint64_t sink = r; (void)sink;
  return 0;
}