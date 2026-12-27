#!/usr/bin/env python3
"""Exact algebra and genuine-chain finite controls for report.md.

Rational arithmetic is used for probabilities.  Logarithms/entropy comparisons
use floating point.  Nothing here tests the universal asymptotic theorem.
"""
from collections import Counter, defaultdict
from fractions import Fraction
from math import floor, log, log2
import sympy as sp

# ---------------------------------------------------------------------------
# Exact symbolic algebra.
# ---------------------------------------------------------------------------
h, q, rho = sp.symbols("h q rho", nonzero=True)
F = h**3 - 4*h + 2
z0 = (h*q - 2*h + 1)/(h - 1)
upper = (h*z0 - 2*h + 2)/(h - 1)
expected = h - F/(h - 1)**2 - h**2*rho/(h - 1)**2
assert sp.simplify(upper.subs(q, 2-rho) - expected) == 0
bstar = 1 + 1/(h - 1) - h
aexp = 2*h - 2
delta = -F/(h*(h - 1))
assert sp.simplify(bstar - aexp/h - delta) == 0
assert sp.simplify((aexp - bstar) - ((1 - 1/h)*aexp - delta)) == 0
w_u = 2*h - 3
assert sp.simplify((1 - 1/h)*aexp - w_u - (2-h)/h) == 0
print("saturation/second-cut/below-cubic scalar algebra: PASS")
print("excluded r=u endpoint defect (2-h)/h: PASS")

# First- and second-cut affine identities in the source P_t=a+t*d convention.
s, v, t, lam = sp.symbols("s v t lam", nonzero=True)
ps, dB, dC = sp.symbols("p_s d_B d_C")
tp = v + lam*(t - v)/(t - s)
PBt = ps + (t - s)*dB
PBv = ps + (v - s)*dB
PCtp = PBv + (tp - v)*dC
W = ps + lam*dC
assert sp.simplify((s-v)/(t-v)*PBt + (t-s)/(t-v)*PCtp - W) == 0
r, u, c, dA = sp.symbols("r u c d_A", nonzero=True)
PAr = ps + (r - s)*dA
PAu = ps + (u - s)*dA
lamr = c*(r - s)/(r - u)
Wr = ps + lamr*dC
Y = PAu + c*dC
assert sp.simplify((u-s)/(r-s)*PAr + (r-u)/(r-s)*Wr - Y) == 0
print("first/second projective identities: PASS")

# Common-shift reconstruction.  Solve both direction conventions, rather than
# asserting one sign while using the other convention's P_l formula.
l, aa, dd, tt, ell = sp.symbols("l a d t ell", nonzero=True)
atp, dtp = sp.symbols("a_t_plus d_t_plus")
sol = sp.solve([
    sp.Eq(atp + s*dtp, aa + s*dd + tt),
    sp.Eq(atp + r*dtp, aa + r*dd),
], [atp, dtp], simplify=True)
assert sp.simplify(sol[dtp] - (dd - tt/(r-s))) == 0
Pl_shift = aa + ell*dd + (r-ell)/(r-s)*tt
assert sp.simplify(sol[atp] + ell*sol[dtp] - Pl_shift) == 0
atm, dtm = sp.symbols("a_t_minus d_t_minus")
solm = sp.solve([
    sp.Eq(atm - s*dtm, aa - s*dd + tt),
    sp.Eq(atm - r*dtm, aa - r*dd),
], [atm, dtm], simplify=True)
assert sp.simplify(solm[dtm] - (dd + tt/(r-s))) == 0
Pl_shift_minus = aa - ell*dd + (r-ell)/(r-s)*tt
assert sp.simplify(solm[atm] - ell*solm[dtm] - Pl_shift_minus) == 0
PAu_t = PAu + (r-u)/(r-s)*tt
DCt = dC - tt/lamr
assert sp.simplify(PAu_t + c*DCt - Y) == 0
assert sp.simplify(ps + tt + lamr*DCt - Wr) == 0
print("common shift: interpolation, Y and W invariance: PASS")
print("direction sign: minus for P_l=a+l*d; plus for P_l=a-l*d: PASS")

# ---------------------------------------------------------------------------
# Enumerated graph and genuine three-line chain law.
# ---------------------------------------------------------------------------
N = 6
Uset = list(range(N))
Vset = [4**i for i in range(N*N+1)]
# Keep the complete 216-line base graph (which has multi-candidate fibers),
# then add one direction to make meeting degrees and posterior weights vary.
counts = [37, 36, 36, 36, 36, 36]
lines = []
for u in Uset:
    for i, vvalue in enumerate(Vset):
        if i < counts[u]:
            lines.append(((u % 3, 0), (-u, vvalue)))
