#!/usr/bin/env python3
"""Group seq.sh output by program name (label symlinks), print n, median, min-max of mispredicts
(and cycles with --cyc). Names starting with an uppercase letter that are plain benchmarks are
listed too.  usage: grp.py FILE [prefix]"""
import statistics
import sys
from collections import OrderedDict
pref = sys.argv[2] if len(sys.argv) > 2 and not sys.argv[2].startswith('--') else ''
col = 6 if '--cyc' in sys.argv else 5
g = OrderedDict()
for l in open(sys.argv[1]):
    r = l.split()
    if len(r) < 11 or not r[5].isdigit() or not r[2].startswith(pref):
        continue
    g.setdefault(('%s ' % r[0] if '--tag' in sys.argv else '') + r[2] + '@' + r[3], []).append(int(r[col]))
for k, v in g.items():
    print('%-28s n=%2d  median %7.0f  min-max %6d-%6d  spread %5.1f%%   %s' % (
        k, len(v), statistics.median(v), min(v), max(v), 100.0 * (max(v) - min(v)) / statistics.median(v),
        ' '.join(map(str, v)) if len(v) <= 20 else ''))
