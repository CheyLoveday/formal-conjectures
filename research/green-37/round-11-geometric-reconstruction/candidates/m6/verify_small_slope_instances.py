#!/usr/bin/env python3
"""Independent re-check of small_slope_instances.json (no construction code reuse)."""
import json
import math
from fractions import Fraction

with open('small_slope_instances.json', encoding='utf-8') as f:
    data = json.load(f)

for rec in data['rational_controls']:
    slopes = [Fraction(s) for s in rec['slopes']]
    lines = [(int(a), int(d)) for a, d in rec['lines']]
    assert len(lines) == rec['num_lines'], 'line count mismatch'
    assert len(set(lines)) == len(lines), 'duplicate lines'
    dirs = [d for a, d in lines]
    assert len(set(dirs)) == len(dirs), 'directions not unique'
    proj_sets = [set() for _ in slopes]
    for a, d in lines:
        for i, r in enumerate(slopes):
            val = a + r * d
            assert val.denominator == 1, 'nonintegral projection'
            proj_sets[i].add(int(val))
    sizes = [len(s) for s in proj_sets]
    assert sizes == rec['projection_sizes'], (sizes, rec['projection_sizes'])
    maxP = max(sizes)
    assert maxP == rec['max_projection']
    num = len(lines)
    bp, bq = [int(z) for z in rec['beta_test'].split('/')]
    assert num ** bq > maxP ** bp, 'beta violation check failed'
    ratio = math.log(num) / math.log(maxP)
    assert abs(ratio - rec['log_ratio']) < 1e-12
    print(f"rational m={rec['m']} R={rec['slopes']}: {num} lines, {maxP} max projection, ratio={ratio:.12f}, beta {bp}/{bq} exact violation OK")

for rec in data['finite_field_controls']:
    p = rec['p']
    bases = rec['bases']
    V = []
    for (u, v) in bases:
        S = {((a * u[0] + b * v[0]) % p, (a * u[1] + b * v[1]) % p, (a * u[2] + b * v[2]) % p)
             for a in range(p) for b in range(p)}
        assert len(S) == p * p
        V.append(S)
    inv2 = pow(2, -1, p)
    sols = []
    for v0 in V[0]:
        for v2 in V[2]:
            v1 = tuple(((v0[i] + v2[i]) * inv2) % p for i in range(3))
            if v1 in V[1]:
                a = v0
                d = tuple((v1[i] - v0[i]) % p for i in range(3))
                sols.append((a, d))
    assert len(sols) == p ** 3 == rec['num_lines']
    dirs = {d for a, d in sols}
    assert len(dirs) == p ** 3 == rec['num_distinct_directions']
    proj = [set() for _ in range(3)]
    for a, d in sols:
        pts = [tuple((a[i] + t * d[i]) % p for i in range(3)) for t in (0, 1, 2)]
        for t in range(3):
            assert pts[t] in V[t]
            proj[t].add(pts[t])
    assert [len(s) for s in proj] == [p * p] * 3 == rec['projection_sizes']
    ratio = math.log(p ** 3) / math.log(p * p)
    assert abs(ratio - 1.5) < 1e-12
    print(f"finite-field p={p}: {p**3} lines, {p**3} directions, projections {p*p} each, ratio={ratio:.12f} (NOT rational)")

print('ALL SMALL-SLOPE INSTANCE RE-CHECKS PASS')
