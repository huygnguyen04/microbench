#!/bin/bash
# Validation: measurement blocks of 5 counted CCh runs, each block preceded by a condition.
#   val.sh COND:KIND ...       (blocks run in the order given, all under one lock)
# COND: A = 10 warm runs (CCh, 1 warm-up pass)   B = 10 cold runs of CCh
#       C = 10 runs of CCh with different data (seed 2)   D = idle 60 s
#       E = 512-pass random-only scrub (branch-heavy unrelated code)   F = CS1, CRm, CCa x5 each
#       S = the measured benchmark B, 10 cold runs   W = B, 10 warm runs
# KIND: bc = before (no scrub), cold   bw = before, warm (1 pass)
#       ac = after (bp_scrub before every counted run), cold   aw = after, warm
# env: B (benchmark, default CCh), N (runs per block, default 5), TAG, SCRUB (bp_scrub args, default none = built-in defaults)
cd "$(dirname "$0")"
B=${B:-CCh}; N=${N:-5}; Z=0x9E3779B97F4A7C15; SC=scrub${SCRUB:+:$SCRUB}
S=""
for blk in "$@"; do
  c=${blk%%:*}; k=${blk#*:}
  case $c in
    A) S="$S CCh@1x10" ;;
    B) S="$S CChx10" ;;
    C) S="$S CCh_s2x10" ;;
    D) S="$S sleep:60" ;;
    E) S="$S scrub:512,128,$Z,0,16,0,1" ;;
    F) S="$S CS1x5 CRmx5 CCax5" ;;
    S) S="$S ${B}x10" ;;          # the measured benchmark itself, 10 cold runs
    W) S="$S ${B}@1x10" ;;        # the measured benchmark itself, 10 warm runs
  esac
  l=v_${B}_${c}_$k; ln -sf $B bin/$l
  case $k in
    bc) S="$S ${l}x$N" ;;
    bw) S="$S ${l}@1x$N" ;;
    ac) for ((i = 0; i < N; i++)); do S="$S $SC $l"; done ;;
    aw) for ((i = 0; i < N; i++)); do S="$S $SC $l@1"; done ;;
  esac
done
exec flock /var/lib/m1lab/runner.lock ./seq.sh ${TAG:-V} $S
