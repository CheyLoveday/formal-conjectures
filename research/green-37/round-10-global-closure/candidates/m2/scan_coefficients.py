#!/usr/bin/env python3
"""Scan small rational c on the rational graph's q-maximizing orientation."""
import math
from collections import defaultdict
from fractions import Fraction
import rational_probe as rp

s, u, v, r = 0, 2, 1, 1  # (0,1,1/2); remaining r=1/2
bs, bv = rp.chain_indices(s, v)
q = defaultdict(float)
for ib in range(rp.N):
    aids = bs[rp.P[ib][s]]
    for ia in aids:
        q[(rp.P[ia][u], rp.P[ib][v])] += 1 / (rp.N * len(aids))
print("q", rp.entropy(q), flush=True)


def y_entropy(c):
    dist = defaultdict(float)
    for ib in range(rp.N):
        aids = bs[rp.P[ib][s]]
        cids = bv[rp.P[ib][v]]
        wt = 1 / (rp.N * len(aids) * len(cids))
        for ia in aids:
            xn = rp.P[ia][u]
            for ic in cids:
                dn = rp.DIR[ic]
                yn = rp.vadd(rp.vscale(c.denominator, xn),
                             rp.vscale(c.numerator * rp.DEN[u], dn))
                dist[yn] += wt
    return rp.entropy(dist), len(dist)


def main():
    seen = set()
    values = []
    for den in range(1, 13):
        for num in range(-12, 13):
            if num == 0:
                continue
            c = Fraction(num, den)
            if c in seen or max(abs(c.numerator), c.denominator) > 12:
                continue
            seen.add(c)
            values.append(c)
    values.sort(key=lambda c: (max(abs(c.numerator), c.denominator), abs(c.numerator), c.denominator))
    best = []
    print("coefficient count", len(values), flush=True)
    for i, c in enumerate(values):
        y, support = y_entropy(c)
        best.append((y, c, support))
        if y < 1.9 or i % 20 == 0:
            print(i, "c", c, "y", format(y, ".12f"), "support", support, flush=True)
    best.sort(key=lambda row: row[0])
    print("BEST 30")
    for row in best[:30]:
        print(row[1], format(row[0], ".12f"), "support", row[2])
    print("minimum y-h", format(best[0][0] - 5/3, ".12f"))
    print("DIAGNOSTIC ONLY: float64 entropy; no asymptotic or all-height premise")


if __name__ == "__main__":
    main()
