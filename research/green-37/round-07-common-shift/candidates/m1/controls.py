#!/usr/bin/env python3
"""Exact controls for the Green-37 common-shift audit and endpoint algebra.

The finite graphs are interface/adverse controls only, not asymptotic
full-premise models. All arithmetic is exact SymPy rational arithmetic.
"""
from itertools import product
from collections import Counter
import sympy as sp

# Symbolic shift and projective identities.
a, d, ell, r, s, u, v, c, t, D = sp.symbols("a d ell r s u v c t D")
P = lambda intercept, direction, parameter: intercept + parameter * direction
xi0 = P(a, d, s)
A_t_intercept = a + r * t / (r - s)
A_t_direction = d - t / (r - s)
interpolation = P(a, d, ell) + (r - ell) * t / (r - s)
assert sp.simplify(P(A_t_intercept, A_t_direction, ell) - interpolation) == 0
assert sp.simplify(P(A_t_intercept, A_t_direction, r) - P(a, d, r)) == 0
assert sp.simplify(P(A_t_intercept, A_t_direction, s) - (xi0 + t)) == 0

lam = c * (r - s) / (r - u)
D_t = D - t / lam
X = P(a, d, u)
X_t = P(A_t_intercept, A_t_direction, u)
Y = X + c * D
Y_t = X_t + c * D_t
W = xi0 + lam * D
W_t = xi0 + t + lam * D_t
assert sp.simplify(Y_t - Y) == 0
assert sp.simplify(W_t - W) == 0

# The campaign's asserted PLUS direction is incompatible with interpolation.
wrong_direction = d + t / (r - s)
assert sp.simplify(P(A_t_intercept, wrong_direction, ell) - interpolation) == 2 * ell * t / (r - s)
# If P_r is instead kept fixed with that wrong direction, the s-shift is -t.
assert sp.simplify(P(a, d, r) - (r - s) * wrong_direction - (xi0 - t)) == 0

Z = P(a, d, r)
alpha = (u - s) / (r - s)
beta = (r - u) / (r - s)
assert sp.simplify(alpha + beta - 1) == 0
assert sp.simplify(X - (alpha * Z + beta * xi0)) == 0
assert sp.simplify(Y - (alpha * Z + beta * W)) == 0

# Saturation and endpoint scalar algebra.
h, rho = sp.symbols("h rho")
q = 2 - rho
z0_general = (h * q - 2 * h + 1) / (h - 1)
F = h**3 - 4 * h + 2
y_upper = h - F / (h - 1)**2 - h**2 * rho / (h - 1)**2
assert sp.simplify((h * z0_general - 2 * h + 2) / (h - 1) - y_upper) == 0
z0 = 1 / (h - 1)
bstar = 1 + z0 - h
ay = 2 * h - 2
assert sp.simplify(h * bstar - ay + F / (h - 1)) == 0
assert sp.simplify(bstar - ay / h + F / (h * (h - 1))) == 0
hv = sp.Rational(5, 3)
assert bstar.subs(h, hv) == sp.Rational(5, 6)
assert ay.subs(h, hv) == sp.Rational(4, 3)
assert (ay / h).subs(h, hv) == sp.Rational(4, 5)
assert (bstar - ay / h).subs(h, hv) == sp.Rational(1, 30)
assert (ay - bstar).subs(h, hv) == sp.Rational(1, 2)
assert ((1 - 1 / h) * ay).subs(h, hv) == sp.Rational(8, 15)
ell = 2 * (h - 1)**2 / h
margin = h - 1 - ell
assert sp.simplify(margin - (h - 1) * (2 - h) / h) == 0
assert ell.subs(h, hv) == sp.Rational(8, 15)
assert margin.subs(h, hv) == sp.Rational(2, 15)
print("symbolic shift, Y/W, projective, saturation, cubic, and margin identities: PASS")

# Explicit rational graph: r=2, s=0, u=1, v=3, c=1, lambda=2.
R, S, U, V, C = map(sp.Rational, (2, 0, 1, 3, 1))
LAM = C * (R - S) / (R - U)
A = (sp.Rational(3), sp.Rational(5))
B = (sp.Rational(3), sp.Rational(2))
Cold = (sp.Rational(-3), sp.Rational(4))
T = sp.Rational(4)
Anew = tuple(sp.simplify(x.subs({a: A[0], d: A[1], r: R, s: S, t: T}))
             for x in (A_t_intercept, A_t_direction))
# D_t=2, hence direction uniqueness makes the shifted C equal to old B.
Cnew = B
Dold = Cold[1]
Dnew = Dold - T / LAM
assert Cnew[1] == Dnew
xi_old = P(*A, S)
xi_new = xi_old + T
Bnew_direction = (P(*Cnew, V) - xi_new) / (V - S)
Bnew = (xi_new - S * Bnew_direction, Bnew_direction)
G_missing = [A, B, Cold, Anew]
G_full = G_missing + [Bnew]
for G in (G_missing, G_full):
    assert len({g[1] for g in G}) == len(G)

