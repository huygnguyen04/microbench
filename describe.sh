#!/bin/bash
# One line per benchmark: its name and the title of its README.md.

for d in */; do
  [ -f "$d/README.md" ] || continue
  echo -n `basename $d`
  for ((i=0; i< (18 - ${#d}); i++)){ echo -n "-"; }
  head -1 "$d/README.md" | sed 's/^# [^:]*: *//'
done
