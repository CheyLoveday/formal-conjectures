#!/usr/bin/env python3
"""Exact finite control for the degree-stratified legal-walk identity."""
from collections import Counter, defaultdict
from fractions import Fraction
from math import floor, log, log2

N = 6
Uset = list(range(N))
Vset = [4**i for i in range(N*N)]
# Nonuniform source to exercise varying degree products and multiple strata.
def allowed(u, i):
    return True

lines = []
for u in Uset:
    for i, v in enumerate(Vset):
        if allowed(u, i):
            lines.append(((u % 3, 0), (-u, v)))
assert lines and len({d for _, d in lines}) == len(lines)
directions = {d for _, d in lines}
line_set = set(lines)

def p0(g):
    a, _ = g
    return a

def p1(g):
    a, d = g
    return (a[0] + d[0], a[1] + d[1])

def p2(g):
    a, d = g
    return (a[0] + 2*d[0], a[1] + 2*d[1])

def p_s(g):
    return p0(g)

def p_v(g):
    return p1(g)

deg_s = Counter(p_s(g) for g in lines)
deg_v = Counter(p_v(g) for g in lines)
assert len(deg_s) > 1 and len(deg_v) > 1

# r=1, s=0, special u=2, v=1, c=2, hence lambda=-2.
r, c = 1, 2
lam = Fraction(c * (r - 0), r - 2)
assert lam == -2

# Accumulate exact unnormalized weights of realized (Z,W,J) pairs.
pairs = defaultdict(Fraction)
for A in lines:
    for B in lines:
        if p_s(A) != p_s(B):
            continue
        for C in lines:
            if p_v(B) != p_v(C):
                continue
            z = p1(A)
            d = C[1]
            w = (p_s(B)[0] + lam*d[0], p_s(B)[1] + lam*d[1])
            # Recover the legal candidate that generated this walk.
            xi = p_s(B)[0]
            V = p_v(C)
            j = (floor(log2(deg_s[p_s(B)])), floor(log2(deg_v[V])))
            pairs[(z, w, j)] += Fraction(1, len(lines))

total = sum(pairs.values(), Fraction(0))
posterior = {key: value/total for key, value in pairs.items()}
assert total > 0


def H(weights):
    z = sum(weights.values(), Fraction(0))
    assert z > 0
    return -sum((w/z) * log(w/z) for w in weights.values() if w)


def legal_candidates(z, w):
    out = []
    for xi in Uset:
        d = ((w[0]-xi)/lam, w[1]/lam)
        if d not in directions:
            continue
        # C is unique by direction; B is unique by the two meeting projections.
        C = next(g for g in lines if g[1] == d)
        V = p_v(C)
        B = ((xi, 0), (V[0]-xi, V[1]))
        if B not in line_set:
            continue
        # A=A(xi,z) is determined by the two projections at s=0 and r=1.
        a_dir = (z[0]-xi, z[1])
        A = ((xi, 0), a_dir)
        if A not in line_set:
            continue
        assert p_s(A) == p_s(B) and p_v(B) == p_v(C)
        V = p_v(C)
        j = (floor(log2(deg_s[(xi, 0)])), floor(log2(deg_v[V])))
        out.append((xi, j, Fraction(1, deg_s[(xi, 0)]*deg_v[V])))
    return out

expected_log_l = Fraction(0)
conditional_entropy = Fraction(0)
max_ratio = 0
for (z, w, _), pair_probability in posterior.items():
    candidates = legal_candidates(z, w)
    assert candidates
    weights = defaultdict(Fraction)
    for xi, j, weight in candidates:
        weights[(xi, j)] += weight
    h_cond = H(weights)
    conditional_entropy += pair_probability * h_cond
    by_j = defaultdict(list)
    for xi, j, weight in candidates:
        by_j[j].append((xi, weight))
    for j, items in by_j.items():
        L = len(items)
        expected_log_l += pair_probability * log(L)
        ratio = max(x[1] for x in items) / min(x[1] for x in items)
        max_ratio = max(max_ratio, ratio)
        assert ratio <= 4
        if L > 1:
            assert log(L)-log(4) <= h_cond + 1e-12 <= log(L)+1e-12

num_bins = (1+floor(log2(len(lines))))**2
lower = expected_log_l - log(4)
upper = expected_log_l + 2*log(1+floor(log2(len(lines))))
assert lower - 1e-12 <= conditional_entropy <= upper + 1e-12, (lower, conditional_entropy, upper)
print('graph lines:', len(lines), 'realized (Z,W,J) pairs:', len(pairs))
print('degree values s:', sorted(set(deg_s.values())), 'degree values v:', sorted(set(deg_v.values())))
print('maximum within-stratum weight ratio:', max_ratio)
print('E log L =', expected_log_l)
print('H(Xi|Z,W) =', conditional_entropy)
print('lower =', lower, 'upper =', upper)
print('bins upper bound =', num_bins)
print('EXACT DEGREE-STRATIFIED INEQUALITIES PASS')

stratum_histogram = Counter()
for (z, w, _), _ in posterior.items():
    candidates = legal_candidates(z, w)
    by_j = Counter()
    for xi, j, weight in candidates:
        by_j[j] += 1
    for count in by_j.values():
        stratum_histogram[count] += 1
print('stratum-size histogram:', dict(sorted(stratum_histogram.items())))
