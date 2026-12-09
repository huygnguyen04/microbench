#!/bin/bash
# Run a benchmark's parameter sweep on the M1: every line of DIR/sweep.txt is one point, measured
# with run_m1.sh (so: pinned, under the runner lock, scrubbed, primed, medians of REPS runs).
#   ./run_sweep_m1.sh MDP_capacity           # all points
#   ./run_sweep_m1.sh MDP_capacity n16 n64   # only these tags
# sweep.txt: "TAG cold|warm|both MB_X=1 MB_Y=2 ..." per point; "#" comments; directives
#   @reps N (default 5), @groups "1 2 4" (counter groups, see run_m1.sh; default all nine),
#   @per, @default, @cols (used by sweep_table.py only).
# Writes results/DIR.TAG.json (cold), results/DIR.TAG.warm.json (warm, 1 warm-up pass),
# results/DIR.TAG.loop.s; then sweep_table.py writes results/DIR.sweep.md.
set -euo pipefail
cd "$(dirname "$0")"
DIR=${1:?usage: ./run_sweep_m1.sh DIR [TAG...]}; DIR=${DIR%/}; shift
SW="$DIR/sweep.txt"
[ -f "$SW" ] || { echo "no $SW" >&2; exit 2; }
REPS=$(sed -n 's/^@reps[[:space:]]*//p' "$SW" | tail -1); REPS=${REPS:-5}
GROUPS_=$(sed -n 's/^@groups[[:space:]]*//p' "$SW" | tail -1)
fail=0
while read -r tag kind params; do
  case "$tag" in ''|'#'*|'@'*) continue ;; esac
  if [ $# -gt 0 ] && ! printf '%s\n' "$@" | grep -qx "$tag"; then continue; fi
  for w in 0 1; do
    { [ "$w" = 0 ] && [ "$kind" = warm ]; } && continue
    { [ "$w" = 1 ] && [ "$kind" = cold ]; } && continue
    if env $params M1_TAG="$tag" M1_GROUPS="$GROUPS_" ./run_m1.sh "$DIR" "$REPS" "$w" > /dev/null; then
      echo "ok   $DIR $tag w$w"
    else
      echo "FAIL $DIR $tag w$w"; fail=1
    fi
  done
done < "$SW"
python3 sweep_table.py "$DIR" || fail=1
exit $fail