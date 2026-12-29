#!/usr/bin/env python3
"""Search matched-pencil graphs for instances with mixed legal fibre sizes and K_r=0;
also report the pencil-matrix nullity at other slopes (kernel is slope-specific)."""
import itertools, sys
from fractions import Fraction
from math import log2
import sympy as sp
from g1_exact import Chain, Rat, matched_pencils, proj

def nullity(ch, r):
    zs = {}
    Us = {}
    for A in ch.lines:
        z = proj(ch.ring, r, A); U = proj(ch.ring, ch.s, A)
        zs.setdefault(z, len(zs)); Us.setdefault(U, len(Us))
    M = sp.zeros(len(zs), len(Us))
    for A in ch.lines:
        M[zs[proj(ch.ring, r, A)], Us[proj(ch.ring, ch.s, A)]] += 1
    return len(Us) - M.rank(), (len(zs), len(Us))

results = []
for (k, m, mp_, L) in [(4, 2, 2, 4), (5, 2, 2, 5), (6, 2, 3, 6), (5, 3, 2, 6), (4, 3, 3, 6)]:
    for u in [2, 3, 4, 5, 7]:
        for c in [1, 2, 3, Fraction(1, 2), Fraction(3, 2)]:
            for v in [Fraction(L, L + 1), Fraction(L, L - 1), Fraction(L + 1, L), Fraction(2 * L, 2 * L - 1), 2, 3, Fraction(3, 2)]:
                if v == 1 or v == 0:
                    continue
                try:
                    lines, kw = matched_pencils(k, m, mp_, L, v)
                    ch = Chain(lines, ring=Rat(), params=dict(logM=log2(m * mp_)), **kw)
                except Exception as e:
                    continue
                groups = ch.outputs()
                hist = {}
                for o, idx in groups.items():
                    hist[len(idx)] = hist.get(len(idx), 0) + 1
                pZW = ch.dist(lambda st: (st['Zr'], st['Wr']))
                pZ = ch.dist(lambda st: st['Zr']); pW = ch.dist(lambda st: st['Wr'])
                indep = all(p == pZ[z] * pW[w] for (z, w), p in pZW.items())
                nz, shape = nullity(ch, Fraction(3, 2))
                nz2, shape2 = nullity(ch, Fraction(7, 5))
                results.append((k, m, mp_, L, str(u), str(c), str(v), hist, indep, nz, nz2, ch.deg_v and sorted(set(ch.deg_v.values()))))
# print instances with mixed hist
for row in results:
    if len(row[7]) > 1:
        print(row)
print('---- independence always holds?', all(r[8] for r in results), 'of', len(results))
print('---- nullity at r=3/2 and r=7/5 for a few rows:')
for row in results[:6]:
    print(row[:7], 'nullity(3/2)=', row[9], 'nullity(7/5)=', row[10])
