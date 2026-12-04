#!/usr/bin/env python3
"""Print a seq.sh output file grouped by step: step name warmup -> mispredicts of each run.
usage: an.py FILE [--cyc]"""
import sys
from collections import OrderedDict
rows = [l.split() for l in open(sys.argv[1]) if l.startswith(('E', 'V', 'X', 'B', 'T'))]
rows = [r for r in rows if len(r) >= 11 and r[5].isdigit()]
col = 6 if '--cyc' in sys.argv else 5
g = OrderedDict()
for r in rows:
    g.setdefault((int(r[1]), r[2], r[3]), []).append(int(r[col]))
ins = {(r[2]): set() for r in rows}
for r in rows:
    ins[r[2]].add((r[7], r[8]))
for (s, n, w), v in g.items():
    print('%4d %-8s w%s  %s' % (s, n, w, ' '.join(str(x) for x in v)))
print('instructions,branches per program:', {k: sorted(v) for k, v in ins.items()})
pd = sorted(set(r[10] for r in rows))
print('pd values seen:', pd, ' cpus:', sorted(set(r[9] for r in rows)))
