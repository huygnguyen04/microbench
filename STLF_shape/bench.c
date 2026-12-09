/* STLF_shape: which store/load size and alignment combinations forward, and what the others cost.
 * The STLF_lat chain (store x5, load it back into x5, 16 steps per iteration), with the store and
 * the load differing in size or position. Cycles per step, minus STLF_lat's x mode, is the extra
 * cost of each case. MB_MODE:
 *   s8l8     8-byte store, 8-byte load, same address (the reference, = STLF_lat x)
 *   s8l4_0   8-byte store, 4-byte load of its low half      s8l4_4  ... of its high half
 *   s8l1_7   8-byte store, 1-byte load of its last byte
 *   s4l8     4-byte store, 8-byte load (the load needs bytes the store does not have)
 *   s44l8    two 4-byte stores (offsets 0 and 4), one 8-byte load covering both
 *   s8l8_o4  8-byte store at 0, 8-byte load at 4 (partial overlap)
 *   u4       8-byte store and load at offset 4 (misaligned, inside a 64-byte line)
 *   u60      8-byte store and load at offset 60 (crossing a 64-byte line)
 *   pg       8-byte store and load at offset 16380 (crossing a 16 KB page)
 *   s16l8    16-byte store (q), 8-byte load of its low half (x5 -> fmov d5 -> stur q5 -> ldr x5;
 *            subtract STLF_lat fmovrt / 2 for the fmov)
 *   s8l16    8-byte store, 16-byte load (ldur q5, then fmov x5, d5; subtract fmovrt / 2)
 * Parameters: MB_MODE (s8l8), MB_ITERS (1024). */
#include "jit_a64.h"
#include "common.h"

typedef uint64_t (*fn_t)(uint64_t iters, void *buf);
static fn_t fn;
static char *buf;

__attribute__ ((noinline))
uint64_t loop(uint64_t iters) {
  return fn(iters, buf);
}

static void step(const char *m) {
  if (!strcmp(m, "s8l8")) { e_str(5, 1, 0); e_ldr(5, 1, 0); }
  else if (!strcmp(m, "s8l4_0")) { e_str(5, 1, 0); e_ldr_w(5, 1, 0); }
  else if (!strcmp(m, "s8l4_4")) { e_str(5, 1, 0); e_ldur_w(5, 1, 4); }
  else if (!strcmp(m, "s8l1_7")) { e_str(5, 1, 0); e_ldur_b(5, 1, 7); }
  else if (!strcmp(m, "s4l8")) { e_str_w(5, 1, 0); e_ldr(5, 1, 0); }
  else if (!strcmp(m, "s44l8")) { e_str_w(5, 1, 0); e_stur_w(5, 1, 4); e_ldr(5, 1, 0); }
  else if (!strcmp(m, "s8l8_o4")) { e_str(5, 1, 0); e_ldur(5, 1, 4); }
  else if (!strcmp(m, "u4")) { e_stur(5, 1, 4); e_ldur(5, 1, 4); }
  else if (!strcmp(m, "u60")) { e_stur(5, 1, 60); e_ldur(5, 1, 60); }
  else if (!strcmp(m, "pg")) { e_stur(5, 15, 0); e_ldur(5, 15, 0); }
  else if (!strcmp(m, "s16l8")) { e_fmov_dx(5, 5); e_stur_q(5, 1, 0); e_ldr(5, 1, 0); }
  else if (!strcmp(m, "s8l16")) { e_str(5, 1, 0); e_ldur_q(5, 1, 0); e_fmov_xd(5, 5); }
  else mb_die("unknown MB_MODE");
}

int main(void) {
  const char *mode = mb_str("MB_MODE", "s8l8");
  long iters = mb_int("MB_ITERS", 1024);
  if (iters < 1) mb_die("bad MB_ITERS");
  buf = mb_alloc(65536, 0);              /* 64 KB: 4 pages; buf + 16380 crosses the first page end */
  jit_open(4096);
  e_mov64(15, 16380);
  e_add(15, 15, 1);
  e_movz(5, 1, 0);
  uint32_t *top = jit_p;
  for (int i = 0; i < 16; i++) step(mode);
  e_subs_i(0, 0, 1);
  e_bcond_to(NE, top);
  e_mov(0, 5);
  e_ret();
  fn = (fn_t)jit_close();
  ROI_BEGIN();
  uint64_t r = loop(iters);
  ROI_END();
  volatile uint64_t sink = r; (void)sink;
  return 0;
}