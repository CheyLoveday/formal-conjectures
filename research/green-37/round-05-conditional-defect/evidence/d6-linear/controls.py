#!/usr/bin/env python3
"""Exact controls for the saturated conditional reverse-fiber analysis.

The finite model is an adverse control, not a growing-height counterexample.
All entropies in the finite enumeration are base-3 logarithms of support sizes;
linear images of uniform independent variables are uniform on their support.
"""
from collections import Counter
from itertools import product
from fractions import Fraction
import sympy as sp

h = sp.symbols("h", positive=True)
F = h**3 - 4*h + 2
a = 2*h - 2
b = 1 + 1/(h - 1) - h
z0 = 1/(h - 1)
zstar = h + 1 - 2/h
R = (1 - 1/h)*a
phi = (1 + sp.sqrt(5))/2

checks = {
    "b-a/h": sp.simplify(b - a/h + F/(h*(h-1))),
    "z0-zstar": sp.simplify(z0 - zstar + F/(h*(h-1))),
    "R-(a-1)": sp.simplify(R - (a-1) - (2-h)/h),
    "R-(a-b)": sp.simplify(R - (a-b) - (b-a/h)),
    "F(phi)-(3-2phi)": sp.simplify(F.subs(h, phi) - (3-2*phi)),
}
for name, residual in checks.items():
    assert residual == 0, (name, residual)
    print(f"algebra {name}: PASS")
assert sp.simplify(b.subs(h, sp.Rational(3,2))) == sp.Rational(3,2)
assert sp.simplify((a/h).subs(h, sp.Rational(3,2))) == sp.Rational(2,3)
assert sp.simplify(b.subs(h, sp.Rational(5,3))) == sp.Rational(5,6)
assert sp.simplify((a/h).subs(h, sp.Rational(5,3))) == sp.Rational(4,5)
print("below-cubic cap gaps at h=3/2 and h=5/3: PASS")

# F_3 linear graph G={(Ld,d): d in F_3^3}, L=diag(0,-1,-2)=diag(0,2,1).
# Thus ker(P_t)=E_t for t=0,1,2, where P_t=L+tI and E_t is a coordinate axis.
# Entropy normalization below is n=2, so H_normalized=H_base3/2.
FIELD = range(3)
SLOPES = (0, 1, 2)
LEIG = (0, 2, 1)  # L=-t on E_t in F_3

def add(x, y):
    return tuple((xi+yi) % 3 for xi, yi in zip(x, y))

def scal(c, x):
    return tuple((c*xi) % 3 for xi in x)

def neg(x):
    return scal(2, x)

def P(t, x):
    return tuple((LEIG[i]+t)*x[i] % 3 for i in range(3))

def unit(i, value=1):
    x = [0, 0, 0]
    x[i] = value % 3
    return tuple(x)

def ilog3(n):
    k = 0
    p = 1
    while p < n:
        p *= 3
        k += 1
    assert p == n
    return k

def H(*variables):
    """Exact joint entropy in base-3 units for linear images of uniform samples."""
    support = set(variables[0]) if len(variables) == 1 else set(zip(*variables))
    return ilog3(len(support))

def cond(U, V):
    return H(U, V) - H(V)

# Verify ranks and eigenspace dimensions.
for t in SLOPES:
    image = {P(t, d) for d in product(FIELD, repeat=3)}
    kernel = [d for d in product(FIELD, repeat=3) if P(t, d) == (0,0,0)]
    assert ilog3(len(image)) == 2
    assert ilog3(len(kernel)) == 1
print("finite model outer projection ranks and kernels: PASS")

# Q(s;u,v) over every available triple. A=B+K_s, B uniform.
qmax = -1
argmax = None
for s, u, v in product(SLOPES, repeat=3):
    if s == v or u == s:
        continue
    samples = [(B, unit(s, k)) for B in product(FIELD, repeat=3) for k in FIELD]
    pair = []
    for B, K in samples:
        A = add(B, K)
        pair.append((P(u, A), P(v, B)))
    Q = H(pair)
    qmax = max(qmax, Q)
    if Q == qmax:
        argmax = (s, u, v)
    assert Q <= 4
