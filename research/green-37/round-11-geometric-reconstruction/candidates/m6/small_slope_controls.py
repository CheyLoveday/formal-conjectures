#!/usr/bin/env python3
"""Exact finite controls for SMALL_SLOPE_COUNTERMODELS.md.

Part A constructs explicit finite RATIONAL direction-unique graphs in Z^2
for R={0,1}, {0,1,2}, {0,1,2,3} illustrating the asymptotic constructions of
Theorem D.  The asymptotic statement itself is proved in the markdown by the
probabilistic Paley-Zygmund argument; these are finite controls only.

Part B constructs exact FINITE-FIELD linear controls at p=3,5,7.  They are
explicitly NOT rational graphs and not Green-37 counterexamples; they check
the linear-subspace mechanism behind the slope-count exponent m/(m-1).
"""
import json
import math
import random
from fractions import Fraction

import numpy as np


def rational_instance(m, slopes, M, seed):
    fr = [Fraction(s) for s in slopes]
    L = 1
    for f in fr:
        L = math.lcm(L, f.denominator)
    mr = [int(f * L) for f in fr]
    assert len(set(mr)) == m
    Amax = max(abs(x) for x in mr)
    N = int(math.floor(M ** (m / (m - 1))))
    K = max(1, N // (4 * Amax))
    rng = np.random.default_rng(seed)
    Bs = [np.zeros(N + 1, dtype=np.int8) for _ in range(m)]
    for i in range(m):
        idx = rng.choice(np.arange(1, N + 1), size=M, replace=False)
        Bs[i][idx] = 1
    lo = Amax * K + 1
    hi = N - Amax * K
    assert hi > lo
    arr = np.arange(lo, hi + 1)
    good = []
    for k in range(1, K + 1):
        # The first factor must also be shifted by mr[0]*k (important when
        # the slope set contains negative slopes or does not start at 0).
        sh0 = lo + mr[0] * k
        eh0 = hi + mr[0] * k
        assert 1 <= sh0 and eh0 <= N
        mask = Bs[0][sh0:eh0 + 1].astype(bool)
        for i in range(1, m):
            sh = lo + mr[i] * k
            eh = hi + mr[i] * k
            assert 1 <= sh and eh <= N
            mask = mask & Bs[i][sh:eh + 1].astype(bool)
            if not mask.any():
                break
        inds = np.flatnonzero(mask)
        if len(inds) > 0:
            good.append((int(arr[inds[0]]), k))
    lines = [(a, L * k) for a, k in good]  # a,d in Z
    proj = [set() for _ in range(m)]
    dirs = set()
    for a, d in lines:
        assert d > 0 and d not in dirs
        dirs.add(d)
        for i, r in enumerate(fr):
            val = a + r * d
            assert val.denominator == 1
            val_int = int(val)
            assert 1 <= val_int <= N
            proj[i].add(val_int)
    maxP = max(len(s) for s in proj)
    ratio = math.log(len(lines)) / math.log(maxP)
    return {
        'm': m,
        'slopes': [str(r) for r in fr],
        'M': M,
        'N': N,
        'K': K,
        'Amax': Amax,
        'AmaxK_lo': lo,
        'AmaxK_hi': hi,
        'B_sizes': [int(np.sum(B)) for B in Bs],
        'num_lines': len(lines),
        'projection_sizes': [len(s) for s in proj],
        'max_projection': maxP,
        'log_ratio': ratio,
        'lines': lines,
    }


def ff_subspace_control(p, seed):
    rng = random.Random(seed)

    def span(u, v):
        return {
            (
                (a * u[0] + b * v[0]) % p,
                (a * u[1] + b * v[1]) % p,
                (a * u[2] + b * v[2]) % p,
            )
            for a in range(p)
            for b in range(p)
        }

    inv2 = pow(2, -1, p)
    for trial in range(500):
        subs = []
        while len(subs) < 3:
            u = tuple(rng.randrange(p) for _ in range(3))
            v = tuple(rng.randrange(p) for _ in range(3))
            S = span(u, v)
            if len(S) == p * p:
                subs.append((u, v, S))
        V0, V1, V2 = subs
        sols = []
        for v0 in V0[2]:
            for v2 in V2[2]:
                v1 = tuple(((v0[i] + v2[i]) * inv2) % p for i in range(3))
                if v1 in V1[2]:
                    # line intercept a=v0, direction d=v1-v0
                    a = v0
                    d = tuple((v1[i] - v0[i]) % p for i in range(3))
                    sols.append((a, d, v0, v1, v2))
        dirs = {s[1] for s in sols}
        if len(sols) == p ** 3 and len(dirs) == p ** 3:
            # verify projections lie in V_i and direction uniqueness / line recovery
            proj = [set() for _ in range(3)]
            for a, d, v0, v1, v2 in sols:
                pts = [tuple((a[i] + t * d[i]) % p for i in range(3)) for t in (0, 1, 2)]
                assert pts[0] in V0[2] and pts[1] in V1[2] and pts[2] in V2[2]
                for t in range(3):
                    proj[t].add(pts[t])
            assert [len(s) for s in proj] == [p * p] * 3
            return {
                'p': p,
                'trial': trial,
                'bases': [[list(V0[0]), list(V0[1])], [list(V1[0]), list(V1[1])], [list(V2[0]), list(V2[1])]],
                'num_lines': len(sols),
                'num_distinct_directions': len(dirs),
                'projection_sizes': [len(s) for s in proj],
                'log_ratio': math.log(len(sols)) / math.log(p * p),
                'note': 'finite-field linear control; NOT a rational graph and NOT a Green-37 counterexample',
            }
    raise RuntimeError('no linear subspace control found')


def main():
    instances = []
    specs = [
        (2, [0, 1], 512, 42, (8, 5)),          # beta=8/5=1.6
        (3, [0, 1, 2], 1024, 42, (11, 10)),    # beta=11/10=1.1
        (3, ['0', '1/2', 1], 1024, 43, (11, 10)),  # fractional slopes
        (3, [-1, 0, 1], 1024, 44, (11, 10)),   # negative slopes
        (4, [0, 1, 2, 3], 256, 42, (1, 1)),    # beta=1 sanity
    ]
    for m, slopes, M, seed, (bp, bq) in specs:
        rec = rational_instance(m, slopes, M, seed)
        # exact integer check |G|^q > (maxP)^p
        lhs = rec['num_lines'] ** bq
        rhs = rec['max_projection'] ** bp
        rec['beta_test'] = f'{bp}/{bq}'
        rec['exact_violation_constant_one'] = bool(lhs > rhs)
        rec['exact_check'] = f'{rec["num_lines"]}^{bq} > {rec["max_projection"]}^{bp}: {lhs > rhs}'
        instances.append(rec)

    finite_field = [ff_subspace_control(p, 1000 + p) for p in (3, 5, 7)]

    out = {
        'rational_controls': instances,
        'finite_field_controls': finite_field,
        'scope': 'Finite controls only. Asymptotic lower bounds are proved in SMALL_SLOPE_COUNTERMODELS.md. Finite-field controls are not rational and not Green-37 adverse sequences.',
    }
    with open('small_slope_instances.json', 'w', encoding='utf-8') as f:
        json.dump(out, f, indent=2, sort_keys=True)
    print('RATIONAL CONTROLS')
    for rec in instances:
        print({
            'm': rec['m'], 'slopes': rec['slopes'], 'M': rec['M'], 'N': rec['N'],
            'num_lines': rec['num_lines'], 'max_projection': rec['max_projection'],
            'log_ratio': rec['log_ratio'], 'beta_test': rec['beta_test'],
            'exact_violation_constant_one': rec['exact_violation_constant_one'],
            'exact_check': rec['exact_check'],
        })
    print('FINITE FIELD CONTROLS (NOT RATIONAL)')
    for rec in finite_field:
        print({k: rec[k] for k in ('p', 'num_lines', 'num_distinct_directions', 'projection_sizes', 'log_ratio')})
    print('ALL SMALL-SLOPE CONTROLS DONE')


if __name__ == '__main__':
    main()
