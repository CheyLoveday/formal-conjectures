#!/usr/bin/env python3
"""Separate replay of the maximizing profile and exported exact posteriors."""
import json
import math
from collections import defaultdict
from fractions import Fraction
from pathlib import Path

root = Path(__file__).resolve().parent
T = json.loads((root / "graph.json").read_text())
C = json.loads((root / "certificate.json").read_text())
P = json.loads((root / "posteriors.json").read_text())
param = (0, 3, 1)


def pr(line, t):
    x, y, _ = line
    a = param[t]
    return tuple(((1-a)*x[j]+a*y[j]) % 5 for j in range(6))


def dr(line):
    return tuple((line[1][j]-line[0][j]) % 5 for j in range(6))


def lin(a, b, ca=1, cb=1):
    return tuple((ca*x+cb*y) % 5 for x, y in zip(a, b))


def H(d):
    total = sum(d.values())
    assert abs(total-1) < 1e-8, total
    return -sum(p*math.log(p/total) for p in d.values() if p)


def put(d, k, p):
    d[k] += p


s, u, v, r, c = 0, 2, 1, 1, 1
bs, bv = defaultdict(list), defaultdict(list)
for i, line in enumerate(T):
    bs[pr(line, s)].append(i)
    bv[pr(line, v)].append(i)
Y, W, ZW, Q, Z = (defaultdict(float) for _ in range(5))
selected = {(tuple(row["Z_mod5"]), tuple(row["Y_mod5"]))
            for row in P["two_distinct_Y_fibers"]}
exact_joint = defaultdict(Fraction)
exact_output = defaultdict(Fraction)
habc = math.log(len(T))
for ib, b in enumerate(T):
    aa, cc = bs[pr(b, s)], bv[pr(b, v)]
    habc += (math.log(len(aa))+math.log(len(cc)))/len(T)
    wt = 1/(len(T)*len(aa)*len(cc))
    exact_wt = Fraction(1, len(T)*len(aa)*len(cc))
    for ia in aa:
        z = pr(T[ia], r)
        for ic in cc:
            d = dr(T[ic])
            y = lin(pr(T[ia], u), d, 1, c)
            lam = -c % 5  # top orientation: (r-s)/(r-u) = -1
            w = lin(pr(b, s), d, 1, lam)
            put(Y, y, wt); put(W, w, wt); put(ZW, (z, w), wt)
            if (z, y) in selected:
                exact_joint[(z, y, pr(T[ia], s))] += exact_wt
                exact_output[(z, y)] += exact_wt
for ib, b in enumerate(T):
    aa = bs[pr(b, s)]
    wt = 1/(len(T)*len(aa))
    for ia in aa:
        put(Q, (pr(T[ia], u), pr(b, v)), wt)
for a in T:
    put(Z, pr(a, r), 1/len(T))
L = 6*math.log(2)
computed = {
    "y": H(Y)/L, "x_r": H(Z)/L, "z_r": H(W)/L, "joint": H(ZW)/L,
    "w": (habc-H(ZW))/L, "K": (H(Z)+H(W)-H(ZW))/L,
    "b_r": (H(ZW)-H(Y))/L, "a_y": (habc-H(Y))/L,
}
for name, value in computed.items():
    bounds = C["q_maximizing_full_profiles"]["1"][name]
    lo, hi = Fraction(bounds["normalized_lower"]), Fraction(bounds["normalized_upper"])
    assert float(lo)-1e-9 <= value <= float(hi)+1e-9, (name, value, lo, hi)
    print(f"{name}: replay={value:.12f}, certified=[{float(lo):.12f},{float(hi):.12f}]")
for row in P["two_distinct_Y_fibers"]:
    z, y = tuple(row["Z_mod5"]), tuple(row["Y_mod5"])
    total = exact_output[(z, y)]
    assert total == Fraction(row["output_probability"])
    expected = {tuple(item["U_mod5"]): Fraction(item["probability"])
                for item in row["posterior"]}
    actual = {}
    for (zz, yy, ub), mass in exact_joint.items():
        if (zz, yy) == (z, y):
            actual[ub] = mass/total
    assert actual == expected, (actual, expected)
    collision = sum(p*p for p in actual.values())
    assert collision == Fraction(row["collision_probability"])
    print("posterior replay:", y, "support", len(actual), "collision", collision)
assert len({dr(line) for line in T}) == 1024
assert [len({pr(line, t) for line in T}) for t in range(3)] == [64, 64, 64]
print("SEPARATE MAXIMIZING-PROFILE AND EXACT-POSTERIOR REPLAY PASS")
