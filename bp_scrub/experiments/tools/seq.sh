#!/bin/bash
# Experiment driver (runs ON the M1, inside the experiment work folder).
#   seq.sh TAG STEP...
# STEP forms:
#   NAME[@W][xR]     run bin/NAME, M1ROI_WARMUP=W (default 0), R times (default 1), pinned to CPU 7
#   sleep:S          sleep S seconds (CPU 7 idle)
#   scrub[:ARGS][xR] run bin/bp_scrub ARGS (pinned to CPU 7), R times; ARGS words separated by ','
#   cmd:WORDS        run an arbitrary program pinned to CPU 7 (words separated by ',')
# The caller holds the lab lock: flock /var/lib/m1lab/runner.lock ./seq.sh ...
# One output line per counted run:
#   TAG step# NAME W rep mispredicts cycles instructions branches pd
# pd = how many times CPU 7 entered the "CPU PD" (power-down) idle state since the previous line.
set -u
TAG=$1; shift
CPU=${CPU:-7}
PD=/sys/devices/system/cpu/cpu$CPU/cpuidle/state1/usage
pd0=$(cat $PD); T0=$(date +%s.%N)
n=0
for st in "$@"; do
  n=$((n + 1))
  case $st in
    sleep:*) sleep "${st#sleep:}"; continue ;;
    cmd:*) w=${st#cmd:}; taskset -c $CPU ${w//,/ } > /dev/null 2>&1; continue ;;
  esac
  reps=1; body=$st
  if [[ $st =~ ^(.*)x([0-9]+)$ ]]; then body=${BASH_REMATCH[1]}; reps=${BASH_REMATCH[2]}; fi
  if [[ $body == scrub* ]]; then
    a=${body#scrub}; a=${a#:}
    for ((r = 0; r < reps; r++)); do taskset -c $CPU ./bin/bp_scrub ${a//,/ } > /dev/null; done
    continue
  fi
  name=${body%@*}; w=0; [[ $body == *@* ]] && w=${body#*@}
  for ((r = 1; r <= reps; r++)); do
    line=$(M1ROI_WARMUP=$w taskset -c $CPU ./bin/$name | grep '^M1ROI ')
    p=$(cat $PD)
    c=$(sed -E 's/.*"cpu":([0-9]+).*"0x02":([0-9]+),"0x8c":([0-9]+),"0x8d":([0-9]+),"0xcb":([0-9]+).*/\5 \2 \3 \4 \1/' <<< "$line")
    echo "$TAG $n $name $w $r $c $((p - pd0))"
    pd0=$p
  done
done
echo "# $TAG locked-time-s $(echo "$(date +%s.%N) - $T0" | bc)"