assert qmax == 4
assert argmax is not None
print(f"available q supremum: PASS (raw Q={qmax}, normalized q={qmax/2})")

# Saturated maximizing chain s=0,u=1,v=2. Check both nonzero c.
s, u, v = 0, 1, 2
for c in (1, 2):
    samples = [(B, unit(s, k), unit(v, ell))
               for B in product(FIELD, repeat=3)
               for k in FIELD for ell in FIELD]
    A, Bvar, C, D, X, Y, V, Zr = [], [], [], [], [], [], [], []
    for B0, Ks, Kv in samples:
        a0 = add(B0, Ks)
        d0 = add(B0, Kv)
        # Lines are represented by their direction; Ld is deterministic from d.
        b0 = B0
        c0 = d0
        x0 = P(u, a0)
        y0 = add(x0, scal(c, d0))
        z0v = P(v, a0)
        A.append(a0); Bvar.append(b0); C.append(c0); D.append(d0)
        X.append(x0); Y.append(y0); V.append(P(v, b0)); Zr.append(z0v)

    # Marginals uniform on G (directions uniform in F_3^3).
    assert len(set(A)) == len(set(Bvar)) == len(set(C)) == 27
    for var in (A, Bvar, C):
        assert set(Counter(var).values()) == {9}
    # A and C are conditionally independent given B.
    Icond = H(A, Bvar) + H(C, Bvar) - H(Bvar) - H(A, Bvar, C)
    assert Icond == 0
    # The meeting and recovery identities.
    assert all(P(s, A[i]) == P(s, Bvar[i]) for i in range(len(A)))
    assert all(P(v, Bvar[i]) == P(v, C[i]) for i in range(len(A)))
    assert all(Y[i] == add(X[i], scal(c, D[i])) for i in range(len(A)))
    assert all(add(Y[i], neg(X[i])) == scal(c, D[i]) for i in range(len(A)))
    assert len(set(zip(A, Y))) == 3**5
    assert len(set(zip(A, Y, Bvar, C, D))) == 3**5
    assert len(set(zip(Zr, X, A))) == len(set(zip(Zr, X)))
    assert all(V[i] == P(v, D[i]) for i in range(len(A)))

    # Exact saturation and reverse-fiber values, in raw base-3 entropy units.
    assert H(X) == H(V) == H([P(s, b0) for b0 in Bvar]) == 2
    assert H(D) == 3 and H(Y) == 3
    assert H(X, V) == 4
    assert H(X, D) == 5
    assert H(X, V) + H(D, V) - H(V) - H(X, D, V) == 0  # X independent of D given V
    ay = cond(A, Y)
    bu = cond(X, Y)
    # Direct conditional entropy H(A|Zr,Y)=H(A,Zr,Y)-H(Zr,Y).
    wr = H(A, Zr, Y) - H(Zr, Y)
    br = cond(Zr, Y)
    assert (ay, bu, wr, br) == (2, 2, 1, 1)
    assert ay == br + wr
    # D and A are information-equivalent after (Zr,Y).
    given = list(zip(Zr, Y))
    assert cond(D, given) == wr
    # Normalized values: h=3/2, a_y=1, b_u=1, w_v=1/2, b_v=1/2.
    target = Fraction(1, 3)
    assert Fraction(wr, 2) >= target
    print(f"finite full local chain c={c}: PASS "
          f"(h=3/2,a_y=1,b_u=1,w_r=1/2,b_r=1/2,target w_r>=1/3)")

print("ALL EXACT CONTROLS PASS")
print("SCOPE: finite three-slope model only; no global extremal-sequence or growing-height claim")
