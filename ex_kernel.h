/* ex_kernel.h: execution latency (EX_lat) and throughput (EX_tput) of single instructions.
 * Include after common.h. The generated loop repeats one operation MB_OP:
 *   latency:    every instance depends on the previous one (one register chain), so
 *               cycles per instruction = latency;
 *   throughput: R independent chains (R = 20 integer or 24 FP/SIMD registers, more than
 *               latency x units for every operation here), so instructions per cycle = how many
 *               of them issue per cycle (the number of units that can do it).
 * Operands are chosen so values do not change (x * 1, x / 1, x + 0.0, ...): value-dependent
 * latencies (divide, square root) are measured for these values only (dividend 2^62 - 1 or 1.5).
 * MB_OP: add eor mul madd sdiv udiv sdivw csel ldr (L1D pointer chase; latency only)
 *        fadd fmul fmadd fdiv fsqrt fmovrt (fmov d<-x then x<-d: 2 instructions)
 *        cvtrt (scvtf then fcvtzs: 2 instructions) vadd vmul vfadd vfmla (128-bit, 4 x 32-bit).
 * Parameters: MB_OP (add), MB_ITERS (512 iterations of 48 instructions). */
#ifndef EX_KERNEL_H
#define EX_KERNEL_H

typedef uint64_t (*ex_fn)(uint64_t iters, void *buf);
static ex_fn ex_f;
static void *ex_buf;

__attribute__ ((noinline))
uint64_t loop(uint64_t iters) {
  return ex_f(iters, ex_buf);
}

static const int ex_xr[20] = {5,7,8,9,10,11,12,13,14,15,16,17,19,20,21,22,23,24,25,26};

/* One instance of op on chain register r (x register index for integer ops, v/d index for FP). */
static int ex_emit(const char *op, int r) {
  if (!strcmp(op, "add")) e_add(r, r, 6);                  /* x6 = 0 */
  else if (!strcmp(op, "eor")) e_eor(r, r, 6);
  else if (!strcmp(op, "mul")) e_mul(r, r, 4);             /* x4 = 1 */
  else if (!strcmp(op, "madd")) e_madd(r, r, 4, 6);
  else if (!strcmp(op, "sdiv")) e_sdiv(r, r, 4);
  else if (!strcmp(op, "udiv")) e_udiv(r, r, 4);
  else if (!strcmp(op, "sdivw")) e_sdiv_w(r, r, 4);
  else if (!strcmp(op, "csel")) e_csel(r, r, 6, NE);
  else if (!strcmp(op, "ldr")) e_ldr(r, r, 0);             /* r points to itself */
  else if (!strcmp(op, "fadd")) e_fadd_d(r, r, 2);         /* d2 = 0.0 */
  else if (!strcmp(op, "fmul")) e_fmul_d(r, r, 1);         /* d1 = 1.0 */
  else if (!strcmp(op, "fmadd")) e_fmadd_d(r, r, 1, 2);
  else if (!strcmp(op, "fdiv")) e_fdiv_d(r, r, 1);
  else if (!strcmp(op, "fsqrt")) e_fsqrt_d(r, r);          /* 1.5 -> ... converges to 1.0 */
  else if (!strcmp(op, "fmovrt")) { e_fmov_xd(29, r); e_fmov_dx(r, 29); return 2; }
  else if (!strcmp(op, "cvtrt")) { e_fcvtzs_xd(29, r); e_scvtf_dx(r, 29); return 2; }
  else if (!strcmp(op, "vadd")) e_add_v4s(r, r, 2);
  else if (!strcmp(op, "vmul")) e_mul_v4s(r, r, 3);        /* v3 lanes = 1 */
  else if (!strcmp(op, "vfadd")) e_fadd_v4s(r, r, 2);
  else if (!strcmp(op, "vfmla")) e_fmla_v4s(r, 2, 2);      /* r += 0 * 0 */
  else mb_die("unknown MB_OP");
  return 1;
}
static int ex_is_fp(const char *op) {
  return op[0] == 'f' || op[0] == 'v' || !strcmp(op, "cvtrt");
}

static int ex_main(int tput) {
  const char *op = mb_str("MB_OP", "add");
  long iters = mb_int("MB_ITERS", 512);
  if (iters < 1) mb_die("bad MB_ITERS");
  if (tput && (!strcmp(op, "ldr") || !strcmp(op, "fmovrt") || !strcmp(op, "cvtrt")))
    mb_die("this MB_OP is latency-only (EX_lat)");
  ex_buf = mb_alloc(16384, 0);
  for (int i = 0; i < 32; i++) ((void **)ex_buf)[i * 8] = (char *)ex_buf + 64 * i;  /* self-pointers */
  int fp = ex_is_fp(op), R = tput ? (fp ? 24 : 20) : 1;
  jit_open(4 * 1024);
  e_push_all();
  e_movz(4, 1, 0); e_movz(6, 0, 0);
  e_subs_i(XZR, 4, 0);                                     /* flags: NE (for csel) */
  e_mov64(19, 0x3FF0000000000000ull); e_fmov_dx(1, 19);    /* d1 = 1.0 */
  e_fmov_dx(2, 6);                                         /* d2 = 0.0 (v2 = 0) */
  e_movz(19, 1, 0); e_fmov_dx(3, 19);                      /* v3 lane 0 = 1 (vmul: x * 1) */
  e_mov64(19, 0x3FF8000000000000ull);                      /* 1.5 */
  for (int k = 0; k < (fp ? 24 : 20); k++) {
    if (fp) e_fmov_dx(8 + k, 19);                          /* v8..v31 = 1.5 */
    else if (!strcmp(op, "ldr")) e_add_i(ex_xr[k], 1, 64 * k);
    else if (!strcmp(op, "cvtrt") || !strcmp(op, "fmovrt")) ;
    else e_mov64(ex_xr[k], 0x3FFFFFFFFFFFFFFFull);
  }
  uint32_t *top = jit_p;
  int per = 0;
  for (int i = 0; i < 48; i++) {
    int k = i % R;
    per += ex_emit(op, fp ? 8 + k : ex_xr[k]);
  }
  e_subs_i(0, 0, 1);
  e_bcond_to(NE, top);
  e_pop_all();
  e_ret();
  ex_f = (ex_fn)jit_close();
  printf("MB %d instructions per iteration\n", per);
  ROI_BEGIN();
  uint64_t r = loop(iters);
  ROI_END();
  volatile uint64_t sink = r; (void)sink;
  return 0;
}
#endif