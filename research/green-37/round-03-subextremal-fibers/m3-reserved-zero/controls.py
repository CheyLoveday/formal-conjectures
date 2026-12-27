#!/usr/bin/env python3
"""Exact scalar controls for the below-cubic interpolation interface.

These are algebra controls, not graph realizations and not a proof of (A) or (B).
Run: python3 controls.py
"""
from fractions import Fraction as Q
import sympy as sp

h, eta, delta = sp.symbols("h eta delta", real=True)
k = sp.symbols("k", integer=True, nonnegative=True)
F = h**3 - 4*h + 2
a = 2*h - 2
b = h*(2-h)/(h-1)
c = a/h

# Source-scale identities, retained here only to fix notation.
assert sp.factor(h*b-a) == sp.factor(-F/(h-1))
assert sp.factor(b-c) == sp.factor(-F/(h*(h-1)))

# General k-line/(k+1)-evaluation interpolation margin.
M = k*(h-eta) - (k+1)*(a+delta)
M_expected = 2*(k+1) - (k+2)*h - k*eta - (k+1)*delta
assert sp.expand(M-M_expected) == 0
M_linear = k*(2-h-eta-delta) - (2*(h-1)+delta)
assert sp.expand(M-M_linear) == 0

# General output exponent s: k*g-(k+1)*s.
g, s = sp.symbols("g s", real=True)
assert sp.expand(k*g-(k+1)*s - (k*(g-s)-s)) == 0


def minimal_arity(hv: Q, sv: Q):
    """Least k>=1 with (k+1)s < k*h, or None if s>=h."""
    if sv >= hv:
        return None
    ratio = sv/(hv-sv)
    return ratio.numerator//ratio.denominator + 1


def margin(hv: Q, kv: int, etav: Q = Q(0), deltav: Q = Q(0)):
    return 2*(kv+1)-(kv+2)*hv-kv*etav-(kv+1)*deltav

# Saturated branch a=2h-2. The fixed source arity k=5 works exactly below 12/7.
assert margin(Q(12,7), 5) == 0
assert margin(Q(12,7)-Q(1,10**6), 5) > 0
assert margin(Q(12,7)+Q(1,10**6), 5) < 0

for hv, expected in [(Q(3,2),3),(Q(8,5),4),(Q(5,3),5),(Q(7,4),7)]:
    av = 2*hv-2
    got = minimal_arity(hv,av)
    assert got == expected, (hv,got,expected)
    assert (got+1)*av < got*hv
    assert got == 1 or got*av >= (got-1)*hv

# A hypothetical subextremal-structure output can beat the six-evaluation
# threshold without beating h. Larger arity still works; at s=h none works.
hv, sv = Q(3,2), Q(7,5)
assert sv > 5*hv/6 and sv < hv
assert 6*sv >= 5*hv
kv = minimal_arity(hv,sv)
assert kv == 15
assert (kv+1)*sv < kv*hv
assert minimal_arity(hv,hv) is None
assert minimal_arity(hv,hv+Q(1,100)) is None
for kv in range(1,101):
    assert kv*hv <= (kv+1)*hv

# Reserve t=0: its evaluation set is just P_0(G), exponent <=1.
# With k generic evaluations, M0=k*(g-s)-1.
def zero_margin_general(gv: Q, sv: Q, kv: int):
    return kv*(gv-sv)-1

def zero_margin(hv: Q, kv: int, etav: Q = Q(0), deltav: Q = Q(0)):
    return kv*(2-hv-etav-deltav)-1

assert zero_margin(Q(7,4),4) == 0
assert zero_margin(Q(9,5),5) == 0
assert zero_margin(Q(12,7),5) == Q(3,7)
assert zero_margin(Q(12,7),5) == 9-5*Q(12,7)
# At h=3/2, a=1: three generic nodes plus zero already give a strict margin.
hv = Q(3,2)
av = 2*hv-2
assert zero_margin_general(hv,av,3) == Q(1,2)
assert zero_margin_general(hv,hv,100) < 0
assert zero_margin_general(hv,7*hv/10,5) > 0
# Zero is exactly better than k+1 generic nodes when their common output s>1:
# [k(g-s)-1]-[k(g-s)-s]=s-1.
for gv,sv,kv in [(Q(3,2),Q(6,5),7),(Q(7,4),Q(3,2),9)]:
    assert zero_margin_general(gv,sv,kv)-(kv*(gv-sv)-sv) == sv-1

# Quantitative losses: positive margin at zero loss can be destroyed.
hv = Q(3,2)
kv = minimal_arity(hv,2*hv-2)
assert kv == 3 and margin(hv,kv) > 0
# M_k=k(2-h-eta-delta)-(2(h-1)+delta). At eta+delta=2-h,
# every margin is negative in this branch.
etav, deltav = Q(1,4), Q(1,4)  # sum = 1/2 = 2-h
for kv in range(1,101):
    assert margin(hv,kv,etav,deltav) < 0

# Finite controls only: the universal injection proof is in report.md.
from itertools import product

def eval_lines(lines, t):
    return sum((t**j*(a0+t*d0) for j,(a0,d0) in enumerate(lines)), Q(0))

G = [(Q(d*d+1),Q(d)) for d in range(3)]
for kv in range(1,5):
    seen = {}
    for lines in product(G, repeat=kv):
        values = tuple(eval_lines(lines,t) for t in map(Q,range(kv+1)))
        assert values[0] == lines[0][0]  # reserved zero collapses to P_0
        assert values not in seen, (kv,values,seen[values],lines)
        seen[values] = lines
    assert len(seen) == len(G)**kv
print("PASS finite reserved-zero injections: k=1..4, 3^k inputs each (controls only)")

print("PASS: source-scale identities")
print("PASS: general interpolation margin and linear-in-k forms")
print("PASS: k=5 threshold h=12/7")
print("PASS: reserved-zero thresholds k=4 at h=7/4 and k=5 at h=9/5")
print("PASS: reserved-zero versus all-generic comparison has exact difference s-1")
print("PASS: minimal saturated-branch arities", [(str(v),minimal_arity(v,2*v-2)) for v in [Q(3,2),Q(8,5),Q(5,3),Q(7,4)]])
print("PASS: relaxed output example h=3/2, s=7/5 needs k=15; k=5 fails")
print("PASS: s>=h admits no arity (tested 1<=k<=100, with general proof in Lean)")
print("PASS: loss boundary eta+delta=2-h destroys every margin in tested range")
print("These controls are scalar only; no graph/distribution realization is claimed.")
