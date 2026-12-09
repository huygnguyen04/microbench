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
#
# Branch predictor scrub (default on): the Firestorm branch predictor keeps what it learned
# across processes (indexed by virtual address, no process tag; it also survives idle), so a
# benchmark's mispredicts used to depend on what ran on CPU 7 before it (CCh cold: 20K-46K).
# Before EVERY counted run, bp_scrub/bp_scrub runs pinned to the same CPU (about 45 ms): it
# overwrites the predictor with 17 M branches of unrelated code and leaves it in a fixed state,
# so each counted run starts from the same predictor state. Recorded in the JSON as "scrub".
#   M1_SCRUB=0 ./run_m1.sh ED1        # old behavior: no scrub (the JSON says "scrub": false)
#   M1_SCRUB_ARGS="..."               # bp_scrub arguments (default: none = its validated defaults)
#
# Priming run (default on): right after the build, the benchmark runs once uncounted and its
# output is thrown away, so no counted run is the first run of a freshly built binary (that
# run was often slower: colder L2/system cache, first mappings; results/REPEATABILITY.md).
# Every counted cold run is then "a fresh process, after the scrub, of a binary that has run
# before". Recorded in the JSON as "priming_run".
#   M1_PRIME=0 ./run_m1.sh ED1        # no priming run (the JSON says "priming_run": false)
#
# Parameterized benchmarks (those that include jit_a64.h, e.g. MDP_*, WIN_*): MB_* environment
# variables set the parameters and are recorded in the JSON as "params". run_sweep_m1.sh runs a
# whole sweep (DIR/sweep.txt) through this script.
#   M1_TAG=n64 MB_PAIRS=64 ./run_m1.sh MDP_capacity   # -> results/MDP_capacity.n64.json
#   M1_GROUPS="1 4" ./run_m1.sh ED1                   # only counter groups 1 and 4 (see EVGROUPS)
# Their loop.s also holds the disassembly of the code generated at run time (MB_DUMP).
set -euo pipefail

DIR=${1:?usage: ./run_m1.sh DIR [REPS] [WARMUP]}
DIR=${DIR%/}
REPS=${2:-5}
WARMUP=${3:-0}
[[ "$WARMUP" =~ ^[0-9]+$ ]] || { echo "WARMUP must be a number of passes, got $WARMUP" >&2; exit 2; }
# Sweep points (benchmarks that read MB_* parameters, see jit_a64.h): M1_TAG=name writes
# results/<DIR>.<name>.json (.warm.json, .loop.s) instead, so points do not overwrite each other.
TAG=${M1_TAG:-}
[[ -z "$TAG" || "$TAG" =~ ^[A-Za-z0-9_.+=-]+$ ]] || { echo "M1_TAG may only contain letters, digits and _.+=-" >&2; exit 2; }
BASE=$DIR${TAG:+.$TAG}
OUT=$BASE; [ "$WARMUP" -gt 0 ] && OUT=$BASE.warm
CPU=${M1_CPU:-7}
LOCK=/var/lib/m1lab/runner.lock
SCRUB=${M1_SCRUB:-1}
[[ "$SCRUB" =~ ^[01]$ ]] || { echo "M1_SCRUB must be 0 or 1, got $SCRUB" >&2; exit 2; }
SCRUB_ARGS=${M1_SCRUB_ARGS:-}
PRIME=${M1_PRIME:-1}
[[ "$PRIME" =~ ^[01]$ ]] || { echo "M1_PRIME must be 0 or 1, got $PRIME" >&2; exit 2; }
export M1_PRIME_USED=$PRIME

cd "$(dirname "$0")"
[ -f "$DIR/bench.c" ] || { echo "no $DIR/bench.c" >&2; exit 2; }

# Take the lock once for the whole measurement (re-run this script under flock).
if [ -z "${M1ROI_LOCKED:-}" ] && [ -e "$LOCK" ]; then
  M1ROI_LOCKED=1 exec flock "$LOCK" "$0" "$@"
fi

