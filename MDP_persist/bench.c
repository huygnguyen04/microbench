/* MDP_persist: how long the memory dependence predictor keeps what it learned, and what erases it.
 * Target: MB_PAIRS (16) store-load pairs that always alias (mdp_kernel.h, kernel B, ring), generated
 * at a FIXED address (MB_CODE=fixed is this benchmark's default), the same in every process.
 * Untrained, the ROI shows about one violation per pair; trained, about 0. Before the ROI, in order:
 *   MB_PRETRAIN=1 (default): run the target MB_ITERS iterations (uncounted): trained in-process;
 *   MB_FLUSH=M (0): run M other aliasing pairs (kernel B, fresh code address, own data)
 *     MB_FLUSH_ITERS (64) times: do they evict the target? The smallest M that does is a recipe
 *     for resetting the predictor before cold runs, as bp_scrub does for the branch predictor;
 *   MB_GAP_SYSCALLS=n (0): n getppid() system calls: does entering the kernel erase it?
 *   MB_GAP_FILE=n (0): n times open, read and close a small /sys file (libc + kernel file code);
 *   MB_SLEEP_MS=T (0): sleep T ms: does the state survive idle time?
 * MB_PRETRAIN=0 with MB_CODE=fixed: only earlier processes ran the same code at the same address
 * (the priming run and earlier runs of the same measurement): does training survive across
 * processes? MB_CODE=fresh with MB_PRETRAIN=0 is the untrained reference.
 * The counters are opened (m1roi_open) before any of this: opening them (perf_event_open and
 * /sys reads) between training and the ROI erased most of the training in the first tests.
 * Parameters: MB_PAIRS (16), MB_ITERS (256), MB_PRETRAIN (1), MB_FLUSH (0, <= 4096),
 * MB_FLUSH_ITERS (64), MB_GAP_SYSCALLS (0), MB_GAP_FILE (0), MB_SLEEP_MS (0), MB_CODE (fixed),
 * MB_CODE_OFF (0). */
#include "jit_a64.h"
#include <time.h>
#include <sys/syscall.h>
#include "mdp_kernel.h"
#include "common.h"

static mdp_pairs_fn fn;
static uint64_t *slots, **P;

__attribute__ ((noinline))
uint64_t loop(uint64_t iters) {
  return fn(iters, slots, P);
}

int main(void) {
  long n = mb_int("MB_PAIRS", 16), iters = mb_int("MB_ITERS", 256);
  long pretrain = mb_int("MB_PRETRAIN", 1), flush = mb_int("MB_FLUSH", 0);
  long flush_iters = mb_int("MB_FLUSH_ITERS", 64), sleep_ms = mb_int("MB_SLEEP_MS", 0);
  long gap_sys = mb_int("MB_GAP_SYSCALLS", 0), gap_file = mb_int("MB_GAP_FILE", 0);
  if (n < 1 || n > 4096 || iters < 1 || flush < 0 || flush > 4096 || sleep_ms < 0) mb_die("bad parameters");
  mdp_pairs_tables(&slots, &P);
  jit_default_code = "fixed";
  jit_open(4 * (5 * n + 64));
  fn = mdp_gen_pairs(n, 1);
  mdp_pairs_fn fl = 0;
  uint64_t *fslots, **fP;
  if (flush) {
    mdp_pairs_tables(&fslots, &fP);
    jit_open_at(4 * (5 * flush + 64), 0, 0);         /* always a fresh address */
    fl = mdp_gen_pairs(flush, 1);
  }
  m1roi_open();                                     /* counters opened before training */
  if (pretrain) fn(iters, slots, P);
  if (flush) fl(flush_iters, fslots, fP);
  for (long i = 0; i < gap_sys; i++) syscall(SYS_getppid);
  for (long i = 0; i < gap_file; i++) {
    FILE *f = fopen("/sys/bus/event_source/devices/apple_firestorm_pmu/type", "r");
    int t; if (f) { if (fscanf(f, "%d", &t) != 1) t = 0; fclose(f); }
  }
  if (sleep_ms) { struct timespec ts = { sleep_ms / 1000, (sleep_ms % 1000) * 1000000L }; nanosleep(&ts, 0); }
  ROI_BEGIN();
  uint64_t r = loop(iters);
  ROI_END();
  volatile uint64_t sink = r; (void)sink;
  return 0;
}