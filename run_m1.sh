#!/bin/bash
# Build one benchmark directory and measure its ROI on the M1. Runs ON the M1 (Asahi Linux).
#
#   ./run_m1.sh ED1        # cold: 5 runs per counter group (default)
#   ./run_m1.sh ED1 9      # cold: 9 runs per counter group
#   ./run_m1.sh ED1 5 1    # warm: 1 uncounted warm-up pass before the counted one
#
# Cold writes results/<DIR>.json; warm writes results/<DIR>.warm.json, so a warm run never
# replaces the cold result. Both hold the counter medians, every run, and "warmup" (the
# number of warm-up passes). Also writes results/<DIR>.loop.s (disassembly of loop() and
# the order of the calls in main(), to check what gcc kept).
# Pinned to Firestorm CPU 7 and run under the m1lab runner lock, so it never overlaps
# a queued m1lab job. From another machine, use measure_on_m1.sh instead.
set -euo pipefail

DIR=${1:?usage: ./run_m1.sh DIR [REPS] [WARMUP]}
DIR=${DIR%/}
REPS=${2:-5}
WARMUP=${3:-0}
[[ "$WARMUP" =~ ^[0-9]+$ ]] || { echo "WARMUP must be a number of passes, got $WARMUP" >&2; exit 2; }
OUT=$DIR; [ "$WARMUP" -gt 0 ] && OUT=$DIR.warm
CPU=${M1_CPU:-7}
LOCK=/var/lib/m1lab/runner.lock

cd "$(dirname "$0")"
[ -f "$DIR/bench.c" ] || { echo "no $DIR/bench.c" >&2; exit 2; }

# Take the lock once for the whole measurement (re-run this script under flock).
if [ -z "${M1ROI_LOCKED:-}" ] && [ -e "$LOCK" ]; then
  M1ROI_LOCKED=1 exec flock "$LOCK" "$0" "$@"
fi

# Two counter groups of at most 4 events, so the kernel never multiplexes them:
#   0x02 cycles, 0x8c instructions, 0x8d branches, 0xcb branch mispredicts, 0xbf L1D load misses
EVGROUPS=("0x02,0x8c,0x8d,0xcb" "0x02,0x8c,0xbf")

mkdir -p results
(cd "$DIR" && make -s clean && make -s)
# The exact compile line (with any per-directory flags), recorded in the JSON.
export M1_BUILD_CMD=$(cd "$DIR" && make -n -B bench | grep -- '-o bench' | tail -1)
{
  objdump -d --no-show-raw-insn --disassemble=loop "$DIR/bench" | sed -n '/<loop>:/,$p'
  echo
  echo "== calls in main(), in order: the counted loop comes right after two __ioctl (reset, start) and before one __ioctl (stop); a copy of loop between _setjmp and __libc_longjmp may or may not appear, both are fine =="
  objdump -d --no-show-raw-insn --disassemble=main "$DIR/bench" | grep -E '\sbl\s' | sed 's/^ *[0-9a-f]*:\s*//'
} > "results/$DIR.loop.s"

RAW=$(mktemp)
trap 'rm -f "$RAW"' EXIT
for g in "${EVGROUPS[@]}"; do
  for ((r = 0; r < REPS; r++)); do
    line=$(cd "$DIR" && M1ROI_EVENTS="$g" M1ROI_WARMUP="$WARMUP" taskset -c "$CPU" ./bench | grep '^M1ROI ' || true)
    [ -n "$line" ] || { echo "$DIR: no M1ROI line (did the ROI run?)" >&2; exit 3; }
    echo "$g ${line#M1ROI }" >> "$RAW"
  done
done

python3 - "$DIR" "$REPS" "$RAW" "$WARMUP" "$OUT" <<'EOF'
import json, os, platform, statistics, subprocess, sys
d, reps, raw, warmup, outname = sys.argv[1], int(sys.argv[2]), sys.argv[3], int(sys.argv[4]), sys.argv[5]
NAMES = {'0x02': 'cycles', '0x8c': 'instructions', '0x8d': 'branches',
         '0xcb': 'branch_mispredicts', '0xbf': 'l1d_load_misses'}
runs = {}            # event name -> counts, one per run
owner = {}           # event name -> the group it is taken from (cycles, instructions: the first)
cpus, mux, warms = set(), False, set()
groups = []
for ln in open(raw):
    g, js = ln.split(' ', 1)
    r = json.loads(js)
    cpus.add(r['cpu'])
    mux |= bool(r['multiplexed'])
    warms.add(r.get('warmup', 0))
    if g not in groups:
        groups.append(g)
    for ev, n in r['events'].items():
        name = NAMES.get(ev, ev)
        if owner.setdefault(name, g) == g:
            runs.setdefault(name, []).append(n)
# Refuse to save a results file that cannot be trusted.
want_cpu = int(os.environ.get('M1_CPU', '7'))
problems = [f'missing event {n} (got {sorted(runs)})' for n in NAMES.values()
            if len(runs.get(n, [])) != reps]
if cpus != {want_cpu}:
    problems.append(f'ran on CPUs {sorted(cpus)}, expected [{want_cpu}]')
if mux:
    problems.append('a counter group was multiplexed')
if warms != {warmup}:
    problems.append(f'asked for {warmup} warm-up passes, the benchmark reported {sorted(warms)}')
if problems:
    sys.exit(f'{d}: not saving results: ' + '; '.join(problems))
def sh(cmd):
    try:
        return subprocess.run(cmd, shell=True, capture_output=True, text=True).stdout.strip()
    except Exception:
        return None
freq = sh("cat /sys/devices/system/cpu/cpu%s/cpufreq/scaling_cur_freq" % os.environ.get('M1_CPU', '7'))
out = {
    'dir': d,
    'desc': open(os.path.join(d, 'desc.txt')).read().strip(),
    'machine': {'host': platform.node(), 'kernel': platform.release(), 'cpus': sorted(cpus),
                'cpu_khz': int(freq) if freq and freq.isdigit() else None,
                'gcc': sh("gcc --version | head -1")},
    'build': os.environ.get('M1_BUILD_CMD') or 'make (see make.rules)',
    'reps': reps,
    'warmup': warmup,
    'counter_groups': groups,
    'multiplexed': mux,
    'median': {k: statistics.median(v) for k, v in runs.items()},
    'runs': runs,
}
with open(os.path.join('results', outname + '.json'), 'w') as f:
    json.dump(out, f, indent=1)
    f.write('\n')
m = out['median']
print(f"{outname}: cycles {m['cycles']:.0f}  instructions {m['instructions']:.0f}  IPC {m['instructions'] / m['cycles']:.2f}"
      f"  branches {m.get('branches', 0):.0f}  mispredicts {m.get('branch_mispredicts', 0):.0f}"
      f"  L1D load misses {m.get('l1d_load_misses', 0):.0f}  (cpu {sorted(cpus)}, multiplexed {mux})")
EOF
