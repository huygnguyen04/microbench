/* jit_a64.h: a tiny AArch64 code generator and helpers for the new M1 benchmarks
 * (MDP_*, STLF_*, MLP_chains, WIN_*, EX_*, TLB_sweep). Linux on ARM64 only.
 *
 * Why generate code at run time:
 * - The M1's memory dependence predictor keeps what it learned across processes, and the branch
 *   predictor scrub does not reset it (results/NEW_BENCHMARK_IDEAS.md). Our binaries are static,
 *   so a compiled loop has the same address in every run, and the priming run would train it.
 *   Generated code can be placed at a fresh random address in every process (MB_CODE=fresh,
 *   the default): the predictor has never seen those PCs. MB_CODE=fixed places it at the same
 *   address in every process, to test what persists.
 * - Sweeps (N pairs, K stores back, N filler instructions, ...) need code whose shape changes with
 *   a parameter; generating it avoids one binary per point, and the exact instructions are known
 *   (no compiler in between). MB_DUMP=file writes the generated code, and run_m1.sh disassembles
 *   it into results/<DIR>.loop.s.
 *
 * Parameters come from environment variables named MB_*; run_m1.sh records them in the JSON.
 * Include this before any other header (it defines _GNU_SOURCE). */
#ifndef JIT_A64_H
#define JIT_A64_H
#pragma GCC diagnostic ignored "-Wunused-function"
#ifndef _GNU_SOURCE
#define _GNU_SOURCE
#endif
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/mman.h>
#include <sys/random.h>
#include <unistd.h>

/* ---------- parameters ---------- */
static long mb_int(const char *name, long def) {
  const char *s = getenv(name);
  return s && *s ? strtol(s, NULL, 0) : def;
}
static double mb_dbl(const char *name, double def) {
  const char *s = getenv(name);
  return s && *s ? strtod(s, NULL) : def;
}
static const char *mb_str(const char *name, const char *def) {
  const char *s = getenv(name);
  return s && *s ? s : def;
}
static void mb_die(const char *what) { fprintf(stderr, "MB error: %s\n", what); exit(2); }

/* ---------- deterministic random numbers (data layouts, aliasing patterns) ---------- */
static uint64_t mb_rng = 0x9E3779B97F4A7C15ull;
static void mb_seed(uint64_t s) { mb_rng = s * 0x9E3779B97F4A7C15ull + 1; }
static uint64_t mb_rand(void) {           /* splitmix64 */
  uint64_t z = (mb_rng += 0x9E3779B97F4A7C15ull);
  z = (z ^ (z >> 30)) * 0xBF58476D1CE4E5B9ull;
  z = (z ^ (z >> 27)) * 0x94D049BB133111EBull;
  return z ^ (z >> 31);
}
static uint64_t mb_osrand(void) {        /* differs in every process (code placement only) */
  uint64_t r = 0;
  if (getrandom(&r, sizeof r, 0) != sizeof r) mb_die("getrandom");
  return r;
}

