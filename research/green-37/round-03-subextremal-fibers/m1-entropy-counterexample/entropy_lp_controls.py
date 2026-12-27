#!/usr/bin/env python3
"""Exact controls for the local entropy-LP counterexample at h=5/3.

The finite-field construction is a local two-slope graph/distribution model,
not an extremal sequence with the growing-height uniformity of Davis (3).
Run: python3 entropy_lp_controls.py
"""
from collections import Counter
from fractions import Fraction as Q

h = Q(5, 3)
a = 2 * h - 2
b = 1 + 1 / (h - 1) - h
F = h**3 - 4 * h + 2
assert (h, a, b, a / h) == (Q(5, 3), Q(4, 3), Q(5, 6), Q(4, 5))
assert F == Q(-1, 27)
assert h * b - a == -F / (h - 1) == Q(1, 18)
assert b - a / h == -F / (h * (h - 1)) == Q(1, 30)
assert a / b == Q(8, 5) < h
print("scalar identities: PASS")
print(f"h={h}, a={a}, b={b}, a/h={a/h}, b-a/h={b-a/h}")

# Bit vectors in F_2^10.  L=0 on bits 0..3, I on bits 4..7,
# and R(x8,x9)=(x9,x8+x9) on bits 8..9.  Both R and R+I are invertible.
MASK = (1 << 10) - 1
E0_MASK = 0x00F
E1_MASK = 0x0F0
V = range(1 << 10)

def L(d):
    x8 = (d >> 8) & 1
    x9 = (d >> 9) & 1
    residual = (x9 << 8) | ((x8 ^ x9) << 9)
    return (d & E1_MASK) | residual

def T1(d):
    return L(d) ^ d  # L+I in characteristic two

def span(basis):
    out = [0]
    for v in basis:
        out += [x ^ v for x in out]
    assert len(set(out)) == len(out)
    return out

# E0' (dim 2), E1' (dim 3), R (dim 2), and e0*+e1* (dim 1).
Kbasis = [1 << i for i in (0, 1, 4, 5, 6, 8, 9)] + [(1 << 2) | (1 << 7)]
K = span(Kbasis)
assert len(K) == 1 << 8
assert len([k for k in K if k & ~E0_MASK == 0]) == 1 << 2
assert len([k for k in K if k & ~E1_MASK == 0]) == 1 << 3

P0_outer = {L(d) for d in V}
P1_outer = {T1(d) for d in V}
P0_inner = {L(k) for k in K}
P1_inner = {T1(k) for k in K}
assert (len(P0_outer), len(P1_outer)) == (1 << 6, 1 << 6)
assert (len(P0_inner), len(P1_inner)) == (1 << 6, 1 << 5)
assert P0_inner == P0_outer  # LX=V_X, used for X independent of Y
print("linear ranks: PASS; |G|=2^10, outer projections=2^6, inner=(2^8;2^6,2^5)")

# Q=span(e3,e7) is a complement of K.  W0=span(e0,...,e7), and
# phi(e3)=e8, phi(e7)=e9 identifies V/K with W/W0.
Qcomp = [0, 1 << 3, 1 << 7, (1 << 3) | (1 << 7)]
W0 = range(1 << 8)
assert len({k ^ q for k in K for q in Qcomp}) == 1 << 10

def phi(q):
    return (((q >> 3) & 1) << 8) | (((q >> 7) & 1) << 9)

A_counts = Counter()
Y_counts = Counter()
XY_counts = Counter()
seen = set()
for k in K:
    for q in Qcomp:
        d = k ^ q
        for ell in W0:
            y = phi(q) ^ ell
            x = L(d)
            seen.add((d, y))
            A_counts[d] += 1
            Y_counts[y] += 1
            XY_counts[(x, y)] += 1
assert len(seen) == 1 << 18
assert len(A_counts) == len(Y_counts) == 1 << 10
assert set(A_counts.values()) == {1 << 8}
assert set(Y_counts.values()) == {1 << 8}
# X has 2^6 values, Y has 2^10, and every product fiber has 2^2 points.
assert len({x for x, y in XY_counts}) == 1 << 6
assert len(XY_counts) == (1 << 6) * (1 << 10)
assert set(XY_counts.values()) == {1 << 2}
print("joint law: PASS; |J|=2^18, A and Y uniform, X=P0(A) independent of Y")

# Every Y-fiber is a K-coset.  Check all 1024 fibers and both projections.
for y in Y_counts:
    q = (1 << 3 if y & (1 << 8) else 0) | (1 << 7 if y & (1 << 9) else 0)
    assert phi(q) ^ y < 1 << 8
    fiber = [k ^ q for k in K]
    assert len(fiber) == 1 << 8
    assert len({L(d) for d in fiber}) == 1 << 6
    assert len({T1(d) for d in fiber}) == 1 << 5
    # With Lambda=Y-X, X and Lambda are independent and Lambda is uniform.
    for x in P0_outer:
        assert XY_counts[(x, y)] == 1 << 2
print("all conditional fibers: PASS; size=2^8, P0=2^6, P1=2^5")
print("dense-relation law (6) at p=2: PASS; Lambda=Y-X uniform and independent of X")

# Normalized entropies use M=2^6, so log_M |support| = bit-size/6.
assert Q(10, 6) == h and Q(8, 6) == a and Q(5, 6) == b
assert Q(18, 6) == 3 * h - 2
assert Q(10, 6) + Q(6, 6) == h + 1
assert a <= h * b and b > a / h
print("normalized entropy identities: PASS")
print("LOCAL MODEL ONLY: no growing-height/all-available-r or full B-chain claim")