def walk_obs(walk):
    aa, bb, cc = walk
    assert P(*aa, S) == P(*bb, S)
    assert P(*bb, V) == P(*cc, V)
    dd = cc[1]
    return P(*aa, R), P(*bb, S) + LAM * dd, P(*aa, U) + C * dd

walk0 = (A, B, Cold)
walk1 = (Anew, Bnew, Cnew)
assert walk_obs(walk0) == walk_obs(walk1)
assert P(*Anew, R) == P(*A, R)
assert Anew[1] == A[1] - T / (R - S)
assert Anew[1] != A[1] + T / (R - S)
assert Bnew not in G_missing and Bnew in G_full
print("original walk:", walk0)
print("shifted walk:", walk1)
print("common (Z,W,Y):", walk_obs(walk0))
print("A_t,C_t viable but B_t absent in G_missing; completed in G_full: PASS")

# Exhaustive legal-chain reconstruction and endpoint-degree bins.
def legal_candidates(G, z, w):
    directions = {g[1]: g for g in G}
    line_set = set(G)
    out = []
    for xi in {P(*bb, S) for bb in G}:
        aa_dir = (z - xi) / (R - S)
        aa = (z - R * aa_dir, aa_dir)
        dd = (w - xi) / LAM
        if dd not in directions:
            continue
        cc = directions[dd]
        bb_dir = (P(*cc, V) - xi) / (V - S)
        bb = (xi - S * bb_dir, bb_dir)
        if aa in line_set and bb in line_set:
            cand = (aa, bb, cc)
            assert walk_obs(cand)[:2] == (z, w)
            out.append(cand)
    return out

def enumerate_walks(G):
    return [(aa, bb, cc) for aa, bb, cc in product(G, repeat=3)
            if P(*aa, S) == P(*bb, S) and P(*bb, V) == P(*cc, V)]

zval, wval, yval = walk_obs(walk0)
assert set(legal_candidates(G_missing, zval, wval)) == {walk0}
assert set(legal_candidates(G_full, zval, wval)) == {walk0, walk1}
assert set(legal_candidates(G_full, zval, wval)) == {
    walk for walk in enumerate_walks(G_full) if walk_obs(walk)[:2] == (zval, wval)}

deg_s = Counter(P(*g, S) for g in G_full)
deg_v = Counter(P(*g, V) for g in G_full)
def degree_bin(walk):
    aa, bb, cc = walk
    ds = deg_s[P(*bb, S)]
    dv = deg_v[P(*cc, V)]
    return (ds.bit_length() - 1, dv.bit_length() - 1)
assert degree_bin(walk0) == degree_bin(walk1)
assert deg_s[P(*B, S)] == deg_s[P(*Bnew, S)] == 2
assert deg_v[P(*Cold, V)] == deg_v[P(*Cnew, V)] == 3
# Genuine posterior weights 1/(deg_s*deg_v) are equal in this stratum.
weight0 = sp.Rational(1, deg_s[P(*B, S)] * deg_v[P(*Cold, V)])
weight1 = sp.Rational(1, deg_s[P(*Bnew, S)] * deg_v[P(*Cnew, V)])
assert weight0 == weight1
# Check the actual three-line sampling law, not equal weighting of completions.
all_walks = enumerate_walks(G_full)
def chain_mass(walk):
    aa, bb, cc = walk
    return sp.Rational(1, len(G_full) * deg_s[P(*bb, S)] * deg_v[P(*cc, V)])
assert sum((chain_mass(walk) for walk in all_walks), sp.Rational(0)) == 1
output_mass = sum((chain_mass(walk) for walk in all_walks
                   if walk_obs(walk)[:2] == (zval, wval)), sp.Rational(0))
assert output_mass > 0
for walk in (walk0, walk1):
    assert chain_mass(walk) / output_mass == sp.Rational(1, 2)
print("legal candidates, common dyadic bin, and genuine chain posterior weights: PASS")

# Legal A-support at fixed Y and a sample of the distinct-projection collision budget.
legal_y_walks = [walk for walk in enumerate_walks(G_full) if walk_obs(walk)[2] == yval]
A_support = {walk[0] for walk in legal_y_walks}
assert A_support == {A, Anew}
assert P(*A, R) == P(*Anew, R)
for other_r in (sp.Rational(0), sp.Rational(1), sp.Rational(3)):
    assert P(*A, other_r) != P(*Anew, other_r)
# Across r=0,1,2,3, exactly one cross-projection colliding pair occurs.
collision_count = 0
for rr in (sp.Rational(0), sp.Rational(1), sp.Rational(2), sp.Rational(3)):
    zs = [P(*aa, rr) for aa in A_support]
    collision_count += len(zs) - len(set(zs))
assert collision_count == 1
print("fixed-Y legal A-support and sample distinct-projection collision budget: PASS")
print("ALL EXACT CONTROLS PASS")
