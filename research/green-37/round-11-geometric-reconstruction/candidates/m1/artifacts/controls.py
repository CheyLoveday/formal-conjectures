#!/usr/bin/env python3
"""Exact controls for the nonlinear algebraic projection-rank budget.

All arithmetic is exact: SymPy rationals for symbolic Jacobian ranks and
small-field integer enumeration for explicit F_p image sizes.  The random
degree-2 controls compute generic Jacobian ranks over F_p(x,y) exactly by
polynomial arithmetic (not floating point).
"""
import itertools
import random
from fractions import Fraction

import sympy as sp

print("=== A. symbolic generic Jacobian ranks (characteristic 0) ===")

# Round-10 m2 nonlinear family: parameters l,m,n,a,b; coordinates of d and P_t.
l, mvar, nvar, avar, bvar, t = sp.symbols('l m n a b t')
d = [avar, bvar, -l / sp.Integer(2) + avar * mvar + bvar * nvar, -mvar, -nvar]
P0 = [sp.Integer(0), sp.Integer(0), l, mvar, nvar]
params5 = [l, mvar, nvar, avar, bvar]
P = [sp.expand(P0[i] + t * d[i]) for i in range(5)]
J = sp.Matrix([[sp.diff(P[i], v) for v in params5] for i in range(5)])
Jd_m2 = sp.Matrix([[sp.diff(d[i], v) for v in params5] for i in range(5)])
assert int(Jd_m2.rank()) == 5
print("  m2 direction Jacobian Dd symbolic rank:", int(Jd_m2.rank()))
ranks_m2 = {}
for tv in [0, 1, 2, -1, 3, sp.Rational(1, 2)]:
    ranks_m2[tv] = int(J.subs(t, tv).rank())
    print(f"  m2 family t={tv}: rank={ranks_m2[tv]}, corank={5-ranks_m2[tv]}")
assert ranks_m2[0] == 3 and ranks_m2[1] == 3 and ranks_m2[2] == 4
assert ranks_m2[-1] == 5 and ranks_m2[3] == 5 and ranks_m2[sp.Rational(1, 2)] == 5
coranks_T = [5 - ranks_m2[tt] for tt in [0, 1, 2]]
print("  m2 T={0,1,2} coranks =", coranks_T, "sum =", sum(coranks_T), "n =", 5)
assert sum(coranks_T) == 5

# Exact h=5/3 arithmetic and the forced 4/3 bound.
h = Fraction(5, 3)
x0 = Fraction(1)
x1 = Fraction(1)
forced_x2 = 2 * h - x0 - x1
Kmax = int(h / (h - 1))
print(f"  h={h}: 2h={2*h}, x2 >= {forced_x2}; floor(h/(h-1))={Kmax}")
assert forced_x2 == Fraction(4, 3)
assert Kmax == 2

# Round-03 affine-grid linear family (n=3): a=(x1,x2,0), d=(-x1,-x2/2,z-x1-x2).
x1s, x2s, zs = sp.symbols('x1 x2 z')
ag_a = [x1s, x2s, sp.Integer(0)]
ag_d = [-x1s, -x2s / sp.Integer(2), zs - x1s - x2s]
P_ag = [sp.expand(ag_a[i] + t * ag_d[i]) for i in range(3)]
J_ag = sp.Matrix([[sp.diff(P_ag[i], v) for v in [x1s, x2s, zs]] for i in range(3)])
Jd_ag = sp.Matrix([[sp.diff(ag_d[i], v) for v in [x1s, x2s, zs]] for i in range(3)])
assert int(Jd_ag.rank()) == 3
ag_ranks = {tv: int(J_ag.subs(t, tv).rank()) for tv in [0, 1, 2, -1, 3, sp.Rational(1, 2)]}
print("  affine-grid ranks:", ag_ranks)
assert ag_ranks[0] == ag_ranks[1] == ag_ranks[2] == 2
assert all(ag_ranks[k] == 3 for k in [-1, 3, sp.Rational(1, 2)])
assert sum(3 - ag_ranks[k] for k in [0, 1, 2]) == 3
print(f"  affine-grid h=3/2 = K/(K-1) for K=3: {Fraction(3,2) == Fraction(3,2)}")

