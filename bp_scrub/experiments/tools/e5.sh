#!/bin/bash
# E5: warm-up count sweep for one benchmark B (default CCh), with and without a scrub before each run.
#   SCRUB=passes,chunks[,seed]  REPS=6  B=CCh
cd "$(dirname "$0")"
B=${B:-CCh}; SC=scrub${SCRUB:+:$SCRUB}; R=${REPS:-6}; WS=${WS:-0 1 2 4 8}
S=""
for w in $WS; do ln -sf $B bin/sc_${B}_w$w; ln -sf $B bin/ns_${B}_w$w; done
for ((k = 0; k < R; k++)); do for w in $WS; do S="$S $SC sc_${B}_w$w@$w"; done; done
for w in $WS; do S="$S ns_${B}_w$w@${w}x$R"; done
exec flock /var/lib/m1lab/runner.lock ./seq.sh ${TAG:-E5} $S