/* ---------- data memory: written before the ROI, optionally on 32 MB huge pages ---------- */
static void *mb_alloc(size_t bytes, int huge) {
  size_t al = 32u << 20;
  size_t len = (bytes + al - 1) / al * al + al;
  char *p = mmap(NULL, len, PROT_READ | PROT_WRITE, MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
  if (p == MAP_FAILED) mb_die("mmap data");
  char *a = (char *)(((uintptr_t)p + al - 1) / al * al);   /* 32 MB aligned, for huge pages */
  if (huge) madvise(a, len - (a - p), MADV_HUGEPAGE);
  memset(a, 0, bytes);                                       /* real pages, before the ROI */
  return a;
}

/* Random cyclic pointer chase over `n` slots of `stride` bytes at `base`: every slot is visited
 * once per cycle, in random order (Sattolo). Returns the first slot. */
static void **mb_chase(char *base, size_t n, size_t stride) {
  size_t *perm = malloc(n * sizeof *perm);
  if (!perm) mb_die("malloc");
  for (size_t i = 0; i < n; i++) perm[i] = i;
  for (size_t i = n - 1; i > 0; i--) {
    size_t j = mb_rand() % i;
    size_t t = perm[i]; perm[i] = perm[j]; perm[j] = t;
  }
  for (size_t i = 0; i < n; i++)
    *(void **)(base + perm[i] * stride) = base + perm[(i + 1) % n] * stride;
  void **first = (void **)(base + perm[0] * stride);
  free(perm);
  return first;
}

/* Cheap single-cycle chase over n = 2^k slots of `stride` bytes, for buffers too big to shuffle in
 * every process: slot i points to slot (a*i + c) mod n, a full-period LCG (Hull-Dobell: a = 1 mod 4,
 * c odd), so the walk visits every slot once per cycle with irregular address steps. heads[0..K-1]
 * get the slots at steps 0, n/K, 2n/K, ... of the cycle: K independent chains that never meet. */
static void mb_chase_lcg(char *base, size_t n, size_t stride, int K, void **heads) {
  const size_t a = 1103515245u, c = 12345u;
  for (size_t i = 0; i < n; i++)
    *(void **)(base + i * stride) = base + ((a * i + c) & (n - 1)) * stride;
  size_t pos = 0;
  for (size_t t = 0, k = 0; t < n && k < (size_t)K; t++) {
    if (t == k * (n / K)) heads[k++] = base + pos * stride;
    pos = (a * pos + c) & (n - 1);
  }
}

/* Push the chase buffer out of L2 (12 MB) and the system cache (8 MB) after building it: building
 * writes every node, and the last-written ~20 MB would otherwise still be cached when the ROI
 * starts, so some "DRAM" loads would hit L2. Writes 64 MB of other memory. */
static void mb_evict_caches(void) {
  static char *junk;
  if (!junk) junk = mb_alloc(64u << 20, 0);
  for (int pass = 0; pass < 2; pass++) memset(junk, pass + 1, 64u << 20);
}

/* ---------- code buffer ---------- */
static uint32_t *jit_base, *jit_p;
static size_t jit_len;

/* Map `bytes` of code. MB_CODE=fresh (default): a random 16 KB page in a 64 GB window, at a random
 * MB_CODE_ALIGN-byte (default 64) offset inside the page, different in every process.
 * MB_CODE=fixed: always the same address (MB_CODE_OFF bytes past 0x0800000000, default 0). */
static const char *jit_default_code = "fresh";  /* a benchmark may set "fixed" before jit_open() */
static void jit_open_at(size_t bytes, int fixed, uintptr_t fixed_off) {
  long pg = sysconf(_SC_PAGESIZE);
  long align = mb_int("MB_CODE_ALIGN", 64);
  uint64_t r = mb_osrand();
  uintptr_t off = fixed ? fixed_off : (uintptr_t)((r >> 20) % (pg / align)) * align;
  uintptr_t page = fixed ? 0x0800000000ull + off / pg * pg
                         : 0x1000000000ull + (uintptr_t)(r % ((64ull << 30) / pg)) * pg;
  off %= pg;
  jit_len = (off + bytes + pg - 1) / pg * pg;
  void *m = mmap((void *)page, jit_len, PROT_READ | PROT_WRITE,
                 MAP_PRIVATE | MAP_ANONYMOUS | MAP_FIXED_NOREPLACE, -1, 0);
  if (m == MAP_FAILED || m != (void *)page) mb_die("mmap code (address in use?)");
  for (size_t i = 0; i < jit_len / 4; i++) ((uint32_t *)m)[i] = 0xD4200000; /* brk #0 */
  jit_base = jit_p = (uint32_t *)((char *)m + off);
}
static void jit_open(size_t bytes) {
  jit_open_at(bytes, !strcmp(mb_str("MB_CODE", jit_default_code), "fixed"), (uintptr_t)mb_int("MB_CODE_OFF", 0));
}
static void *jit_close(void) {
  const char *dump = getenv("MB_DUMP");
  if (dump && *dump) {
    FILE *f = fopen(dump, "ab");
    if (!f) mb_die("MB_DUMP");
    fwrite(jit_base, 4, jit_p - jit_base, f);
    fclose(f);
    fprintf(stderr, "MB code at %p, %ld instructions\n", (void *)jit_base, (long)(jit_p - jit_base));
  }
  uintptr_t pg = (uintptr_t)sysconf(_SC_PAGESIZE);
  void *start = (void *)((uintptr_t)jit_base / pg * pg);
  if (mprotect(start, jit_len, PROT_READ | PROT_EXEC)) mb_die("mprotect");
  __builtin___clear_cache((char *)jit_base, (char *)jit_p);
  return jit_base;
}
static inline void E(uint32_t ins) { *jit_p++ = ins; }

/* ---------- encodings (64-bit X registers unless the name says W/D/Q/S/B/H/V) ---------- */
enum { XZR = 31, SP = 31, LR = 30 };
enum { EQ = 0, NE = 1, HS = 2, LO = 3, MI = 4, PL = 5, GE = 10, LT = 11, GT = 12, LE = 13, AL = 14 };
static inline void e_nop(void) { E(0xD503201F); }
static inline void e_ret(void) { E(0xD65F03C0); }
static inline void e_br(int n) { E(0xD61F0000 | n << 5); }
static inline void e_add_i(int d, int n, unsigned imm) { E(0x91000000 | (imm & 0xFFF) << 10 | n << 5 | d); }
static inline void e_sub_i(int d, int n, unsigned imm) { E(0xD1000000 | (imm & 0xFFF) << 10 | n << 5 | d); }
static inline void e_subs_i(int d, int n, unsigned imm) { E(0xF1000000 | (imm & 0xFFF) << 10 | n << 5 | d); }
static inline void e_add(int d, int n, int m) { E(0x8B000000 | m << 16 | n << 5 | d); }
static inline void e_sub(int d, int n, int m) { E(0xCB000000 | m << 16 | n << 5 | d); }
static inline void e_and(int d, int n, int m) { E(0x8A000000 | m << 16 | n << 5 | d); }
static inline void e_orr(int d, int n, int m) { E(0xAA000000 | m << 16 | n << 5 | d); }
static inline void e_eor(int d, int n, int m) { E(0xCA000000 | m << 16 | n << 5 | d); }
static inline void e_mov(int d, int m) { e_orr(d, XZR, m); }
static inline void e_movz(int d, unsigned imm16, int hw) { E(0xD2800000 | hw << 21 | (imm16 & 0xFFFF) << 5 | d); }
static inline void e_movk(int d, unsigned imm16, int hw) { E(0xF2800000 | hw << 21 | (imm16 & 0xFFFF) << 5 | d); }
static inline void e_mov64(int d, uint64_t v) {
  e_movz(d, v & 0xFFFF, 0);
  for (int hw = 1; hw < 4; hw++) if ((v >> (16 * hw)) & 0xFFFF) e_movk(d, (v >> (16 * hw)) & 0xFFFF, hw);
}
static inline void e_madd(int d, int n, int m, int a) { E(0x9B000000 | m << 16 | a << 10 | n << 5 | d); }
static inline void e_mul(int d, int n, int m) { e_madd(d, n, m, XZR); }
static inline void e_sdiv(int d, int n, int m) { E(0x9AC00C00 | m << 16 | n << 5 | d); }
static inline void e_udiv(int d, int n, int m) { E(0x9AC00800 | m << 16 | n << 5 | d); }
static inline void e_sdiv_w(int d, int n, int m) { E(0x1AC00C00 | m << 16 | n << 5 | d); }
static inline void e_csel(int d, int n, int m, int c) { E(0x9A800000 | m << 16 | c << 12 | n << 5 | d); }
/* loads/stores with a scaled unsigned offset */
static inline void e_ldr(int t, int n, unsigned off) { E(0xF9400000 | (off / 8 & 0xFFF) << 10 | n << 5 | t); }
static inline void e_str(int t, int n, unsigned off) { E(0xF9000000 | (off / 8 & 0xFFF) << 10 | n << 5 | t); }
static inline void e_ldr_w(int t, int n, unsigned off) { E(0xB9400000 | (off / 4 & 0xFFF) << 10 | n << 5 | t); }
static inline void e_str_w(int t, int n, unsigned off) { E(0xB9000000 | (off / 4 & 0xFFF) << 10 | n << 5 | t); }
/* unscaled offset -256..255 (any alignment) */
#define I9(o) (((unsigned)(o) & 0x1FF) << 12)
static inline void e_ldur(int t, int n, int o) { E(0xF8400000 | I9(o) | n << 5 | t); }
static inline void e_stur(int t, int n, int o) { E(0xF8000000 | I9(o) | n << 5 | t); }
static inline void e_ldur_w(int t, int n, int o) { E(0xB8400000 | I9(o) | n << 5 | t); }
static inline void e_stur_w(int t, int n, int o) { E(0xB8000000 | I9(o) | n << 5 | t); }
static inline void e_ldur_h(int t, int n, int o) { E(0x78400000 | I9(o) | n << 5 | t); }
static inline void e_stur_h(int t, int n, int o) { E(0x78000000 | I9(o) | n << 5 | t); }
static inline void e_ldur_b(int t, int n, int o) { E(0x38400000 | I9(o) | n << 5 | t); }
static inline void e_stur_b(int t, int n, int o) { E(0x38000000 | I9(o) | n << 5 | t); }
static inline void e_ldur_d(int t, int n, int o) { E(0xFC400000 | I9(o) | n << 5 | t); }
static inline void e_stur_d(int t, int n, int o) { E(0xFC000000 | I9(o) | n << 5 | t); }
static inline void e_ldur_q(int t, int n, int o) { E(0x3CC00000 | I9(o) | n << 5 | t); }
static inline void e_stur_q(int t, int n, int o) { E(0x3C800000 | I9(o) | n << 5 | t); }
static inline void e_ldr_r(int t, int n, int m) { E(0xF8606800 | m << 16 | n << 5 | t); }  /* ldr xt,[xn,xm] */
static inline void e_str_r(int t, int n, int m) { E(0xF8206800 | m << 16 | n << 5 | t); }
static inline void e_ldar(int t, int n) { E(0xC8DFFC00 | n << 5 | t); }
static inline void e_stlr(int t, int n) { E(0xC89FFC00 | n << 5 | t); }
static inline void e_dmb_ish(void) { E(0xD5033BBF); }
static inline void e_stp_pre(int t1, int t2, int n, int off) { E(0xA9800000 | ((off / 8) & 0x7F) << 15 | t2 << 10 | n << 5 | t1); }
static inline void e_ldp_post(int t1, int t2, int n, int off) { E(0xA8C00000 | ((off / 8) & 0x7F) << 15 | t2 << 10 | n << 5 | t1); }
/* floating point (D = double) and SIMD (V = 128-bit vector) */
static inline void e_fadd_d(int d, int n, int m) { E(0x1E602800 | m << 16 | n << 5 | d); }
static inline void e_fmul_d(int d, int n, int m) { E(0x1E600800 | m << 16 | n << 5 | d); }
static inline void e_fdiv_d(int d, int n, int m) { E(0x1E601800 | m << 16 | n << 5 | d); }
static inline void e_fsqrt_d(int d, int n) { E(0x1E61C000 | n << 5 | d); }
static inline void e_fmadd_d(int d, int n, int m, int a) { E(0x1F400000 | m << 16 | a << 10 | n << 5 | d); }
static inline void e_fmov_d(int d, int n) { E(0x1E604000 | n << 5 | d); }
static inline void e_fmov_xd(int d, int n) { E(0x9E660000 | n << 5 | d); }  /* fmov xd, dn */
static inline void e_fmov_dx(int d, int n) { E(0x9E670000 | n << 5 | d); }  /* fmov dd, xn */
static inline void e_scvtf_dx(int d, int n) { E(0x9E620000 | n << 5 | d); }
static inline void e_fcvtzs_xd(int d, int n) { E(0x9E780000 | n << 5 | d); }
static inline void e_add_v4s(int d, int n, int m) { E(0x4EA08400 | m << 16 | n << 5 | d); }
static inline void e_mul_v4s(int d, int n, int m) { E(0x4EA09C00 | m << 16 | n << 5 | d); }
static inline void e_fadd_v4s(int d, int n, int m) { E(0x4E20D400 | m << 16 | n << 5 | d); }
static inline void e_fmla_v4s(int d, int n, int m) { E(0x4E20CC00 | m << 16 | n << 5 | d); }
/* branches: back to a label already emitted, or forward (emit, then patch) */
static inline void e_b_to(uint32_t *l) { E(0x14000000 | ((uint32_t)(l - jit_p) & 0x3FFFFFF)); }
static inline void e_bcond_to(int c, uint32_t *l) { E(0x54000000 | ((uint32_t)(l - jit_p) & 0x7FFFF) << 5 | c); }
static inline void e_cbnz_to(int t, uint32_t *l) { E(0xB5000000 | ((uint32_t)(l - jit_p) & 0x7FFFF) << 5 | t); }
static inline uint32_t *e_cbz_fwd(int t) { E(0xB4000000 | t); return jit_p - 1; }
static inline uint32_t *e_cbnz_fwd(int t) { E(0xB5000000 | t); return jit_p - 1; }
static inline void jit_patch19(uint32_t *at) { *at |= ((uint32_t)(jit_p - at) & 0x7FFFF) << 5; }
/* save/restore the callee-saved x19-x30 (to use all registers) */
static inline void e_push_all(void) { for (int r = 19; r <= 29; r += 2) e_stp_pre(r, r + 1, SP, -16); }
static inline void e_pop_all(void) { for (int r = 29; r >= 19; r -= 2) e_ldp_post(r, r + 1, SP, 16); }

#endif
