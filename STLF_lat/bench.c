/* STLF_lat: store-to-load forwarding latency, against an L1D hit.
 * A dependency chain through memory: each step stores x5 and immediately loads it back from the
 * same address into x5 (generated code, jit_a64.h), 16 steps per loop iteration, so cycles per step
 * = the time from a store's data to the dependent load's result.
 * MB_MODE: x (default: str x / ldr x), w (32-bit), h (16-bit), b (8-bit), d (FP 64-bit: stur d /
 * ldur d), q (128-bit), sp (64-bit, the address is the stack pointer), xd (str x, ldr d, then
 * fmov x5, d5: the integer-to-FP forwarding path; subtract mode fmovrt's half), and controls:
 * chase (ldr x5, [x5]: L1D load-to-use latency), add (add x5, x5, #1: 1 cycle, checks the method),
 * fmovrt (fmov d5, x5; fmov x5, d5: GPR <-> FP register move round trip, per step).
 * Parameters: MB_MODE (x), MB_ITERS (1024 iterations of 16 steps). */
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
  if (!strcmp(m, "x")) { e_str(5, 1, 0); e_ldr(5, 1, 0); }
  else if (!strcmp(m, "w")) { e_str_w(5, 1, 0); e_ldr_w(5, 1, 0); }
  else if (!strcmp(m, "h")) { e_stur_h(5, 1, 0); e_ldur_h(5, 1, 0); }
  else if (!strcmp(m, "b")) { e_stur_b(5, 1, 0); e_ldur_b(5, 1, 0); }
  else if (!strcmp(m, "d")) { e_stur_d(5, 1, 0); e_ldur_d(5, 1, 0); }
  else if (!strcmp(m, "q")) { e_stur_q(5, 1, 0); e_ldur_q(5, 1, 0); }
  else if (!strcmp(m, "sp")) { e_str(5, SP, 0); e_ldr(5, SP, 0); }
  else if (!strcmp(m, "xd")) { e_str(5, 1, 0); e_ldur_d(5, 1, 0); e_fmov_xd(5, 5); }
  else if (!strcmp(m, "chase")) { e_ldr(5, 5, 0); }
  else if (!strcmp(m, "add")) { e_add_i(5, 5, 1); }
  else if (!strcmp(m, "fmovrt")) { e_fmov_dx(5, 5); e_fmov_xd(5, 5); }
  else mb_die("unknown MB_MODE");
}

int main(void) {
  const char *mode = mb_str("MB_MODE", "x");
  long iters = mb_int("MB_ITERS", 1024);
  if (iters < 1) mb_die("bad MB_ITERS");
  buf = mb_alloc(16384, 0);
  *(void **)buf = buf;                   /* for chase: the slot points to itself */
  jit_open(4096);
  e_sub_i(SP, SP, 64);
  e_mov(5, 1);                           /* x5 = buf (chase), any value for the others */
  uint32_t *top = jit_p;
  for (int i = 0; i < 16; i++) step(mode);
  e_subs_i(0, 0, 1);
  e_bcond_to(NE, top);
  e_add_i(SP, SP, 64);
  e_mov(0, 5);
  e_ret();
  fn = (fn_t)jit_close();
  ROI_BEGIN();
  uint64_t r = loop(iters);
  ROI_END();
  volatile uint64_t sink = r; (void)sink;
  return 0;
}