# Nine counter groups of at most 4 events, so the kernel never multiplexes them. Every group
# has 0x02 cycles and 0x8c instructions; the JSON takes those two from the first group.
#   1: 0x8d branches, 0xcb branch mispredicts      2: 0xbf L1D load misses
#   3: 0xc0 L1D store misses, 0xa8 L1D writebacks (64-byte units)
#   4: 0xdb L1I demand misses, 0xc4 memory-order violations
#   5: 0xc5 conditional mispredicts, 0xc6 indirect mispredicts (incl. returns; 0xc5 + 0xc6 = 0xcb)
#   6: 0xc8 return mispredicts, 0xca indirect-call mispredicts (both are part of 0xc6)
#   7: 0x90 taken branches, 0x08 data page-table walks (= L2 TLB data misses)
#   8: 0x95 integer loads, 0x96 integer stores     9: 0x98 SIMD/FP loads, 0x99 SIMD/FP stores
# Each event was validated against a known count: see results/COUNTERS.md, which also lists
# which events can share a group (e.g. at most 3 of the branch/miss/load-store-type events,
# which all need counters 5-7; only one of 0x96, 0x97, 0x9a, 0x9b, 0x01, which need counter 7).

EVGROUPS=("0x02,0x8c,0x8d,0xcb" "0x02,0x8c,0xbf"
          "0x02,0x8c,0xc0,0xa8" "0x02,0x8c,0xdb,0xc4" "0x02,0x8c,0xc5,0xc6" "0x02,0x8c,0xc8,0xca"
          "0x02,0x8c,0x90,0x08" "0x02,0x8c,0x95,0x96" "0x02,0x8c,0x98,0x99")
# M1_GROUPS="1 2 4": measure only these groups (numbered as above), e.g. for long sweeps.
if [ -n "${M1_GROUPS:-}" ]; then
  SEL=(); for i in $M1_GROUPS; do
    [[ "$i" =~ ^[1-9]$ ]] && [ "$i" -le "${#EVGROUPS[@]}" ] || { echo "M1_GROUPS: no group $i" >&2; exit 2; }
    SEL+=("${EVGROUPS[$((i - 1))]}"); done
  EVGROUPS=("${SEL[@]}")
fi
export M1_EVGROUPS="${EVGROUPS[*]}"   # for the checks below: every event of every group

mkdir -p results
(cd "$DIR" && make -s clean && make -s)
# The exact compile line (with any per-directory flags), recorded in the JSON.
export M1_BUILD_CMD=$(cd "$DIR" && make -n -B bench | grep -- '-o bench' | tail -1)
{
  objdump -d --no-show-raw-insn --disassemble=loop "$DIR/bench" | sed -n '/<loop>:/,$p'
  echo
  echo "== calls in main(), in order: the counted loop comes right after two __ioctl (reset, start) and right before m1_roi_end (stop) =="
  objdump -d --no-show-raw-insn --disassemble=main "$DIR/bench" | grep -E '\sbl\s' | sed 's/^ *[0-9a-f]*:\s*//'
} > "results/$BASE.loop.s"
# Benchmarks that generate their code at run time (jit_a64.h): one extra uncounted run with
# MB_DUMP writes that code, disassembled here (long code: the first 1,500 and last 300 lines).
if grep -q 'jit_a64.h' "$DIR/bench.c"; then
  DUMP=$(mktemp); rm -f "$DUMP"
  (cd "$DIR" && MB_DUMP="$DUMP" M1ROI_EVENTS="${EVGROUPS[0]}" taskset -c "$CPU" ./bench > /dev/null 2>&1) \
    || { echo "$DIR: the code-dump run failed" >&2; exit 3; }
  {
    echo
    echo "== generated code, as it runs (offsets from the start of each generated region; parameters: $(env | grep '^MB_' | sort | tr '\n' ' ')) =="
    objdump -D -b binary -maarch64 "$DUMP" | sed -n '/<.data>:/,$p' > "$DUMP.s"
    if [ "$(wc -l < "$DUMP.s")" -gt 1800 ]; then
      head -1500 "$DUMP.s"; echo "... ($(wc -l < "$DUMP.s") lines; middle omitted) ..."; tail -300 "$DUMP.s"
    else cat "$DUMP.s"; fi
  } >> "results/$BASE.loop.s"
  rm -f "$DUMP" "$DUMP.s"
