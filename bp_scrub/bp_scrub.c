/* bp_scrub: put the branch predictor of the core it runs on (Apple M1 Firestorm) into a fixed,
 * reproducible state that does not depend on what ran on that core before.
 *
 * Why: the Firestorm predictor keeps what it learned across processes (it is indexed by virtual
 * address, without a process tag, and survives the core's idle power-down), and it has a slowly
 * changing global "learning mode" (see REPORT.md): a benchmark started right after other code
 * can see 27K or 55K mispredicts for the same CCh run. Run bp_scrub pinned to the measuring
 * core right before every counted run:
 *
 *   taskset -c 7 ./bp_scrub [PASSES [CHUNKS [SEED [TPASSES [TCHUNKS [BPASSES [CYCLES]]]]]]]
 *
 * Defaults (the validated method; every argument is optional):
 *   PASSES  32    random passes per cycle over the generated code region
 *   CHUNKS  128   1024-branch chunks per random pass, counted from the end of the region
 *                 (128 = the whole region: 131,072 conditional branches, 1 MB of code)
 *   SEED    0x9E3779B97F4A7C15  seed of the random outcome stream (fixed: every scrub is the same);
 *                 0 = take a new seed from the clock
 *   TPASSES 8     training passes per cycle: the last TCHUNKS chunks run with the SAME outcome
 *                 sequence every pass, a pattern the predictor learns; this sets its learning
 *                 mode to a fixed value (without it, a random-only scrub leaves the mode random
 *                 and CCh after the scrub is 41K or 55K at random)
 *   TCHUNKS 16    chunks per training pass (16,384 branches)
 *   BPASSES 0     final passes with every branch going the same way (experiment only; not used)
 *   CYCLES  4     repeats of (PASSES random passes, TPASSES training passes)
 * Total with the defaults: 4 x (32 x 131,072 + 8 x 16,384) = 17.3 M conditional branches,
 * about 45 ms on a Firestorm core at 2.99 GHz. Other values were tested and are NOT equivalent
 * (16 or 64 random passes per cycle, or 2 x 64, gave bimodal results): change them only with
 * the validation in REPORT.md.
 *
 * The region (scrub_code.S, made by gen_scrub.py) is straight-line code of conditional branches
 * whose outcomes are bits of a xorshift64 stream, plus indirect calls and returns; see
 * gen_scrub.py for what each part overwrites. Between random passes bp_scrub also recurses to a
 * random depth (0-127) to overwrite the return stack. Exit status 0; prints nothing unless the
 * environment variable BP_SCRUB_VERBOSE is set.
 *
 * Build (static, non-PIE, like the benchmarks, so the region starts near 0x400000 and covers the
 * benchmarks' hot code addresses; loop() is at 0x400c20 in every benchmark):
 *   python3 gen_scrub.py > scrub_code.S
 *   gcc -O2 -static scrub_code.S bp_scrub.c -o bp_scrub      (scrub_code.S first)
 */
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <time.h>

extern uint64_t scrub_run(const void *entry, uint64_t state, void *const *funcs);
extern void *const scrub_funcs[];
extern const void *const scrub_entries[];
extern const uint64_t scrub_nchunks;

static volatile uint64_t sink;

__attribute__((noinline)) static uint64_t deep(int n, uint64_t x) {
  if (n <= 0) return x;
  x = deep(n - 1, x * 6364136223846793005ULL + 1442695040888963407ULL);
  __asm__ __volatile__("" : "+r"(x));
  return x ^ (uint64_t)n;
}

int main(int argc, char **argv) {
  long passes = argc > 1 ? atol(argv[1]) : 32;
  long chunks = argc > 2 ? atol(argv[2]) : (long)scrub_nchunks;
  uint64_t s = argc > 3 ? strtoull(argv[3], NULL, 0) : 0x9E3779B97F4A7C15ULL;
  long tpasses = argc > 4 ? atol(argv[4]) : 8;
  long tchunks = argc > 5 ? atol(argv[5]) : 16;
  long bpasses = argc > 6 ? atol(argv[6]) : 0;
  long cycles = argc > 7 ? atol(argv[7]) : 4;
  if (chunks < 1 || chunks > (long)scrub_nchunks) chunks = (long)scrub_nchunks;
  if (tchunks < 1 || tchunks > (long)scrub_nchunks) tchunks = 16;
  if (s == 0) {
    struct timespec ts;
    clock_gettime(CLOCK_MONOTONIC, &ts);
    s = (uint64_t)ts.tv_nsec * 0x9E3779B97F4A7C15ULL ^ (uint64_t)ts.tv_sec;
    if (s == 0) s = 1;
  }
  const void *entry = scrub_entries[scrub_nchunks - chunks];
  const void *tentry = scrub_entries[scrub_nchunks - tchunks];
  struct timespec t0, t1;
  clock_gettime(CLOCK_MONOTONIC, &t0);
  for (long c = 0; c < cycles; c++) {
    for (long p = 0; p < passes; p++) {         /* random: overwrite (evict) learned state */
      s = scrub_run(entry, s, scrub_funcs);
      sink = deep((int)(s >> 57), s);
    }
    for (long p = 0; p < tpasses; p++)          /* training: the same pattern every pass */
      sink = scrub_run(tentry, 0x2545F4914F6CDD1DULL, scrub_funcs);
  }
  for (long p = 0; p < bpasses; p++)            /* state 0 stays 0 in xorshift: all biased */
    sink = scrub_run(entry, 0, scrub_funcs);
  clock_gettime(CLOCK_MONOTONIC, &t1);
  if (getenv("BP_SCRUB_VERBOSE"))
    fprintf(stderr, "bp_scrub: %ld cycles x (%ld random passes x %ld chunks + %ld training passes x %ld chunks)"
            " + %ld biased passes = %ld conditional branches in %.2f ms\n",
            cycles, passes, chunks, tpasses, tchunks, bpasses,
            (cycles * (passes * chunks + tpasses * tchunks) + bpasses * chunks) * 1024,
            (t1.tv_sec - t0.tv_sec) * 1e3 + (t1.tv_nsec - t0.tv_nsec) / 1e6);
  return 0;
}
