#!/bin/bash
# Post-scrub distribution per scrub configuration and predecessor.
#   e4.sh NAME=SCRUBARGS ...      (SCRUBARGS comma-separated bp_scrub arguments)
# env: ROUNDS (default 4), PREDS (default "CCh CCh_s2 CCh_hi none"), B (measured benchmark, default CCh),
#      NPRED (runs of each predecessor, default 3), TAG
# Predecessor tokens: a binary name (run NPRED times cold), W (CCh warm-1, NPRED times),
#   A (plain random scrub 128 passes), AAAA (plain random scrub 512 passes), none.
cd "$(dirname "$0")"
B=${B:-CCh}; R=${ROUNDS:-4}; PREDS=${PREDS:-CCh CCh_s2 CCh_hi none}; NP=${NPRED:-3}
S=""
for kv in "$@"; do
  c=${kv%%=*}; a=${kv#*=}
  for p in $PREDS; do ln -sf $B bin/m_${c}_$p; done
  for ((k = 0; k < R; k++)); do
    for p in $PREDS; do
      case $p in
        none) ;;
        A) S="$S scrub:128,128,0x9E3779B97F4A7C15,0,16,0,1" ;;
        AAAA) S="$S scrub:512,128,0x9E3779B97F4A7C15,0,16,0,1" ;;
        W) S="$S CCh@1x$NP" ;;
        *) S="$S ${p}x$NP" ;;
      esac
      S="$S scrub:$a m_${c}_$p@${MW:-0}"
    done
  done
done
exec flock /var/lib/m1lab/runner.lock ./seq.sh ${TAG:-E4} $S
