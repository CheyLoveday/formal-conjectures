#!/usr/bin/env python3
"""Independent exact audit of round-06-degree-stratified/controls.py.

This checks the actual finite artifact, not a replacement model. It neither
edits the source nor treats the finite graph as an asymptotic counterexample.
"""
from collections import defaultdict, Counter
from contextlib import redirect_stdout
from fractions import Fraction
from io import StringIO
from math import log
from pathlib import Path
import runpy

SOURCE = Path("../../../research/green-37/round-06-degree-stratified/controls.py")
assert SOURCE.is_file(), SOURCE
with redirect_stdout(StringIO()):
    ns = runpy.run_path(str(SOURCE))

lines = ns["lines"]
p_s, p_v, p1 = ns["p_s"], ns["p_v"], ns["p1"]
deg_s, deg_v, lam = ns["deg_s"], ns["deg_v"], ns["lam"]
script_posterior = ns["posterior"]

# Independently enumerate B uniform, then A,C uniform in their meeting fibers.
genuine = defaultdict(Fraction)
walk_count = 0
for B in lines:
    da = deg_s[p_s(B)]
    dc = deg_v[p_v(B)]
    probability = Fraction(1, len(lines) * da * dc)
    for A in lines:
        if p_s(A) != p_s(B):
            continue
        for C in lines:
            if p_v(B) != p_v(C):
                continue
            z = p1(A)
            d = C[1]
            w = (p_s(B)[0] + lam*d[0], p_s(B)[1] + lam*d[1])
            j = (ns["floor"](ns["log2"](deg_s[p_s(B)])),
                 ns["floor"](ns["log2"](deg_v[p_v(C)])))
            genuine[(z, w, j)] += probability
            walk_count += 1
assert sum(genuine.values(), Fraction(0)) == 1
assert dict(genuine) == dict(script_posterior)

products = Counter(deg_s[p_s(B)] * deg_v[p_v(B)] for B in lines)
degree_s_values = sorted(set(deg_s.values()))
degree_v_values = sorted(set(deg_v.values()))
bin_pairs = sorted({j for _, _, j in genuine})
assert len(products) == 1 and len(bin_pairs) == 1

# Recompute the two advertised quantities directly from the genuine law.
legal_candidates = ns["legal_candidates"]
expected = 0.0
conditional = 0.0
by_zw = defaultdict(Fraction)
for (z, w, j), p in genuine.items():
    by_zw[(z, w)] += p
for (z, w, j), p in genuine.items():
    candidates = legal_candidates(z, w)
    matching = [(xi, weight) for xi, jj, weight in candidates if jj == j]
    assert matching
    expected += float(p) * log(len(matching))
for (z, w), p in by_zw.items():
    candidates = legal_candidates(z, w)
    weights = [weight for _, _, weight in candidates]
    total = sum(weights, Fraction(0))
    conditional += float(p) * ns["H"]({i: w for i, w in enumerate(weights)})

assert abs(expected - float(ns["expected_log_l"])) < 1e-12
assert abs(conditional - float(ns["conditional_entropy"])) < 1e-12
print(f"PASS: independently enumerated {walk_count} legal walks; genuine law sums to 1")
print("PASS: source posterior equals genuine chain law exactly on every (Z,W,J) atom")
print(f"REASON: every B has constant degree product {next(iter(products))}")
print(f"BIN COVERAGE: deg_s values={degree_s_values}, deg_v values={degree_v_values}, J values={bin_pairs}")
print("LIMIT: one degree product and one bin pair; within-stratum ratio is 1, not a varying-weight test")
print(f"PASS: recomputed E log L={expected:.15f}, H(Xi|Z,W)={conditional:.15f}")
print("SCOPE: finite identity control only; no q-maximality/caps/height premises tested")
