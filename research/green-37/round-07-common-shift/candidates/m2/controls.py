#!/usr/bin/env python3
"""Exact controls for height_roster.md.

These are finite/symbolic checks, not a verification of the asymptotic chain
premises and not a full-premise countermodel.
"""
from fractions import Fraction
from math import comb, log
import random
import sympy as sp


def height(x: Fraction) -> int:
    return max(abs(x.numerator), x.denominator)


def roster(H: int) -> set[Fraction]:
    # Every rational of height at most H has a numerator in [-H,H] and a
    # denominator in [1,H]. Duplicates are removed by Fraction.
    return {Fraction(p, q) for p in range(-H, H + 1)
            for q in range(1, H + 1)}


# 1. Exact rational-roster and coefficient-height bounds.
for H in range(1, 41):
    R = roster(H)
    assert 0 in R
    assert len(R) <= 2 * H * H + 1
    for x in R:
        assert height(x) <= H

small_rationals = sorted(roster(3), key=lambda x: (height(x), x))
rng = random.Random(3706)
height_tests = 0
for _ in range(1000):
    c = rng.choice([x for x in small_rationals if x != 0])
    r, s, u = rng.sample(small_rationals, 3)
    lam = c * (r - s) / (r - u)
    assert lam != 0
    assert height(lam) <= 4 * height(c) * height(r)**2 * height(s) * height(u)
    height_tests += 1

# 2. Projective first- and second-cut identities, over exact rational functions.
r, s, u, v, t, c, lam = sp.symbols('r s u v t c lambda', nonzero=True)
Ps, dB, D, X, dA = sp.symbols('P_s d_B D X d_A')
tp = v + lam * (t - v) / (t - s)
PtB = Ps + (t - s) * dB
Pv = Ps + (v - s) * dB
PtprimeC = Pv + (tp - v) * D
W = Ps + lam * D
first_cut_rhs = (s - v) / (t - v) * PtB + (t - s) / (t - v) * PtprimeC
assert sp.simplify(first_cut_rhs - W) == 0

# Z=P_r(A)=X+(r-u)d_A and P_s(A)=X+(s-u)d_A.
Z = X + (r - u) * dA
PsA = X + (s - u) * dA
Y = X + c * D
lam_r = c * (r - s) / (r - u)
Wr = PsA + lam_r * D
second_cut_rhs = (u - s) / (r - s) * Z + (r - u) / (r - s) * Wr
assert sp.simplify(second_cut_rhs - Y) == 0

# The common-shift invariant used in the audit. No direction-sign formula
# for d(A_t) is needed here.
shift_t = sp.symbols('shift_t', nonzero=True)
delta_X = (r - u) / (r - s) * shift_t
delta_D = -shift_t / lam_r
assert sp.simplify(delta_X + c * delta_D) == 0

# 3. Saturation algebra and the exact below-cubic deficit.
h, rho = sp.symbols('h rho')
F = h**3 - 4 * h + 2
z0_sat = 1 / (h - 1)
b_old = 1 + z0_sat - h
a = 2 * h - 2
assert sp.factor(b_old - a / h) == sp.factor(-F / (h * (h - 1)))

q = 2 - rho
z0 = (h * q - 2 * h + 1) / (h - 1)
y_upper = (h * z0 - 2 * h + 2) / (h - 1)
y_lower = h - rho
assert sp.factor(y_upper - y_lower) == sp.factor(
    -(F + (2 * h - 1) * rho) / (h - 1)**2)

# 4. Exact cross-slope collision identity on a nonuniform finite law.
lines = [(0, 0), (2, 1), (-1, 2), (5, 4), (3, 7)]  # distinct directions
weights = [Fraction(k) for k in (1, 2, 3, 4, 5)]
total_weight = sum(weights)
nu = [w / total_weight for w in weights]
Delta = sum(p * p for p in nu)
R = [-2, -1, 0, 1, 2, 3]
collision_sum = Fraction(0)
for slope in R:
    images = [a + slope * d for a, d in lines]
    C = Fraction(0)
    for image in set(images):
        atom = sum((nu[i] for i, value in enumerate(images) if value == image),
                   Fraction(0))
        C += atom * atom
    assert C >= Delta
    collision_sum += C - Delta
assert collision_sum <= 1

# Unweighted form, including the actual fiber partitions.
pair_sum = 0
for slope in R:
    images = [a + slope * d for a, d in lines]
    pair_sum += sum(comb(images.count(image), 2) for image in set(images))
assert pair_sum <= comb(len(lines), 2)

# 5. Dyadic weight ratios and the exact stratum entropy sandwich.
# Posterior weights are proportional to 1/(deg_s*deg_v). Every pair in a
# dyadic bin has weight ratio <4; H(j) lies between log L_j-log4 and log L_j.
candidates = [(ds, dv) for ds in range(1, 18) for dv in range(1, 18)]
def floorlog2(n: int) -> int:
    return n.bit_length() - 1

bins: dict[tuple[int, int], list[tuple[int, int]]] = {}
for ds, dv in candidates:
    bins.setdefault((floorlog2(ds), floorlog2(dv)), []).append((ds, dv))
for pairs in bins.values():
    raw = [Fraction(1, ds * dv) for ds, dv in pairs]
    norm = sum(raw)
    probs = [w / norm for w in raw]
    assert max(raw) < 4 * min(raw)
    Hbin = -sum(float(p) * log(float(p)) for p in probs)
    L = len(pairs)
    assert Hbin <= log(L) + 1e-12
    assert Hbin >= log(L) - log(4) - 1e-12

# 6. Exact average-to-uniform budget (U1), plus a scalar warning.
def bad_budget(p: list[float], tau: float, eps: float, delta: float) -> float:
    assert all(x >= tau for x in p)
    assert sum(p) / len(p) <= tau + eps
    bad = sum(x > tau + delta for x in p)
    assert bad <= len(p) * eps / delta + 1e-12
    return bad

bad_budget([0.8] * 99 + [1.0], 0.8, 0.002, 0.1)
print('PASS roster bounds: H=1..40; |R(H)|<=2H^2+1')
print(f'PASS lambda height bound: {height_tests} exact rational tuples')
print('PASS exact first-cut, second-cut, and common-shift Y identities')
print('PASS cubic deficit and saturation sandwich algebra')
print(f'PASS weighted collision sum={collision_sum}<=1; unweighted pair sum={pair_sum}')
print(f'PASS dyadic bins: {len(bins)} strata on {len(candidates)} candidates')
print('PASS scalar average-to-uniform control (not a graph/chain model)')
print('SCOPE: finite/symbolic controls only; no asymptotic premise or full-premise countermodel checked')
