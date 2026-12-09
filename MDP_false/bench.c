/* MDP_false: does the M1 make a load wait when it does not need to (a false dependence)?
 * Kernel A (mdp_kernel.h) with MB_CP=1: the loaded value feeds the next iteration's chain, so if
 * the load waits for the older store's address, every iteration gets longer by about the load
 * latency. The store goes to the next line, so the pair never aliases in the ROI.
 * Cases (compare cycles per iteration):
 *   MB_LATE=1 (default): store address late, never aliasing, code never trained (fresh address):
 *     does the load wait anyway?
 *   MB_LATE=0: store address ready at once: the reference with no possible wait.
 *   MB_TRAIN=n: before the ROI (uncounted), run the same code n iterations with the store aliasing,
 *     so the predictor learns the pair; then the ROI runs it non-aliasing: is the load still held
 *     back, and for how long (MB_ITERS)? This is the cost of a trained but now wrong prediction.
 *   MB_ALIAS=1: the ROI aliases too (the load gets its value forwarded from the store).
 * Parameters: MB_ITERS (4096), MB_CHAIN (8), MB_LATE (1), MB_TRAIN (0), MB_ALIAS (0). */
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
  long iters = mb_int("MB_ITERS", 4096), chain = mb_int("MB_CHAIN", 8), train = mb_int("MB_TRAIN", 0);
  int late = mb_int("MB_LATE", 1), alias = mb_int("MB_ALIAS", 0);
  if (iters < 1 || chain < 0 || chain > 1000 || train < 0) mb_die("bad parameters");
  long n = iters > train ? iters : train;
  slot = mb_alloc(65536, 0);
  offs = mb_alloc(n * 8, 0);
  jit_open(4 * (chain + 64));
  fn = mdp_gen_pair(chain, late, 1);
  m1roi_open();                      /* counters opened before training (opening erases it) */
  if (train) {                       /* uncounted training: same code, the store aliases */
    for (long i = 0; i < train; i++) offs[i] = 0;
    fn(train, slot, offs, 0, 1);
  }
  for (long i = 0; i < iters; i++) offs[i] = alias ? 0 : 64;
  ROI_BEGIN();
  uint64_t r = loop(iters);
  ROI_END();
  volatile uint64_t sink = r; (void)sink;
  return 0;
}