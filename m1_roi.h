#ifndef M1_ROI_H
#define M1_ROI_H
/* ROI_BEGIN()/ROI_END() for ARM64 Linux (the Apple M1 under Asahi): count hardware events
 * around the region of interest only, with perf_event_open, user mode only.
 *
 * Which events: the environment variable M1ROI_EVENTS, a comma-separated list of raw
 * apple_firestorm_pmu event numbers (default: 0x02,0x8c,0x8d,0xcb). All events are opened
 * as one group, so they start and stop together. Keep a group to 4 or fewer events, or
 * the kernel may multiplex it ("multiplexed":1 in the output: do not trust those counts).
 *
 *   0x02 cycles  0x8c instructions retired  0x8d branches retired
 *   0xcb branch mispredicts  0xbf L1D load misses
 *   (raw numbers from the Asahi PMU driver, drivers/perf/apple_m1_cpu_pmu.c)
 *
 * Cold or warm: the environment variable M1ROI_WARMUP (default 0) is the number of
 * uncounted warm-up passes. With M1ROI_WARMUP=N, the code between ROI_BEGIN() and
 * ROI_END() runs N times with the counters off (filling the caches and training the
 * branch predictor), then once more counted. ROI_END() jumps back to ROI_BEGIN() with
 * longjmp, so no benchmark source changes. Caution: a region that changes its own input
 * (CRm sorts randArr in place) gets a different input on the counted pass.
 *
 * ROI_END() prints one line to stdout:
 *   M1ROI {"cpu":7,"multiplexed":0,"warmup":0,"events":{"0x02":12345,...}}
 * Run the benchmark pinned to a Firestorm core (taskset -c 7); run_m1.sh does that.
 */
#include <linux/perf_event.h>
#include <setjmp.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/ioctl.h>
#include <sys/syscall.h>
#include <unistd.h>

/* The benchmarks build with --std=c99, which hides syscall() in <unistd.h>. */
long syscall(long number, ...);

#define M1ROI_MAXEV 8

static int m1roi_lead = -1, m1roi_nev = 0;
static char m1roi_names[M1ROI_MAXEV][16];
static int m1roi_warm = 0, m1roi_pass = 0;   /* warm-up passes asked for, passes done */
static jmp_buf m1roi_jb;                     /* where ROI_END() jumps back for a warm-up pass */

static void m1roi_fail(const char *what) {
  fprintf(stderr, "M1ROI error: %s\n", what);
  exit(3);
}

static int m1roi_pmu_type(void) {
  FILE *f = fopen("/sys/bus/event_source/devices/apple_firestorm_pmu/type", "r");
  int t = -1;
  if (f) { if (fscanf(f, "%d", &t) != 1) t = -1; fclose(f); }
  return t;
}

static void m1roi_open(void) {
  const char *w = getenv("M1ROI_WARMUP");
  m1roi_warm = w && *w ? atoi(w) : 0;
  if (m1roi_warm < 0) m1roi_warm = 0;
  const char *env = getenv("M1ROI_EVENTS");
  char evs[256];
  snprintf(evs, sizeof evs, "%s", env && *env ? env : "0x02,0x8c,0x8d,0xcb");
  int type = m1roi_pmu_type();
  if (type < 0) m1roi_fail("no apple_firestorm_pmu in /sys/bus/event_source/devices");
  for (char *tok = strtok(evs, ","); tok && m1roi_nev < M1ROI_MAXEV; tok = strtok(NULL, ",")) {
    struct perf_event_attr a;
    memset(&a, 0, sizeof a);
    a.type = type;
    a.size = sizeof a;
    a.config = strtoul(tok, NULL, 0);
    a.disabled = m1roi_lead < 0;          /* the group leader starts disabled */
    a.exclude_kernel = 1;
    a.exclude_hv = 1;
    a.read_format = PERF_FORMAT_GROUP | PERF_FORMAT_TOTAL_TIME_ENABLED | PERF_FORMAT_TOTAL_TIME_RUNNING;
    int fd = syscall(SYS_perf_event_open, &a, 0, -1, m1roi_lead, 0);
    if (fd < 0) m1roi_fail("perf_event_open failed (is this a Firestorm core? try taskset -c 7)");
    if (m1roi_lead < 0) m1roi_lead = fd;
    snprintf(m1roi_names[m1roi_nev++], sizeof m1roi_names[0], "%s", tok);
  }
  if (m1roi_lead < 0) m1roi_fail("M1ROI_EVENTS is empty");
}

/* Called right after ROI_BEGIN()'s setjmp, on every pass. Counts only on the last pass. */
static void m1_roi_begin(void) {
  if (m1roi_lead < 0) m1roi_open();
  if (m1roi_pass < m1roi_warm) return;    /* a warm-up pass: counters stay off */
  ioctl(m1roi_lead, PERF_EVENT_IOC_RESET, PERF_IOC_FLAG_GROUP);
  ioctl(m1roi_lead, PERF_EVENT_IOC_ENABLE, PERF_IOC_FLAG_GROUP);
}

/* Kept out of line and opaque to gcc (noinline, noipa). When it was inlined, gcc saw the
 * longjmp path, where the region's result is never used, and deleted the warm-up call to
 * a side-effect-free loop() (found in MI's scalar build; MC, CS1, CS3, ED1, EF, EI, EM1,
 * EM5 and CCm had no warm-up call). The warm-up pass then ran nothing, so "warm" was cold.
 * Now gcc must assume this function returns and the result is used, so the call stays. */
__attribute__((noinline, noipa))
static void m1_roi_end(void) {
  if (m1roi_pass < m1roi_warm) {          /* end of a warm-up pass: run the region again */
    m1roi_pass++;
    longjmp(m1roi_jb, 1);
  }
  ioctl(m1roi_lead, PERF_EVENT_IOC_DISABLE, PERF_IOC_FLAG_GROUP);
  uint64_t buf[3 + M1ROI_MAXEV];
  if (read(m1roi_lead, buf, sizeof buf) < (ssize_t)((3 + m1roi_nev) * 8)) m1roi_fail("read failed");
  if (buf[2] == 0)                        /* time_running: the counters never ran */
    fprintf(stderr, "M1ROI warning: counters did not run (not on a Firestorm core? use taskset -c 7)\n");
  unsigned cpu = 0;                       /* getcpu via syscall: bench.c includes stdio.h */
  syscall(SYS_getcpu, &cpu, NULL, NULL);  /* before us, so _GNU_SOURCE would come too late */
  printf("M1ROI {\"cpu\":%u,\"multiplexed\":%d,\"warmup\":%d,\"events\":{", cpu, buf[1] != buf[2], m1roi_warm);
  for (int i = 0; i < m1roi_nev; i++)
    printf("%s\"%s\":%llu", i ? "," : "", m1roi_names[i], (unsigned long long)buf[3 + i]);
  printf("}}\n");
  fflush(stdout);
}

#endif
