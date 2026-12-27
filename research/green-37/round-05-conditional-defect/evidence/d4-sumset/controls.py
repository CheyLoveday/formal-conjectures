#!/usr/bin/env python3
"""Controls for reverse_fiber_sumset.md.

The graph checks use exact rational probability masses and exact support sets.
Entropy comparisons are numerical cross-checks, not exact entropy proofs.
"""
from collections import Counter, defaultdict
from fractions import Fraction
from itertools import product
from math import log2
import sympy as sp

# The restricted graph chain from round-03/m8, with N=2.
N = 2
Uset = list(range(N))
Vset = [4**i for i in range(N*N)]

def add(x, y):
    return tuple(a+b for a, b in zip(x, y))

def sub(x, y):
    return tuple(a-b for a, b in zip(x, y))

def mul(t, x):
    return tuple(t*a for a in x)

def line(u, v):
    return ((u, 0), (-u, v))

def proj(t, g):
    a, d = g
    return add(a, mul(t, d))

def direction(g):
    return g[1]

states = []
for U, S, R, V in product(Uset, Uset, Vset, Vset):
    A = line(U, R)
    B = line(U, V)
    C = line(S, V)
    X = proj(2, A)  # privileged u=2, distinct from s=0 and v=1
    D = direction(C)
    Y = add(X, mul(2, D))
    VV = proj(1, B)
    W1 = add(proj(0, B), mul(-2, D))
    Wm1 = add(proj(0, B), mul(Fraction(2, 3), D))
    row = dict(A=A, B=B, C=C, D=D, X=X, Y=Y, V=VV,
               Z0=proj(0, A), Z1=proj(1, A), Zm1=proj(-1, A),
               W1=W1, Wm1=Wm1)
    states.append(row)
assert len(states) == 64
p0 = Fraction(1, len(states))

def distribution(keys, rows=states):
    out = Counter()
    for row in rows:
        out[tuple(row[k] for k in keys)] += p0
    return out

def H(keys):
    ans = 0.0
    for p in distribution(keys).values():
        q = float(p)
        if q:
            ans -= q*log2(q)
    return ans

def close(x, y, tol=2e-9):
    return abs(x-y) <= tol

# Recovery identities and the general conditional-information identity.
for r, zkey in [(0, 'Z0'), (1, 'Z1'), (-1, 'Zm1')]:
    assert close(H((zkey, 'D', 'Y')), H(('A', 'B', 'C')))
    assert close(H(('D', 'Y')), H(('X', 'D')))
    lhs = (H((zkey, 'Y')) + H(('D', 'Y')) - H(('Y',))
           - H((zkey, 'D', 'Y')))
    rhs = H((zkey, 'Y')) + H(('X', 'D')) - H(('Y',)) - H(('A', 'B', 'C'))
    assert close(lhs, rhs)
    a = H(('A', 'Y')) - H(('Y',))
    b = H((zkey, 'Y')) - H(('Y',))
    w = H(('A', zkey, 'Y')) - H((zkey, 'Y'))
    wd = H(('D', zkey, 'Y')) - H((zkey, 'Y'))
    assert close(a, b+w)
    assert close(w, wd)
    assert close(lhs, (H(('X', 'Y'))-H(('Y',))) - w)
print('graph recovery and conditional-information identities: PASS (numerical entropy checks)')

# Exact projective identity (7) at r=1,-1 (here s=0,u=2,c=2).
for row in states:
    assert row['Y'] == sub(mul(2, row['Z1']), row['W1'])
    assert row['Y'] == add(mul(-2, row['Zm1']), mul(3, row['Wm1']))
assert close(H(('Z1', 'Y')), H(('Z1', 'W1')))
assert close(H(('Zm1', 'Y')), H(('Zm1', 'Wm1')))
print('exact projective joint-coordinate identities: PASS')

# Exact conditional factorization A,D | V.
pV = distribution(('V',))
pADV = distribution(('A', 'D', 'V'))
nu = {}
mu = {}
for (v,), pv in pV.items():
    n = Counter()
    m = Counter()
    for (a, d, vv), p in pADV.items():
        if vv == v:
            n[a] += p
            m[d] += p
    nu[v] = {a: p/pv for a, p in n.items()}
    mu[v] = {d: p/pv for d, p in m.items()}
for (a, d, v), p in pADV.items():
    assert p == pV[(v,)] * nu[v].get(a, 0) * mu[v].get(d, 0)
print('exact A,D | V factorization: PASS')

# Exact weighted joint-mass formula (12).
pAVY = distribution(('A', 'V', 'Y'))
Avalues = {row['A'] for row in states}
Vvalues = {row['V'] for row in states}
Yvalues = {row['Y'] for row in states}
for a, v, y in product(Avalues, Vvalues, Yvalues):
    d = mul(Fraction(1, 2), sub(y, proj(2, a)))
    expected = pV[(v,)] * nu[v].get(a, 0) * mu[v].get(d, 0)
    assert pAVY.get((a, v, y), 0) == expected
print('exact weighted sumset joint-mass formula: PASS')

# Exact support/intersection formula (13), including zero-probability cases.
for r, zkey in [(0, 'Z0'), (1, 'Z1'), (-1, 'Zm1')]:
    Zvalues = {row[zkey] for row in states}
    for z, y, v in product(Zvalues, Yvalues, Vvalues):
        actual = {row['X'] for row in states
                  if row[zkey] == z and row['Y'] == y and row['V'] == v}
        predicted = set()
        Tv = set(mu[v])
        for a, weight in nu[v].items():
            if not weight or proj(r, a) != z:
                continue
            x = proj(2, a)
            if mul(Fraction(1, 2), sub(y, x)) in Tv:
                predicted.add(x)
        assert actual == predicted, (r, z, y, v, actual, predicted)
print('exact reverse-fiber support/intersection formula: PASS')

# Exact symbolic exponent algebra.
h = sp.symbols('h', positive=True)
F = h**3 - 4*h + 2
bold = 1 + 1/(h-1) - h
target_b = (2*h-2)/h
zstar = h + 1 - 2/h
delta = -F/(h*(h-1))
assert sp.simplify(bold-target_b-delta) == 0
assert sp.simplify((1/(h-1)-zstar)-delta) == 0
assert sp.simplify((2*h-2-bold) - ((1-1/h)*(2*h-2)-delta)) == 0
assert sp.simplify(delta.subs(h, sp.Rational(5, 3))-sp.Rational(1, 30)) == 0
assert sp.simplify(bold.subs(h, sp.Rational(5, 3))-sp.Rational(5, 6)) == 0
assert sp.simplify(target_b.subs(h, sp.Rational(5, 3))-sp.Rational(4, 5)) == 0
print('exact saturated-cut deficit algebra: PASS')
print('h=5/3: a=4/3, R=8/15, b_old=5/6, target b=4/5, delta=1/30')
print('ALL CONTROLS PASS (local finite chain only; no full-premise asymptotic claim)')