fi

# Build the scrub once (static, non-PIE, so its code region covers the benchmarks' addresses).
export M1_SCRUB_DESC=""
if [ "$SCRUB" = 1 ]; then
  [ -f bp_scrub/bp_scrub.c ] && [ -f bp_scrub/gen_scrub.py ] || { echo "no bp_scrub/ (set M1_SCRUB=0 to measure without it)" >&2; exit 2; }
  # About 2 s; skipped when the binary is newer than both sources.
  if [ ! -x bp_scrub/bp_scrub ] || [ bp_scrub/bp_scrub.c -nt bp_scrub/bp_scrub ] || [ bp_scrub/gen_scrub.py -nt bp_scrub/bp_scrub ]; then
    python3 bp_scrub/gen_scrub.py > bp_scrub/scrub_code.S
    gcc -O2 -static bp_scrub/scrub_code.S bp_scrub/bp_scrub.c -o bp_scrub/bp_scrub
  fi
  # Run it once now: checks it works, and its timing goes into the JSON.
  M1_SCRUB_DESC=$(BP_SCRUB_VERBOSE=1 taskset -c "$CPU" ./bp_scrub/bp_scrub $SCRUB_ARGS 2>&1 >/dev/null)
fi

# Priming run: once, uncounted (output discarded), same CPU, same warm-up setting, after a scrub.
if [ "$PRIME" = 1 ]; then
  [ "$SCRUB" = 1 ] && taskset -c "$CPU" ./bp_scrub/bp_scrub $SCRUB_ARGS
  (cd "$DIR" && M1ROI_EVENTS="${EVGROUPS[0]}" M1ROI_WARMUP="$WARMUP" taskset -c "$CPU" ./bench > /dev/null) \
    || { echo "$DIR: priming run failed" >&2; exit 3; }
fi

RAW=$(mktemp)
trap 'rm -f "$RAW"' EXIT
for g in "${EVGROUPS[@]}"; do
  for ((r = 0; r < REPS; r++)); do
    # Scrub right before each counted run, on the same CPU: every run starts from the same
    # branch predictor state, whatever ran before (other benchmarks, the other counter group).
    [ "$SCRUB" = 1 ] && taskset -c "$CPU" ./bp_scrub/bp_scrub $SCRUB_ARGS
    line=$(cd "$DIR" && M1ROI_EVENTS="$g" M1ROI_WARMUP="$WARMUP" taskset -c "$CPU" ./bench | grep '^M1ROI ' || true)
    [ -n "$line" ] || { echo "$DIR: no M1ROI line (did the ROI run?)" >&2; exit 3; }
    echo "$g ${line#M1ROI }" >> "$RAW"
  done
done

python3 - "$DIR" "$REPS" "$RAW" "$WARMUP" "$OUT" <<'EOF'
import json, os, platform, statistics, subprocess, sys
d, reps, raw, warmup, outname = sys.argv[1], int(sys.argv[2]), sys.argv[3], int(sys.argv[4]), sys.argv[5]
# JSON key of each raw event (validated in results/COUNTERS.md). The first five keep their
# old names and meaning; an event not listed here is stored under its raw number.
NAMES = {'0x02': 'cycles', '0x8c': 'instructions', '0x8d': 'branches',
         '0xcb': 'branch_mispredicts', '0xbf': 'l1d_load_misses',
         '0xc0': 'l1d_store_misses',          # store instructions that miss L1D (non-speculative)
         '0xa8': 'l1d_writebacks',            # dirty data written back from L1D, in 64-byte halves
         '0xdb': 'l1i_demand_misses',         # fetches that miss L1I (prefetched lines not counted)
         '0xc4': 'mem_order_violations',      # a load ran before an older store to its address
         '0xc5': 'cond_mispredicts',          # b.cond, cbz/cbnz, tbz/tbnz
         '0xc6': 'indirect_mispredicts',      # br, blr and ret; cond + indirect = branch_mispredicts
         '0xc8': 'return_mispredicts',        # ret (part of indirect_mispredicts)
         '0xca': 'indirect_call_mispredicts', # blr (part of indirect_mispredicts)
         '0x90': 'taken_branches',
         '0x08': 'data_table_walks',          # data page-table walks = L2 TLB data misses
         '0x95': 'int_loads', '0x96': 'int_stores',      # load/store instructions (ldp = 1)
         '0x98': 'simd_loads', '0x99': 'simd_stores'}    # SIMD and FP (q, d, s registers)
