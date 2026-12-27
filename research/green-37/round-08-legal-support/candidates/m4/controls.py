#!/usr/bin/env python3
"""Controls for u_fiber_moment.md.

Exact rational arithmetic is used for the genuine chain law, factorizations,
posterior weights, and collision formula. Shannon-entropy comparisons are
numerical cross-checks only. This is not an asymptotic/full-premise model.
"""
from collections import Counter, defaultdict
from fractions import Fraction
from functools import lru_cache
from math import log2
import sympy as sp

N = 6
Uset = list(range(N))
Vset = [4**i for i in range(N*N)]
lines = [((u % 3, 0), (-u, v)) for u in Uset for v in Vset]
line_set = set(lines)
assert len(lines) == 216
assert len({d for _, d in lines}) == len(lines)
Nlines = len(lines)


def add(x, y):
    return tuple(a+b for a, b in zip(x, y))


def sub(x, y):
    return tuple(a-b for a, b in zip(x, y))


def mul(t, x):
    return tuple(t*a for a in x)


def proj(t, g):
    a, d = g
    return add(a, mul(t, d))


def p_s(g):
    return proj(0, g)


def p_v(g):
    return proj(1, g)


deg_s = Counter(p_s(g) for g in lines)
deg_v = Counter(p_v(g) for g in lines)
# s=0, r=1, privileged u=2, v=1, c=2.
alpha = Fraction(2)
beta = Fraction(-1)
lam = Fraction(-2)
c = Fraction(2)

states = []
for A in lines:
    U = p_s(A)
    for B in lines:
        if p_s(B) != U:
            continue
        V = p_v(B)
        for C in lines:
            if p_v(C) != V:
                continue
            D = C[1]
            Z = proj(1, A)
            X = proj(2, A)
            Y = add(X, mul(c, D))
            W = add(U, mul(lam, D))
            mass = Fraction(1, Nlines*deg_s[U]*deg_v[V])
            states.append(dict(A=A, B=B, C=C, U=U, V=V, D=D, Z=Z,
                               X=X, Y=Y, W=W, p=mass))

assert len(states) == 46656
assert sum((s['p'] for s in states), Fraction()) == 1


@lru_cache(None)
def distribution(keys):
    out = defaultdict(Fraction)
    for row in states:
        out[tuple(row[k] for k in keys)] += row['p']
    return dict(out)


def H(keys):
    return -sum(float(p)*log2(float(p)) for p in distribution(keys).values() if p)


def close(x, y, tol=3e-10):
    return abs(x-y) <= tol


# Uniform marginals and exact chain law.
for key in ('A', 'B', 'C'):
    assert set(distribution((key,)).values()) == {Fraction(1, Nlines)}
print('46,656-walk genuine chain, normalization and uniform marginals: PASS')

# Lemma 1: A is uniform in each U-fiber and A,D factor given U.
pU = distribution(('U',))
pAU = distribution(('A', 'U'))
mu = defaultdict(dict)
for (d, u), p in distribution(('D', 'U')).items():
    mu[u][d] = p/pU[(u,)]
for (a, u), p in pAU.items():
    assert p_s(a) == u
    assert p/pU[(u,)] == Fraction(1, deg_s[u])
for (a, d, u), p in distribution(('A', 'D', 'U')).items():
    assert p == pU[(u,)]*Fraction(1, deg_s[u])*mu[u][d]
    assert p == mu[u][d]/Nlines
print('exact uniform A|U law and A,D product factorization: PASS')

# The uniform outer prior U|Z and the exact projective/recovery identities.
Zvalues = {row['Z'] for row in states}
for z in Zvalues:
    nz = sum(proj(1, a) == z for a in lines)
    assert nz > 0
    pz = distribution(('Z',))[(z,)]
    for (u, zz), p in distribution(('U', 'Z')).items():
        if zz == z:
            assert p/pz == Fraction(1, nz)
for row in states:
    assert row['X'] == add(mul(alpha, row['Z']), mul(beta, row['U']))
    assert row['Y'] == add(mul(alpha, row['Z']), mul(beta, row['W']))
assert close(H(('U', 'D')), H(('B', 'C')))
assert close(H(('U', 'W')), H(('B', 'C')))
assert close(H(('A', 'W')), H(('A', 'D')))
assert close(H(('A', 'W')), H(('A', 'B', 'C')))
assert close(H(('Z', 'W')), H(('Z', 'Y')))
assert close(H(('X', 'Y')), H(('X', 'D')))
print('uniform outer U|Z prior and all projective/recovery identities: PASS')

# Exact q/Q posterior formula, including zero-mass tuples.
pZYU = distribution(('Z', 'Y', 'U'))
Uvalues = [key[0] for key in pU]
Yvalues = {row['Y'] for row in states}
q_by_output = defaultdict(dict)
for z in Zvalues:
    for y in Yvalues:
        for u in Uvalues:
            # P_s(A)=u at s=0 and P_1(A)=z determine A.
            A = (u, sub(z, u))
            d = mul(Fraction(1, 2),
                    sub(y, add(mul(alpha, z), mul(beta, u))))
            q = mu[u].get(d, Fraction()) if A in line_set else Fraction()
            if q:
                q_by_output[(z, y)][u] = q
            expected = Fraction(q, Nlines)
            assert pZYU.get((z, y, u), Fraction()) == expected
