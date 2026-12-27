#!/usr/bin/env python3
"""Entropy LP controls for X,Y,X+Y,X-Y with a one-copy extension."""
from itertools import combinations
import numpy as np
from scipy.optimize import linprog


def members(mask):
    return [i for i in range(8) if mask >> i & 1]


def solve(copy_C=None, copy_B=0, verbose=False):
    n = 5 if copy_C is not None else 4
    masks = list(range(1 << n))
    idx = {s: i for i, s in enumerate(masks)}
    W = 1 << 4 if n == 5 else 0
    ORIG = (1 << 4) - 1
    rows, rhs = [], []

    def eq(terms, value=0):
        row = np.zeros(1 << n)
        for s, c in terms.items():
            row[idx[s]] += c
        rows.append(row); rhs.append(value)

    def equality(terms, value=0):
        eq(terms, value)
        eq({s: -c for s, c in terms.items()}, -value)

    def addterms(*term_dicts):
        out = {}
        for terms in term_dicts:
            for s, c in terms.items():
                out[s] = out.get(s, 0) + c
        return {s: c for s, c in out.items() if c}

    equality({0: 1})
    # Nonnegativity of conditional entropy (monotonicity).
    for i in range(n):
        for C in masks:
            if not C >> i & 1:
                eq({C | 1 << i: -1, C: 1})
    # Elemental Shannon inequalities I(i;j|C) >= 0.
    for i, j in combinations(range(n), 2):
        for C in masks:
            if C & ((1 << i) | (1 << j)):
                continue
            eq({C | 1 << i: -1, C | 1 << j: -1,
                C: 1, C | 1 << i | 1 << j: 1})
    # Any pair of X,Y,X+Y,X-Y determines all four over Q.
    for s in masks:
        if s != ORIG and not s & ~ORIG and (s & ORIG).bit_count() >= 2:
            equality({s: 1, ORIG: -1})
    # Normalize H(X),H(Y),H(X+Y) <= 1.
    for s in (1, 2, 4):
        eq({s: 1}, 1)
    if copy_C is not None:
        C, B = copy_C, copy_B
        assert C and not C & B and not C & ~ORIG and not B & ~ORIG
        # If U contains B: H(W,U)=H(U)+H(C|B).
        for U in masks:
            if U & ~ORIG or U & B != B:
                continue
            equality(addterms({W | U: 1}, {U: -1}, {C | B: -1}, {B: 1}))
        # If T is contained in B: (W,T) has the law of (C,T).
        for T in masks:
            if not T & ~B:
                equality({W | T: 1, C | T: -1})
    res = linprog(-np.eye(1 << n)[idx[8]], A_ub=np.array(rows),
                  b_ub=np.array(rhs), bounds=[(None, None)] * (1 << n),
                  method='highs')
    if not res.success:
        raise RuntimeError(res.message)
    if verbose:
        print('status', res.message)
        print('objective H(X-Y) =', -res.fun)
        for s in masks:
            print(f'{s:02x} {members(s)}: {res.x[idx[s]]:.12g}')
    return -res.fun, res


if __name__ == '__main__':
    value, _ = solve()
    print(f'Shannon only: {value:.12g}')
    ORIG = 15
    best = (value, None)
    for C in range(1, ORIG + 1):
        for B in range(ORIG + 1):
            if C & B:
                continue
            value, _ = solve(C, B)
            if value < best[0] - 1e-8:
                best = (value, (C, B))
                print(f'improvement C={C:04b} B={B:04b}: {value:.12g}')
    print('best one-copy value and (C,B):', best)
