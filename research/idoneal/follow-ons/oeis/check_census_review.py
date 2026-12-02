"""Compare a multiplicity census with direct integer triples through its maxima."""
import csv
import sys
from math import isqrt
from pathlib import Path


def check(path):
    with path.open() as f:
        rows = list(csv.DictReader(f))
    cap = max(int(row['k']) for row in rows) + 1
    if cap > 255:
        raise ValueError('A byte must hold the overflow bin.')
    limit = max([200000] + [int(row[key]) for row in rows
                           for key in ('strict_max', 'weak_max') if row[key]])
    increment = bytes(min(k + 1, cap) for k in range(256))
    for name, delta in [('strict', 1), ('weak', 0)]:
        counts = bytearray(limit + 1)
        for a in range(1, isqrt(limit // 3) + 1):
            for b in range(a + delta, isqrt(limit + a*a) - a + 1):
                step = a + b
                start = a*b + step*(b + delta)
                counts[start::step] = counts[start::step].translate(increment)
        lo, hi, number = [0]*cap, [0]*cap, [0]*cap
        for n in range(1, limit + 1):
            k = counts[n]
            if k < cap:
                if number[k] == 0:
                    lo[k] = n
                hi[k] = n
                number[k] += 1
        for row in rows:
            k = int(row['k'])
            want = tuple(int(row[name+'_'+f] or 0) for f in ('min', 'max', 'count'))
            assert (lo[k], hi[k], number[k]) == want, (name, k, want)
        print(f'{name}: {len(rows)} rows match direct counts through {limit}.')


if __name__ == '__main__':
    check(Path(sys.argv[1]))
