/* MLP_chains: memory-level parallelism, i.e. how many cache misses the core keeps in flight.
 * MB_K independent pointer chases (K = 1..28, one register each) over a MB_SIZE_MB (128) buffer of
 * 64-byte nodes in pseudo-random order (jit_a64.h mb_chase_lcg; 32 MB huge pages via madvise, so
 * few TLB misses), MB_ITERS (1024) steps per chain. Every step of every chain misses to DRAM
 * (128 MB > the 12 MB L2 and the 8 MB system cache). Cycles per step fall as 1/K while the misses
 * overlap; where they stop falling, K is the number of outstanding misses the core (L1D miss
 * buffers / L2) supports. MB_SIZE_MB=4 (L2-resident) gives the same for L2 hits.
 * Use cold runs: a warm-up pass walks the same nodes, which are then in L2.
 * Parameters: MB_K (8), MB_ITERS (1024), MB_SIZE_MB (128), MB_HUGE (1). */
#include "jit_a64.h"
#include "common.h"

typedef uint64_t (*fn_t)(uint64_t iters, void **heads);
static fn_t fn;
static void *heads[32];

__attribute__ ((noinline))
uint64_t loop(uint64_t iters) {
  return fn(iters, heads);
}

int main(void) {
  long K = mb_int("MB_K", 8), iters = mb_int("MB_ITERS", 1024), mb = mb_int("MB_SIZE_MB", 128);
  if (K < 1 || K > 28 || iters < 1 || mb < 1 || (mb & (mb - 1))) mb_die("MB_K 1..28, MB_SIZE_MB a power of 2");
  size_t n = (size_t)mb << 20 >> 6;
  char *b = mb_alloc((size_t)mb << 20, mb_int("MB_HUGE", 1));
  mb_chase_lcg(b, n, 64, K, heads);
  mb_evict_caches();                     /* the buffer's last-written part out of L2 */
  static const int regs[28] = {2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,19,20,21,22,23,24,25,26,27,28,29,1};
  jit_open(4096);
  e_push_all();
  for (int k = 0; k < K; k++) e_ldr(regs[k], 1, 8 * k);   /* x1 last: it holds the heads table */
  uint32_t *top = jit_p;
  for (int k = 0; k < K; k++) e_ldr(regs[k], regs[k], 0);
  e_subs_i(0, 0, 1);
  e_bcond_to(NE, top);
  e_mov(0, regs[0]);
  e_pop_all();
  e_ret();
  fn = (fn_t)jit_close();
  ROI_BEGIN();
  uint64_t r = loop(iters);
  ROI_END();
  volatile uint64_t sink = r; (void)sink;
  return 0;
}