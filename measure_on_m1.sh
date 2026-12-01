#!/bin/bash
# Measure one benchmark directory on the M1 from another machine (Windows Git Bash, Mac, Linux).
#
#   ./measure_on_m1.sh ED1        # 5 runs per counter group
#   ./measure_on_m1.sh ED1 9
#
# Copies this checkout (without .git and results) to a fresh temporary folder on the M1,
# runs run_m1.sh there, copies results/<DIR>.json and results/<DIR>.loop.s back into
# results/ here, and deletes the temporary folder. Needs SSH access to the M1 (Tailscale up);
# host: $M1_HOST (default huy@m1linux).
set -euo pipefail

DIR=${1:?usage: ./measure_on_m1.sh DIR [REPS]}
DIR=${DIR%/}
REPS=${2:-5}
HOST=${M1_HOST:-huy@m1linux}

cd "$(dirname "$0")"
[ -f "$DIR/bench.c" ] || { echo "no $DIR/bench.c" >&2; exit 2; }

REMOTE=$(ssh -o BatchMode=yes "$HOST" 'mktemp -d /tmp/microbench.XXXXXX')
trap 'ssh -o BatchMode=yes "$HOST" "rm -rf $REMOTE" || echo "could not delete $HOST:$REMOTE" >&2' EXIT

tar --exclude=.git --exclude=results --exclude='*/bench' --exclude='*/randArr.h' -cf - . \
  | ssh -o BatchMode=yes "$HOST" "tar -xf - -C $REMOTE"
rm -f "results/$DIR.json" "results/$DIR.loop.s"     # never leave an older result looking new
status=0
ssh -o BatchMode=yes "$HOST" "cd $REMOTE && bash ./run_m1.sh $DIR $REPS" || status=$?

# Copy back whatever exists, even after a failure: the disassembly helps find the cause.
mkdir -p results
ssh -o BatchMode=yes "$HOST" "cd $REMOTE && tar -cf - --ignore-failed-read results/$DIR.json results/$DIR.loop.s 2>/dev/null" \
  | tar -xf - 2>/dev/null || true
for f in "results/$DIR.json" "results/$DIR.loop.s"; do [ -f "$f" ] && echo "saved $f"; done
if [ "$status" -ne 0 ]; then
  echo "run_m1.sh failed on the M1 (exit $status); results/$DIR.json was not written" >&2
  exit "$status"
fi