n = len(lines)
assert n == sum(counts) == 217
assert len({direction for _, direction in lines}) == n
line_set = set(lines)
directions = {direction for _, direction in lines}

def p0(g):
    a, _ = g
    return a

def p1(g):
    a, d = g
    return (a[0] + d[0], a[1] + d[1])

def p2(g):
    a, d = g
    return (a[0] + 2*d[0], a[1] + 2*d[1])

def p_r(g, rvalue):
    a, d = g
    return (a[0] + rvalue*d[0], a[1] + rvalue*d[1])

p_s = p0
p_v = p1
deg_s = Counter(p_s(g) for g in lines)
deg_v = Counter(p_v(g) for g in lines)
assert sorted(set(deg_s.values())) == [72, 73]
assert len(set(deg_s.values())) > 1
r, c = 1, 2
lam = Fraction(c*(r-0), r-2)
assert lam == -2

# A legal tuple (A,B,C) has probability 1/(n*deg_s*deg_v), not 1/n.
chains = []
obs_prob = defaultdict(Fraction)
observed_by_o = defaultdict(dict)
obs_j_prob = defaultdict(Fraction)
y_prob = defaultdict(Fraction)
ay_weights = defaultdict(lambda: defaultdict(Fraction))
zy_weights = defaultdict(lambda: defaultdict(Fraction))
zyo_prob = defaultdict(Fraction)
azY_weights = defaultdict(lambda: defaultdict(Fraction))
dy_weights = defaultdict(lambda: defaultdict(Fraction))
xy_weights = defaultdict(lambda: defaultdict(Fraction))
dzy_weights = defaultdict(lambda: defaultdict(Fraction))
B_mass = defaultdict(Fraction)
A_mass = defaultdict(Fraction)
y_j_chains = defaultdict(list)

for A in lines:
    for B in lines:
        if p_s(A) != p_s(B):
            continue
        ds = deg_s[p_s(B)]
        for C in lines:
            if p_v(B) != p_v(C):
                continue
            dv = deg_v[p_v(B)]
            weight = Fraction(1, n*ds*dv)
            z = p1(A)
            direction = C[1]
            w = (p_s(B)[0] + lam*direction[0],
                 p_s(B)[1] + lam*direction[1])
            Yvalue = (p2(A)[0] + c*direction[0],
                      p2(A)[1] + c*direction[1])
            # Y=2Z-W for r=1,s=0,u=2.
            assert Yvalue == (2*z[0]-w[0], 2*z[1]-w[1])
            V = p_v(C)
            j = (floor(log2(ds)), floor(log2(dv)))
            xi = (A, B, C)
            chains.append((xi, z, w, Yvalue, j, weight))
            obs_prob[(z, w)] += weight
            observed_by_o[(z, w)][xi] = weight
            obs_j_prob[(z, w, j)] += weight
            y_prob[Yvalue] += weight
            ay_weights[Yvalue][A] += weight
            zy_weights[Yvalue][z] += weight
            zyo_prob[(z, Yvalue)] += weight
            azY_weights[(z, Yvalue)][A] += weight
            dy_weights[Yvalue][direction] += weight
            xy_weights[Yvalue][p2(A)] += weight
            dzy_weights[(z, Yvalue)][direction] += weight
            B_mass[B] += weight
            A_mass[A] += weight
            y_j_chains[(Yvalue, j)].append((xi, weight))

assert sum(obs_prob.values(), Fraction(0)) == 1
assert all(mass == Fraction(1, n) for mass in B_mass.values())
assert len(A_mass) == n and all(mass == Fraction(1, n) for mass in A_mass.values())
print(f"genuine chain law: PASS ({n} lines, {len(chains)} legal tuples)")
print("P_0 degrees:", sorted(set(deg_s.values())),
      "P_1 degrees:", sorted(set(deg_v.values())))


def H(weights):
    total = sum(weights.values(), Fraction(0))
    assert total > 0
    return -sum((value/total)*log(value/total)
                for value in weights.values() if value)


def legal_candidates(z, w):
    out = []
    for xi0 in range(3):
        direction = ((w[0]-xi0)/lam, w[1]/lam)
        if direction not in directions:
            continue
        C = next(g for g in lines if g[1] == direction)
        V = p_v(C)
        B = ((xi0, 0), (V[0]-xi0, V[1]))
        if B not in line_set:
            continue
        A = ((xi0, 0), (z[0]-xi0, z[1]))
        if A not in line_set:
            continue
        assert p_s(A) == p_s(B) and p_v(B) == p_v(C)
        ds = deg_s[p_s(B)]
        dv = deg_v[V]
        j = (floor(log2(ds)), floor(log2(dv)))
        weight = Fraction(1, n*ds*dv)
        out.append(((A, B, C), j, weight))
    return out

