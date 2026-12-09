/* win_kernel.h: out-of-order window capacity tests (WIN_rob, WIN_prf, WIN_lq, WIN_sq), the method of
 * the Microarchitecture Cliffs paper and of Henry Wong's ROB measurements. Include after common.h.
 *
 * Two independent pointer chases A and B over a 128 MB buffer (every load misses to DRAM, ~100 ns),
 * interleaved with N filler instructions of one kind:
 *     ldr x1,[x1] ; N fillers ; ldr x2,[x2] ; N fillers ; (loop)
 * If the core can hold N fillers plus a miss in flight, B's miss starts while A's is outstanding:
 * the two overlap and an iteration takes about one memory latency. Once N fillers exhaust some
 * resource (ROB entries, physical registers, load or store queue entries, scheduler slots), B
 * cannot enter the window until A retires: the misses serialize and an iteration takes about two
 * latencies. The N where cycles per iteration jump is the size of the resource the filler uses.
 * MB_FILL: nop (ROB, if nops take entries), add (independent integer adds, each writing a register:
 * integer physical registers), fadd (independent FP adds: FP/SIMD registers), mov (register moves:
 * eliminated at rename?), ld (L1D-hit loads: load queue, also integer registers), st (L1D-hit
 * stores: store queue). Use cold runs (a warm-up pass walks the same nodes, then in L2). Parameters: MB_FILL, MB_N (filler count, 0..4000), MB_ITERS (256). */
#ifndef WIN_KERNEL_H
#define WIN_KERNEL_H

typedef uint64_t (*win_fn)(uint64_t iters, void *a, void *b, void *l1buf);
static win_fn win_f;
static void *win_heads[2], *win_l1;

__attribute__ ((noinline))
uint64_t loop(uint64_t iters) {
  return win_f(iters, win_heads[0], win_heads[1], win_l1);
}

static void win_fill(const char *m, int n, int *rot) {
  static const int xr[] = {4,5,6,7,8,9,10,11,12,13,14,15,16,17,21,22,23,24,25,26,27,28};
  const int nx = sizeof xr / sizeof xr[0];
  for (int i = 0; i < n; i++, (*rot)++) {
    int r = xr[*rot % nx];
    if (!strcmp(m, "nop")) e_nop();
    else if (!strcmp(m, "add")) e_add_i(r, 20, 1);
    else if (!strcmp(m, "mov")) e_mov(r, 20);
    else if (!strcmp(m, "fadd")) e_fadd_d(*rot % 30, 30, 31);
    else if (!strcmp(m, "ld")) e_ldr(r, 3, 8 * (*rot % 512));
    else if (!strcmp(m, "st")) e_str(20, 3, 8 * (*rot % 512));
    else mb_die("unknown MB_FILL");
  }
}

static int win_main(const char *default_fill) {
  const char *fill = mb_str("MB_FILL", default_fill);
  long n = mb_int("MB_N", 64), iters = mb_int("MB_ITERS", 256);
  if (n < 0 || n > 4000 || iters < 1) mb_die("MB_N 0..4000");
  size_t mb = 128, lines = mb << 20 >> 6;
  char *b = mb_alloc(mb << 20, 1);
  mb_chase_lcg(b, lines, 64, 2, win_heads);
  mb_evict_caches();
  win_l1 = mb_alloc(16384, 0);
  jit_open(4 * (2 * n + 256));
  e_push_all();
  e_mov(20, 3);                              /* x20: a ready value for add/mov/st fillers */
  e_mov64(19, 0x3FF0000000000000ull);
  e_fmov_dx(30, 19); e_fmov_dx(31, 19);      /* d30 = d31 = 1.0 */
  int rot = 0;
  uint32_t *top = jit_p;
  e_ldr(1, 1, 0);
  win_fill(fill, n, &rot);
  e_ldr(2, 2, 0);
  win_fill(fill, n, &rot);
  e_subs_i(0, 0, 1);
  e_bcond_to(NE, top);
  e_add(0, 1, 2);
  e_pop_all();
  e_ret();
  win_f = (win_fn)jit_close();
  ROI_BEGIN();
  uint64_t r = loop(iters);
  ROI_END();
  volatile uint64_t sink = r; (void)sink;
  return 0;
}
#endif