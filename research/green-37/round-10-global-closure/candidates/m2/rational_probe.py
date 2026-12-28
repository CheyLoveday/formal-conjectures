#!/usr/bin/env python3
"""Probe the integer zero-sum graph as a rational graph, not modulo 5.

Coordinates of P_0, P_(1/2), P_1 are stored as integer numerators with
 denominators 1,2,1 respectively. All sampled chain masses use the genuine
B-uniform, then uniform-in-fibers law. Floating point is used only for this
 diagnostic entropy screen, never for an exact certificate.
"""
import json
import math
from collections import defaultdict
from fractions import Fraction

G0 = json.load(open("source_graph_m6.json"))
G = [tuple(tuple(row) for row in triple) for triple in G0]
T = (Fraction(0), Fraction(1, 2), Fraction(1))
DEN = (1, 2, 1)
N = len(G)
LOGM = math.log(64)


def vadd(x, y):
    return tuple(a + b for a, b in zip(x, y))


def vscale(c, x):
    return tuple(c * a for a in x)


def direction(line):
    x, y, _ = line
    return tuple(b - a for a, b in zip(x, y))


def projection_numerator(line, k):
    x, y, _ = line
    if k == 0:
        return x
    if k == 1:
        return vadd(x, y)  # P_(1/2), numerator denominator 2
    if k == 2:
        return y
    raise ValueError(k)


P = [[projection_numerator(g, k) for k in range(3)] for g in G]
DIR = [direction(g) for g in G]


def entropy(dist):
    return -sum(p * math.log(p) for p in dist.values() if p) / LOGM


def chain_indices(s, v):
    bs, bv = defaultdict(list), defaultdict(list)
    for i in range(N):
        bs[P[i][s]].append(i)
        bv[P[i][v]].append(i)
    return bs, bv


def run_orientation(s, u, v, r, coefficients):
    bs, bv = chain_indices(s, v)
    q = defaultdict(float)
    ys = {c: defaultdict(float) for c in coefficients}
    joints = {c: defaultdict(float) for c in coefficients}
    ws = {c: defaultdict(float) for c in coefficients}
    zlaw = defaultdict(float)
    habc = math.log(N) / LOGM
    recovery_count = 0
    direction_decode = {DIR[i]: i for i in range(N)}
    assert len(direction_decode) == N
    join_decode = {(P[i][s], P[i][v]): i for i in range(N)}
    assert len(join_decode) == N
    pair_uz = {(P[i][s], P[i][r]) for i in range(N)}
    pair_xz = {(P[i][u], P[i][r]) for i in range(N)}
    assert len(pair_uz) == len(pair_xz) == N
    for i in range(N):
        zlaw[P[i][r]] += 1 / N
    for ib, b in enumerate(G):
        aids = bs[P[ib][s]]
        cids = bv[P[ib][v]]
        habc += (math.log(len(aids)) + math.log(len(cids))) / (N * LOGM)
        wt = 1 / (N * len(aids) * len(cids))
        vv = P[ib][v]
        for ia in aids:
            xn = P[ia][u]
            q[(xn, vv)] += 1 / (N * len(aids))
            zn = P[ia][r]
            un = P[ib][s]
            for ic in cids:
                dn = DIR[ic]
                for c in coefficients:
                    # Y=X+cD, with integer numerator and fixed denominator.
                    yden = DEN[u] * c.denominator
                    yn = vadd(vscale(c.denominator, xn),
                              vscale(c.numerator * DEN[u], dn))
                    ys[c][yn] += wt
                    lam = c * (T[r] - T[s]) / (T[r] - T[u])
                    wn = vadd(vscale(lam.denominator, un),
                              vscale(lam.numerator * DEN[s], dn))
                    ws[c][wn] += wt
                    joints[c][(zn, wn)] += wt
                    # The exact rational recoveries are proved symbolically from
                    # these defining formulas.  Keep the hot entropy loop integer.
                    assert direction_decode[dn] == ic
                    assert join_decode[(P[ia][s], P[ic][v])] == ib
                    recovery_count += 1
    qv = entropy(q)
    result = {"q": qv, "habc": habc, "x_r": entropy(zlaw), "recovery_count": recovery_count}
    for c in coefficients:
        yv = entropy(ys[c])
        jv = entropy(joints[c])
        wv = entropy(ws[c])
        result[c] = {"y": yv, "z_r": wv, "joint": jv,
                     "w": habc - jv, "b_r": jv - yv,
                     "a_y": habc - yv,
                     "K": result["x_r"] + wv - jv}
    return result


def main():
    assert N == 1024
    assert all(g[0][j] + g[1][j] + g[2][j] == 0 for g in G for j in range(6))
    assert len(set(DIR)) == N
    print("RATIONAL INTEGER-GRAPH PROBE; entropy diagnostics use float64")
    print("projection supports", [len({P[i][k] for i in range(N)}) for k in range(3)])
    coefficients = (Fraction(1), Fraction(2), Fraction(1, 2), Fraction(-1))
    rows = []
    for s in range(3):
        for v in range(3):
            if s == v:
                continue
            for u in range(3):
                if u == s:
                    continue
                r = next(k for k in range(3) if k != s and k != u)
                ans = run_orientation(s, u, v, r, coefficients)
                rows.append((ans["q"], s, u, v, r, ans))
                print("s,u,v,r", [str(T[k]) for k in (s, u, v, r)],
                      "q", round(ans["q"], 9),
                      "profiles", {str(c): {k: round(val, 9) for k, val in ans[c].items()}
                                   for c in coefficients}, flush=True)
    top = max(rows)
    print("MAX q", top[0], "orientation", [str(T[k]) for k in top[1:5]])
    print("TARGET joint<=37/15=2.466666..., w>=8/15=.533333..., K>=1/30")
    print("SCOPE fixed rational three-projection graph only; generic tested slopes are injective")


if __name__ == "__main__":
    main()
