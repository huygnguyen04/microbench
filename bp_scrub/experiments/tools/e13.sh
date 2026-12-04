#!/bin/bash
# E13: is the learned state indexed by virtual address, with no process tag?
# From a scrubbed state: train CCh (10 runs), then run ONE probe; compare with the same probe right after a scrub.
#   CCh_hi: same code and data, image at +0x10000000;  CCh_lo: same, text moved by 0x11040 bytes
#   CCh_s2: same code at the same address, different data (seed 2)
cd "$(dirname "$0")"
for p in CCh CCh_hi CCh_lo CCh_s2; do ln -sf $p bin/t_${p}_trained; ln -sf $p bin/t_${p}_fresh; done
S=""
for k in 1 2 3; do
  for p in CCh CCh_hi CCh_lo CCh_s2; do
    S="$S scrub CChx10 t_${p}_trained scrub t_${p}_fresh"
  done
done
exec flock /var/lib/m1lab/runner.lock ./seq.sh ${TAG:-E13} $S
