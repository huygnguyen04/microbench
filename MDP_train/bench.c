/* MDP_train: how the M1's memory dependence predictor learns one store-load pair.
 * One static store-load pair per iteration (mdp_kernel.h, kernel A): the store's address waits for
 * a chain of MB_CHAIN multiplies; the younger load reads the same 8 bytes with an address that is
 * ready at once. Until the predictor learns the pair, the load runs early, reads stale data, and the
 * core flushes when the store address resolves (mem_order_violations). The code is generated at a
 * fresh random address in every process (jit_a64.h), so every cold run starts untrained; the warm
 * run repeats the ROI once first, with the same code, so it shows the trained state.
 * Parameters (environment): MB_ITERS (4096) iterations; MB_CHAIN (8) multiplies before the store
 * address; MB_ALIAS (1; 0 = the store goes to the next line, never aliasing: control);
 * MB_CP (0; 1 = the loaded value feeds the next iteration's chain); MB_LATE (1; 0 = store address
 * ready at once: control). */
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
  long iters = mb_int("MB_ITERS", 4096), chain = mb_int("MB_CHAIN", 8);
  int alias = mb_int("MB_ALIAS", 1), cp = mb_int("MB_CP", 0), late = mb_int("MB_LATE", 1);
  if (iters < 1 || chain < 0 || chain > 1000) mb_die("bad MB_ITERS/MB_CHAIN");
  slot = mb_alloc(65536, 0);
  offs = mb_alloc(iters * 8, 0);
  for (long i = 0; i < iters; i++) offs[i] = alias ? 0 : 64;
  jit_open(4 * (chain + 64));
  fn = mdp_gen_pair(chain, late, cp);
  ROI_BEGIN();
  uint64_t r = loop(iters);
  ROI_END();
  volatile uint64_t sink = r; (void)sink;
  return 0;
}