# Reconstruction must reproduce exactly the observed candidates and masses.
for (z, w), mass in obs_prob.items():
    candidates = legal_candidates(z, w)
    assert candidates
    assert sum((item[2] for item in candidates), Fraction(0)) == mass
    assert {item[0]: item[2] for item in candidates} == observed_by_o[(z, w)]
print("legal reconstruction and exact output-fiber masses: PASS")

expected_log_l = Fraction(0)
conditional_entropy = 0.0
conditional_J_entropy = 0.0
max_ratio = Fraction(1)
nontrivial_strata = 0
varying_weight_strata = 0
for (z, w), output_probability in obs_prob.items():
    candidates = legal_candidates(z, w)
    all_weights = {item[0]: item[2] for item in candidates}
    conditional_entropy += float(output_probability)*H(all_weights)
    by_j = defaultdict(list)
    for xi, j, weight in candidates:
        by_j[j].append((xi, weight))
    j_weights = {j: sum((x[1] for x in items), Fraction(0))
                 for j, items in by_j.items()}
    conditional_J_entropy += float(output_probability)*H(j_weights)
    for j, items in by_j.items():
        L = len(items)
        stratum_probability = obs_j_prob[(z, w, j)]
        assert stratum_probability == j_weights[j]
        expected_log_l += stratum_probability*log(L)
        ratio = max(x[1] for x in items)/min(x[1] for x in items)
        max_ratio = max(max_ratio, ratio)
        assert ratio <= 4
        h_cond = H({xi: weight for xi, weight in items})
        if L > 1:
            nontrivial_strata += 1
            assert log(L)-log(4) <= h_cond+1e-12 <= log(L)+1e-12
        if ratio > 1:
            varying_weight_strata += 1

assert nontrivial_strata > 0
assert varying_weight_strata > 0
assert max_ratio > 1
lower = expected_log_l-log(4)
upper = expected_log_l+2*log(1+floor(log2(n)))
assert lower-1e-12 <= conditional_entropy <= upper+1e-12
H_Xi_OJ = conditional_entropy-conditional_J_entropy
assert expected_log_l-log(4)-1e-12 <= H_Xi_OJ <= expected_log_l+1e-12
print("degree strata: nontrivial =", nontrivial_strata,
      "varying-weight =", varying_weight_strata,
      "maximum weight ratio =", float(max_ratio))
print("genuine E log L =", float(expected_log_l))
print("H(Xi|Z,W) =", conditional_entropy,
      "; bounds =", (float(lower), float(upper)))
print("genuine dyadic entropy inequalities: PASS")

# Exact recovery entropy identities on the same genuine chain law.
H_A_Y = sum(float(y_prob[y])*H(ay_weights[y]) for y in y_prob)
H_Z_Y = sum(float(y_prob[y])*H(zy_weights[y]) for y in y_prob)
H_A_ZY = sum(float(zyo_prob[zy])*H(azY_weights[zy]) for zy in zyo_prob)
H_D_Y = sum(float(y_prob[y])*H(dy_weights[y]) for y in y_prob)
H_X_Y = sum(float(y_prob[y])*H(xy_weights[y]) for y in y_prob)
H_D_ZY = sum(float(zyo_prob[zy])*H(dzy_weights[zy]) for zy in zyo_prob)
assert abs(H_A_Y-(H_Z_Y+H_A_ZY)) < 1e-10
assert abs(H_A_ZY-conditional_entropy) < 1e-10
assert abs(H_A_ZY-H_D_ZY) < 1e-10
assert abs(H_D_Y-H_X_Y) < 1e-10
print("a_y=b_r+w_r and H(Xi|Z,W)=w_r: PASS")
print("b_u=H(D|Y)=H(X|Y), w_r=H(D|Z,Y): PASS")

# Distinct-projection collision budget, checked on every realized (Y,j).
for (Yvalue, j), items in y_j_chains.items():
    population = {item[0][0] for item in items}  # unique first lines
    L = len(population)
    assert L == len(items)  # (A,Y) has a unique legal completion here
    collision_sum = 0
    for rv in (1, 2, 3):
        partition = Counter(p_r(A, rv) for A in population)
        collision_sum += sum(k*(k-1)//2 for k in partition.values())
    assert collision_sum <= L*(L-1)//2
print("distinct-projection collision budget on all finite (Y,j) fibers: PASS")
print("ALL CONTROLS PASS; finite computations are not an asymptotic proof")