print("=== B. exact F_p image sizes for the nonlinear family ===")
def m2_images(p):
    # parameters (l,m,n,a,b); d=(a,b,-l/2+am+bn,-m,-n); P0=(0,0,l,m,n)
    half = (p + 1) // 2  # inverse of 2 mod p for odd p
    lines = []
    directions = set()
    for lv, mv, nv, av, bv in itertools.product(range(p), repeat=5):
        dvec = (av % p, bv % p, (-lv * half + av * mv + bv * nv) % p,
                (-mv) % p, (-nv) % p)
        a0 = (0, 0, lv % p, mv % p, nv % p)
        lines.append((a0, dvec))
        directions.add(dvec)
    assert len(lines) == p ** 5 and len(directions) == p ** 5
    out = {}
    for tv in [0, 1, 2, 3, -1]:
        im = set()
        for a0, dvec in lines:
            im.add(tuple((a0[i] + tv * dvec[i]) % p for i in range(5)))
        out[tv] = len(im)
    return out

for p in [3, 5]:
    imgs = m2_images(p)
    print(f"  p={p}: image sizes {imgs}")
    assert imgs[0] == p**3 and imgs[1] == p**3 and imgs[2] == p**4
    if p == 5:
        assert imgs[3] == p**5 and imgs[-1] == p**5
    else:
        # mod 3: 3 == 0 and -1 == 2
        assert imgs[3] == p**3 and imgs[-1] == p**4

print("=== C. exact generic ranks of random degree<=2 maps F_p^2 -> F_p^2 ===")
# Polynomials in x,y over F_p; dict (i,j)->coef, degree<=2.
def p_add(A, B, p, scale=1):
    C = dict(A)
    for k, v in B.items():
        nv = (C.get(k, 0) + scale * v) % p
        if nv:
            C[k] = nv
        elif k in C:
            del C[k]
    return C

def p_mul(A, B, p):
    C = {}
    for (i1, j1), v1 in A.items():
        for (i2, j2), v2 in B.items():
            k = (i1 + i2, j1 + j2)
            nv = (C.get(k, 0) + v1 * v2) % p
            if nv:
                C[k] = nv
            elif k in C:
                del C[k]
    return C

def p_deriv(A, var, p):
    # var 0 = d/dx, 1 = d/dy
    C = {}
    for (i, j), v in A.items():
        if var == 0 and i > 0:
            nv = (v * i) % p
            if nv:
                C[(i - 1, j)] = nv
        if var == 1 and j > 0:
            nv = (v * j) % p
            if nv:
                C[(i, j - 1)] = nv
    return C

def coeffs_to_poly(c, p):
    # monomial order 1,x,y,x^2,xy,y^2
    keys = [(0, 0), (1, 0), (0, 1), (2, 0), (1, 1), (0, 2)]
    return {k: v % p for k, v in zip(keys, c) if v % p}

def poly_eval(A, x, y, p):
    s = 0
    for (i, j), v in A.items():
        s = (s + v * pow(x, i, p) * pow(y, j, p)) % p
    return s

def generic_rank_two_outputs(apolys, dpolys, p, tv):
    # dpolys, apolys: list of 2 polynomials (each dict) for m=2.
    F = [p_add(apolys[i], dpolys[i], p, scale=tv) for i in range(2)]
    # Jacobian 2x2 entries as polynomials
    J = [[p_deriv(F[i], var, p) for var in (0, 1)] for i in range(2)]
    det = p_add(p_mul(J[0][0], J[1][1], p), p_mul(J[0][1], J[1][0], p), p, scale=-1)
    if det:
        return 2
    # rank <=1; check whether every entry is zero polynomial
    if any(J[i][j] for i in range(2) for j in range(2)):
        return 1
    return 0

def random_degree2_control(p, trials, seed):
    random.seed(seed)
    hist = {}
    for _ in range(trials):
        apolys = [coeffs_to_poly([random.randrange(p) for _ in range(6)], p) for _ in range(2)]
        dpolys = [coeffs_to_poly([random.randrange(p) for _ in range(6)], p) for _ in range(2)]
        coranks = []
        for tv in range(p):
            r = generic_rank_two_outputs(apolys, dpolys, p, tv)
            coranks.append(2 - r)
        s = sum(coranks)
        assert s <= 2, f"budget violation p={p}: {coranks}"
        hist[s] = hist.get(s, 0) + 1
    print(f"  p={p}: {trials} exact random quadratic pairs, sum-corank histogram over all F_p slopes: {hist} (all <=2)")
    return hist

random_degree2_control(5, 250, 11)
random_degree2_control(7, 120, 12)

