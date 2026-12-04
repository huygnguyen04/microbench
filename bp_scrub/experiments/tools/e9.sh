#!/bin/bash
# E9: what erases CCh's learned state (no scrub between): idle time, unrelated programs, other benchmarks.
# Each probe: re-train with CChx3, then the event, then one counted CCh run labelled i_/u_.
cd "$(dirname "$0")"
Z=0x9E3779B97F4A7C15
for l in i_none i_s1 i_s10 i_s60 u_py u_find u_CCa u_ED1 u_CCm u_CS1 u_s2x1 u_s2x3 u_hix3; do ln -sf CCh bin/$l; done
S="scrub CChx6"
S="$S CChx3 i_none CChx3 sleep:1 i_s1 CChx3 sleep:10 i_s10 CChx3 sleep:60 i_s60"
S="$S CChx3 cmd:python3,-c,pass u_py CChx3 cmd:find,/usr/lib,-name,nonexistent u_find"
S="$S CChx3 CCax3 u_CCa CChx3 ED1x3 u_ED1 CChx3 CCmx3 u_CCm CChx3 CS1x3 u_CS1"
S="$S CChx3 CCh_s2 u_s2x1 CChx3 CCh_s2x3 u_s2x3 CChx3 CCh_hix3 u_hix3 CChx3 i_none"
exec flock /var/lib/m1lab/runner.lock ./seq.sh ${TAG:-E9} $S
