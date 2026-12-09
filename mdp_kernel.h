/* mdp_kernel.h: generated loops for the memory dependence prediction benchmarks (MDP_*).
 * See jit_a64.h for why the code is generated at run time (a fresh code address per process).
 *
 * The idea of every kernel: a store whose ADDRESS is late (it waits for a chain of multiplies or
 * for two dependent loads) and a younger load whose address is ready at once. An out-of-order core
 * that lets the load run before the store's address is known reads stale data if the two alias;
 * when the store's address resolves, the core detects the "memory-order violation" (counter 0xc4,
 * mem_order_violations), flushes and re-runs from the load. A memory dependence predictor learns
 * which loads to hold back until the older store's address is known. */
#ifndef MDP_KERNEL_H
#define MDP_KERNEL_H
#include "jit_a64.h"

/* Kernel A: one static store-load pair per iteration.
 *   x0 = iterations (also the store data), x1 = load address (the slot),
 *   x2 = per-iteration store offset table (8 bytes each: 0 = the store hits the slot, i.e. aliases;
 *        64 = it hits the next line, no alias), x3 = 0, x4 = 1.
 * Each iteration: chain of `chain` multiplies (3 cycles each) on x5 -> store address
 * x1 + offs[i] + (x5 & 0), late; store x0 there; load [x1] (address ready at once).
 * late = 0: the store address does not wait for the chain (and x7, x3, x3): control.
 * cp = 1: the loaded value feeds the next iteration's chain (x5 += x8 & 0), so a load that waits
 *         for the store shows up in cycles per iteration. Returns the last loaded value. */
typedef uint64_t (*mdp_pair_fn)(uint64_t iters, void *slot, uint64_t *offs, uint64_t zero, uint64_t one);
static mdp_pair_fn mdp_gen_pair(int chain, int late, int cp) {
  e_movz(5, 12345, 0);
  uint32_t *top = jit_p;
  e_ldr(6, 2, 0);            /* offs[i] */
  e_add_i(2, 2, 8);
  for (int i = 0; i < chain; i++) e_mul(5, 5, 4);
  if (late) e_and(7, 5, 3); else e_and(7, 3, 3);
  e_add(7, 7, 6);
  e_add(7, 7, 1);
  e_str(0, 7, 0);            /* the store: late address */
  e_ldr(8, 1, 0);            /* the load: early address */
  if (cp) { e_and(10, 8, 3); e_add(5, 5, 10); }
  e_subs_i(0, 0, 1);
  e_bcond_to(NE, top);
  e_mov(0, 8);
  e_ret();
  return (mdp_pair_fn)jit_close();
}

/* Kernel B: N distinct static store-load pairs per iteration (N <= 4096).
 *   x0 = iterations (store data), x1 = slots, x2 = table P, where P[j] points to Q[j] and Q[j]
 *   holds &slot[j]: the store address takes two dependent loads (about 8 cycles) while the load's
 *   address is ready at once. Pair j:
 *     ldr x7,[x2,#8j]; ldr x7,[x7]; add x7,x7,x9; str x0,[x7]; ldr x8,[x11,#8j]
 * Ring (ring = 1, the default): x9 moves to the next of R slot sets every iteration
 * (x9 = (x9 + S) & mask, x11 = x1 + x9; S = 8N rounded up to a power of two, R = 64 or fewer so
 * the slots stay within 64 KB), so the load of pair j in iteration i aliases only the store of
 * pair j in the same iteration. Without the ring (ring = 0), every iteration reuses the same slots,
 * and with a short loop body (small N) the load also meets the still-unresolved store of the
 * previous iteration: that case is kept as an option because the M1 handles it badly. */
typedef uint64_t (*mdp_pairs_fn)(uint64_t iters, uint64_t *slots, uint64_t **P);
static mdp_pairs_fn mdp_gen_pairs(int n, int ring) {
  if (n < 1 || n > 4096) mb_die("MB_PAIRS must be 1..4096");
  uint64_t S = 8; while (S < 8u * n) S <<= 1;
  uint64_t R = 65536 / S; if (R > 64) R = 64;
  if (!ring) R = 1;
  e_mov64(10, R * S - 1);        /* ring mask */
  e_movz(9, 0, 0);
  e_mov(11, 1);
  uint32_t *top = jit_p;
  for (int j = 0; j < n; j++) {
    e_ldr(7, 2, 8 * j);
    e_ldr(7, 7, 0);
    e_add(7, 7, 9);
    e_str(0, 7, 0);
    e_ldr(8, 11, 8 * j);
  }
  e_mov64(12, S);
  e_add(9, 9, 12);
  e_and(9, 9, 10);
  e_add(11, 1, 9);
  e_subs_i(0, 0, 1);
  e_bcond_to(NE, top);
  e_mov(0, 8);
  e_ret();
  return (mdp_pairs_fn)jit_close();
}
/* The tables kernel B needs, written before the ROI: 64 KB of slots, then Q and P (32 KB each). */
static void mdp_pairs_tables(uint64_t **slots, uint64_t ***P) {
  uint64_t *s = mb_alloc(65536 + 2 * 32768, 0);
  uint64_t **q = (uint64_t **)(s + 8192), **p = (uint64_t **)(s + 12288);
  for (int j = 0; j < 4096; j++) { q[j] = &s[j]; p[j] = (uint64_t *)&q[j]; }
  *slots = s; *P = p;
}

/* Kernel C: the load aliases a store K stores back.
 *   x0 = iterations (store data), x1 = the slot, x2 = other lines (stores that never alias),
 *   x3 = 0, x4 = 1. Each iteration: `chain` multiplies -> store to x1 (late address), then K-1
 *   stores to other lines (early addresses), then the load of x1. jitter = 1 adds one more store
 *   every other iteration (cbz on a flag that flips each iteration, a predictable branch), so the
 *   distance alternates K and K+1 while the store and load PCs stay the same. */
typedef uint64_t (*mdp_dist_fn)(uint64_t iters, void *slot, void *other, uint64_t zero, uint64_t one);
static mdp_dist_fn mdp_gen_dist(int K, int chain, int jitter) {
  if (K < 1 || K > 500) mb_die("MB_K must be 1..500");
  e_movz(5, 12345, 0);
  e_movz(12, 0, 0);
  e_movz(13, 1, 0);
  uint32_t *top = jit_p;
  for (int i = 0; i < chain; i++) e_mul(5, 5, 4);
  e_and(7, 5, 3);
  e_add(7, 7, 1);
  e_str(0, 7, 0);                                    /* the aliasing store (late) */
  for (int k = 1; k < K; k++) e_str(0, 2, 64 * k);   /* K-1 stores to other lines */
  if (jitter) {
    uint32_t *f = e_cbz_fwd(12);
    e_str(0, 2, 0);                                  /* the extra store, every other iteration */
    jit_patch19(f);
    e_eor(12, 12, 13);
  }
  e_ldr(8, 1, 0);                                    /* the load (early), K stores after its store */
  e_subs_i(0, 0, 1);
  e_bcond_to(NE, top);
  e_mov(0, 8);
  e_ret();
  return (mdp_dist_fn)jit_close();
}
#endif