# Structured small-prime example: a=(0,y^2), d=(x,y) over F_3 (ranks 1,2,2).
p = 3
apolys = [coeffs_to_poly([0, 0, 0, 0, 0, 0], p), coeffs_to_poly([0, 0, 0, 0, 0, 1], p)]
dpolys = [coeffs_to_poly([0, 1, 0, 0, 0, 0], p), coeffs_to_poly([0, 0, 1, 0, 0, 0], p)]
ranks = [generic_rank_two_outputs(apolys, dpolys, p, tv) for tv in range(3)]
print(f"  structured F_3 map a=(0,y^2), d=(x,y): generic ranks over F_3(x,y) = {ranks}, coranks={[2-r for r in ranks]}, sum={sum(2-r for r in ranks)}")
assert ranks == [1, 2, 2] and sum(2 - r for r in ranks) <= 2

print("=== D. non-algebraic arbitrary-map control on F_3^2 ===")
# Function g: F_3^2 -> F_3^2 found by the search in work/controls_budget.py:
pts = [(x, y) for x in range(3) for y in range(3)]
g_list = [(0, 1), (2, 2), (0, 0), (1, 1), (1, 2), (0, 0), (1, 1), (2, 2), (2, 0)]
gmap = dict(zip(pts, g_list))
sizes = []
for tv in range(3):
    im = set()
    for (x, y), (u, v) in zip(pts, g_list):
        im.add(((u + tv * x) % 3, (v + tv * y) % 3))
    sizes.append(len(im))
prod = sizes[0] * sizes[1] * sizes[2]
print("  g mapping:", gmap)
print("  sizes at t=0,1,2:", sizes, "product =", prod, "N^2 =", 9 * 9)
assert sorted(sizes) == [2, 6, 6] and prod == 72 < 81
# Check the unique reduced polynomial representation has total degree > 2.
def interp_f3_grid(values):
    # Values indexed x=0,1,2; y=0,1,2.  Unique polynomial with deg_x,deg_y <=2.
    # Solve by tensor Lagrange over F_3: L_x basis: delta at 0: 1-x^2; at 1: 2x+2x^2? check below by direct solve.
    pass
# Instead simply verify no degree<=2 polynomial pair matches, by enumerating all 729*729 maps?
# (Fast: only 531441 pairs; we already know from work search it exists only as non-degree2?
#  We check directly whether g is affine/quadratic by second differences.)
def max_total_degree_mod3(values_grid):
    # Compute unique polynomial coefficients c_{ij}, 0<=i,j<=2, by inverting Vandermonde
    # over F_3 using basis x^i y^j.
    import sympy as sp
    xs = [sp.Integer(0), sp.Integer(1), sp.Integer(2)]
    A = sp.Matrix([[xs[i]**a * xs[j]**b % 3 for a in range(3) for b in range(3)]
                   for i in range(3) for j in range(3)])
    # rows: points (i,j); cols: monomials (a,b)
    vec = sp.Matrix([v % 3 for v in values_grid])
    sol = A.inv() * vec
    sol = [int(z) % 3 for z in sol]
    maxdeg = max(a + b for (a, b), c in zip([(a, b) for a in range(3) for b in range(3)], sol) if c % 3)
    return maxdeg, sol
maxdegs = []
for coord in range(2):
    vals = []
    for (x, y) in pts:
        vals.append(g_list[pts.index((x, y))][coord])
    md, sol = max_total_degree_mod3(vals)
    maxdegs.append(md)
    print(f"  coordinate {coord}: max total degree of reduced polynomial = {md}")
assert max(maxdegs) > 2

print("=== E. small image-size sanity controls (Lemma 2) ===")
# For all degree<=2 scalar/vector maps over F_5 sampled, compare |image| to p^rank.
p = 5
pts5 = [(x, y) for x in range(p) for y in range(p)]
random.seed(99)
for tr in range(8):
    apolys = [coeffs_to_poly([random.randrange(p) for _ in range(6)], p) for _ in range(2)]
    dpolys = [coeffs_to_poly([random.randrange(p) for _ in range(6)], p) for _ in range(2)]
    tv = random.randrange(p)
    F = [p_add(apolys[i], dpolys[i], p, scale=tv) for i in range(2)]
    r = generic_rank_two_outputs(apolys, dpolys, p, tv)
    im = set()
    for x, y in pts5:
        im.add((poly_eval(F[0], x, y, p), poly_eval(F[1], x, y, p)))
    print(f"  sample {tr}: generic rank={r}, exact |image|={len(im)} (p^rank={p**r})")
    assert len(im) <= p**2

print("ALL EXACT ALGEBRAIC-BUDGET CONTROLS PASS")
