/* TLB_sweep: data TLB reach and page-walk cost.
 * A pointer chase that touches one 64-byte line in each of MB_PAGES 16 KB pages, in random page
 * order (Sattolo; the line within each page varies, so the lines spread over the L1D sets), with
 * ordinary 16 KB pages (MADV_NOHUGEPAGE). MB_STEPS (16384) dependent loads per ROI. Read warm runs:
 * while the pages fit the L1 data TLB, every load is an L1D hit (~4 cycles); past the L1 TLB,
 * loads pay an L2 TLB lookup; past the L2 TLB (data_table_walks > 0), a page-table walk.
 * The lines themselves stay in L1D up to ~2,048 pages (128 KB) and in L2 beyond, so compare
 * l1d_load_misses with data_table_walks to tell the two apart.
 * Parameters: MB_PAGES (256, up to 16384 = 256 MB), MB_STEPS (16384). */
#include "jit_a64.h"
#include "common.h"

typedef uint64_t (*fn_t)(uint64_t steps, void *head);
static fn_t fn;
static void *head;

__attribute__ ((noinline))
uint64_t loop(uint64_t steps) {
  return fn(steps / 16, head);
}

int main(void) {
  long pages = mb_int("MB_PAGES", 256), steps = mb_int("MB_STEPS", 16384);
  if (pages < 2 || pages > 16384 || steps < 16) mb_die("MB_PAGES 2..16384");
  size_t pg = 16384;
  char *b = mmap(NULL, pages * pg, PROT_READ | PROT_WRITE, MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
  if (b == MAP_FAILED) mb_die("mmap");
  madvise(b, pages * pg, MADV_NOHUGEPAGE);
  memset(b, 0, pages * pg);
  size_t *perm = malloc(pages * sizeof *perm);
  for (long i = 0; i < pages; i++) perm[i] = i;
  for (long i = pages - 1; i > 0; i--) { size_t j = mb_rand() % i, t = perm[i]; perm[i] = perm[j]; perm[j] = t; }
  for (long i = 0; i < pages; i++) {
    size_t p = perm[i], q = perm[(i + 1) % pages];
    *(void **)(b + p * pg + (p % 256) * 64) = b + q * pg + (q % 256) * 64;
  }
  head = b + perm[0] * pg + (perm[0] % 256) * 64;
  jit_open(4096);
  e_mov(5, 1);
  uint32_t *top = jit_p;
  for (int i = 0; i < 16; i++) e_ldr(5, 5, 0);
  e_subs_i(0, 0, 1);
  e_bcond_to(NE, top);
  e_mov(0, 5);
  e_ret();
  fn = (fn_t)jit_close();
  ROI_BEGIN();
  uint64_t r = loop(steps);
  ROI_END();
  volatile uint64_t sink = r; (void)sink;
  return 0;
}