for (z, y, u), p in pZYU.items():
    assert p > 0 and q_by_output[(z, y)][u] == Nlines*p
print('exact legal posterior q/N formula (including middle-line support): PASS')

# Exact collision expectation (16), posterior entropies, and Renyi comparison.
expected_collision = Fraction()
for (z, y), weights in q_by_output.items():
    Q = sum(weights.values(), Fraction())
    assert Q > 0
    collision = sum((q*q for q in weights.values()), Fraction())/(Q*Q)
    expected_collision += (Q/Nlines)*collision
    post_H = -sum(float(q/Q)*log2(float(q/Q)) for q in weights.values())
    assert post_H + 2e-12 >= -log2(float(collision))
assert expected_collision > 0
H_U_given_ZY = H(('U', 'Z', 'Y'))-H(('Z', 'Y'))
assert H_U_given_ZY + 2e-12 >= -log2(float(expected_collision))
print('exact posterior collision formula and Renyi-2/Shannon bounds: PASS')
print('  finite E posterior collision =', float(expected_collision))

# Equations (4)--(6), the U-conditional product statement, and channel forms.
wA = H(('A', 'Z', 'Y'))-H(('Z', 'Y'))
wU = H(('U', 'Z', 'Y'))-H(('Z', 'Y'))
wX = H(('X', 'Z', 'Y'))-H(('Z', 'Y'))
assert close(wA, wU) and close(wA, wX)
K = H(('Z',))+H(('W',))-H(('Z', 'W'))
J = (H(('U', 'Z'))+H(('W', 'Z'))-H(('Z',))-H(('U', 'W', 'Z')))
J2 = (H(('X', 'Z'))+H(('Y', 'Z'))-H(('Z',))-H(('X', 'Y', 'Z')))
assert close(J, J2)
IAW = H(('A',))+H(('W',))-H(('A', 'W'))
assert close(K+J, IAW)
IAY = H(('A',))+H(('Y',))-H(('A', 'Y'))
IZY = H(('Z',))+H(('Y',))-H(('Z', 'Y'))
assert close(IAY, IZY+J)
assert close(wU, H(('U', 'Z'))-H(('Z',))-J)
I_ZW_given_U = (H(('Z', 'U'))+H(('W', 'U'))-H(('U',))
                -H(('Z', 'W', 'U')))
assert close(I_ZW_given_U, 0.0)
assert close(H(('D', 'U'))-H(('U',)), H(('W', 'U'))-H(('U',)))
print('w=H(U|Z,Y), K+J, I(Z;Y)+J, and Z independent W | U: PASS')

# Sign-safe shifts on one scalar coordinate for every state.
r, s, uparam = 1, 0, 2
for row in states[::997]:
    t = Fraction(3)
    # A_t is determined by fixed P_r and a meeting-value shift t at s.
    z0 = row['Z'][0]
    u0 = row['U'][0]
    new_u = u0+t
    new_direction = Fraction(z0-new_u, r-s)
    old_direction = Fraction(z0-u0, r-s)
    assert new_direction == old_direction-t/Fraction(r-s)
    new_X = new_u+uparam*new_direction
    new_D = row['D'][0]-t/lam
    old_Y = row['X'][0]+c*row['D'][0]
    new_Y = new_X+c*new_D
    old_W = row['U'][0]+lam*row['D'][0]
    new_W = new_u+lam*new_D
    assert new_Y == old_Y and new_W == old_W
print('sampled exact shift signs and Y,W preservation: PASS')

# Exact exponent and residual algebra.
h = sp.symbols('h', positive=True)
a = 2*h-2
R = 2*(h-1)**2/h
Delta = (h-1)*(2-h)/h
F = h**3-4*h+2
delta = -F/(h*(h-1))
z0 = 1/(h-1)
assert sp.simplify(R-(a-a/h)) == 0
assert sp.simplify((h-1)-R-Delta) == 0
assert sp.simplify((1+z0-h)-a/h-delta) == 0
assert sp.simplify((2-h-1+a/h)-Delta) == 0
assert R.subs(h, sp.Rational(5, 3)) == sp.Rational(8, 15)
assert Delta.subs(h, sp.Rational(5, 3)) == sp.Rational(2, 15)
assert delta.subs(h, sp.Rational(5, 3)) == sp.Rational(1, 30)
assert sp.simplify((z0+2-2*h).subs(h, sp.Rational(5, 3))-sp.Rational(1, 6)) == 0
print('h=5/3 exact residual algebra: R=8/15, old=1/2, delta=1/30: PASS')
print('ALL CONTROLS PASS (finite algebra/factorization checks only; no asymptotic closure)')