want_groups = os.environ.get('M1_EVGROUPS', '').split()
runs = {}            # event name -> counts, one per run
owner = {}           # event name -> the group it is taken from (cycles, instructions: the first)
cpus, mux, warms = set(), False, set()
groups = []
nruns = {}           # group -> number of runs seen
for ln in open(raw):
    g, js = ln.split(' ', 1)
    r = json.loads(js)
    cpus.add(r['cpu'])
    mux |= bool(r['multiplexed'])
    warms.add(r.get('warmup', 0))
    if g not in groups:
        groups.append(g)
    nruns[g] = nruns.get(g, 0) + 1
    for ev, n in r['events'].items():
        name = NAMES.get(ev, ev)
        if owner.setdefault(name, g) == g:
            runs.setdefault(name, []).append(n)
# Refuse to save a results file that cannot be trusted: every event of every group asked
# for (EVGROUPS), each with one count per run.
want_cpu = int(os.environ.get('M1_CPU', '7'))
want_names = []
for g in want_groups or groups:
    for ev in g.split(','):
        if NAMES.get(ev, ev) not in want_names:
            want_names.append(NAMES.get(ev, ev))
problems = [f'missing event {n} (got {sorted(runs)})' for n in want_names
            if len(runs.get(n, [])) != reps]
problems += [f'group {g} ran {nruns.get(g, 0)} times, expected {reps}' for g in want_groups
             if nruns.get(g, 0) != reps]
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
    # the "**Original description:**" line of DIR/README.md (it replaced desc.txt)
    'desc': next((l.split('**Original description:**', 1)[1].strip()
                  for l in open(os.path.join(d, 'README.md'), encoding='utf-8')
                  if l.startswith('**Original description:**')), ''),
    'machine': {'host': platform.node(), 'kernel': platform.release(), 'cpus': sorted(cpus),
                'cpu_khz': int(freq) if freq and freq.isdigit() else None,
                'gcc': sh("gcc --version | head -1")},
    'build': os.environ.get('M1_BUILD_CMD') or 'make (see make.rules)',
    'reps': reps,
    'warmup': warmup,
    # sweep point name (M1_TAG) and the benchmark's MB_* parameters (jit_a64.h); empty if none
    'tag': os.environ.get('M1_TAG', ''),
    'params': {k: v for k, v in sorted(os.environ.items()) if k.startswith('MB_')},
    # Branch predictor scrub before every counted run (M1_SCRUB, default 1): bp_scrub's
    # arguments ("" = its validated defaults) and its own report of what it ran and how long.
    'scrub': os.environ.get('M1_SCRUB', '1') == '1',
    'priming_run': os.environ.get('M1_PRIME_USED', '0') == '1',
    'scrub_params': ({'cmd': ('taskset -c %s bp_scrub/bp_scrub %s' % (os.environ.get('M1_CPU', '7'),
                                                                     os.environ.get('M1_SCRUB_ARGS', ''))).strip(),
                      'report': os.environ.get('M1_SCRUB_DESC', '')}
                     if os.environ.get('M1_SCRUB', '1') == '1' else None),
    'counter_groups': groups,
    # raw event number -> its key in median/runs (results/COUNTERS.md says what each counts)
    'event_names': {ev: NAMES.get(ev, ev) for g in groups for ev in g.split(',')},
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
      f"  L1D load misses {m.get('l1d_load_misses', 0):.0f}  (cpu {sorted(cpus)}, multiplexed {mux}, scrub {out['scrub']})")
rest = [k for k in m if k not in ('cycles', 'instructions', 'branches', 'branch_mispredicts', 'l1d_load_misses')]
if rest:
    print('  ' + '  '.join(f'{k} {m[k]:.0f}' for k in rest))
EOF
