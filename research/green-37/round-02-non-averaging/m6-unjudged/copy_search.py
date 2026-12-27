#!/usr/bin/env python3
"""Search valid iterated copy-lemma Shannon LPs for the four-form problem.

A step (C,B) adds W copying the joint variables C given disjoint B, with
W conditionally independent of all previous variables given B.  All entropy
equations below follow directly from that construction.  No non-Shannon
inequality is inserted as an unproved input.
"""
from itertools import combinations
from functools import lru_cache
import numpy as np
from scipy.optimize import linprog

ORIG = 15


def addterms(out, s, c=1):
    out[s] = out.get(s, 0) + c


@lru_cache(None)
def base_rows(n):
    masks = range(1 << n)
    rows = []
    def row(terms):
        a = np.zeros(1 << n)
        for s, c in terms:
            a[s] += c
        rows.append(a)
    row([(0, 1)]); row([(0, -1)])
    for i in range(n):
        for C in masks:
            if not C >> i & 1:
                row([(C | 1 << i, -1), (C, 1)])
    for i, j in combinations(range(n), 2):
        for C in masks:
            if not C & ((1 << i) | (1 << j)):
                row([(C | 1 << i, -1), (C | 1 << j, -1),
                     (C, 1), (C | 1 << i | 1 << j, 1)])
    if n >= 4:
        full = (1 << n) - 1
        for s in range(1, ORIG + 1):
            if s != ORIG and s.bit_count() >= 2:
                row([(s, 1), (ORIG, -1)])
                row([(s, -1), (ORIG, 1)])
    # Padding rows are not needed: extension matrices are expanded explicitly.
    return rows


def copy_rows(n, C, B):
    """Rows for adding variable n-1; C,B are masks on old n-1 variables."""
    assert n >= 2 and C and not C & B
    assert C < 1 << (n - 1) and B < 1 << (n - 1)
    W = 1 << (n - 1)
    old = W - 1
    rows = []
    def equality(terms):
        a = np.zeros(1 << n)
        for s, c in terms:
            a[s] += c
        rows.extend((a, -a))
    for U in range(old + 1):
        if U & B == B:
            terms = {}
            addterms(terms, W | U)
            addterms(terms, U, -1)
            addterms(terms, C | B, -1)
            addterms(terms, B)
            equality([(s, c) for s, c in terms.items() if c])
    for T in range(old + 1):
        if not T & ~B:
            equality([(W | T, 1), (C | T, -1)])
    return rows


def extend_rows(rows, n):
    if not rows:
        return []
    out = []
    for a in rows:
        b = np.zeros(1 << (n + 1))
        b[:1 << n] = a
        out.append(b)
    return out


def solve(steps=()):
    n = 4
    rows = list(base_rows(4))
    for C, B in steps:
        n += 1
        rows = extend_rows(rows, n - 1) + copy_rows(n, C, B)
    # base_rows has no RHS except zero; singleton normalization RHS is one.
    rhs = np.zeros(len(rows))
    # Rebuild normalization rows explicitly to avoid tagged-row bookkeeping.
    for s in (1, 2, 4):
        a = np.zeros(1 << n); a[s] = 1
        rows.append(a); rhs = np.append(rhs, 1.)
    c = np.zeros(1 << n); c[8] = -1
    res = linprog(c, A_ub=np.array(rows), b_ub=rhs,
                  bounds=[(None, None)] * (1 << n), method='highs')
    if not res.success:
        raise RuntimeError((steps, res.message))
    return -res.fun, res


def steps_single(n, allow_empty=True):
    for C in range(n):
        for B in range(n):
            if C != B:
                yield (1 << C, 0 if B == n else 1 << B)
        if allow_empty:
            yield (1 << C, 0)


if __name__ == '__main__':
    print('base', solve()[0])
    best = (2., None)
    first = list(steps_single(4))
    # Include joint-copy choices in the first step as well.
    first += [(C, B) for C in range(1, 16) for B in range(16)
              if C & B == 0 and C.bit_count() > 1]
    print('first-step choices', len(first))
    for i, step1 in enumerate(first):
        nxt = [(C, B) for C in range(1, 32) for B in range(32)
               if C & B == 0 and C.bit_count() == 1 and B.bit_count() <= 1]
        for step2 in nxt:
            value, _ = solve((step1, step2))
            if value < best[0] - 1e-7:
                best = value, (step1, step2)
                print('improvement', best, flush=True)
        if i % 10 == 0:
            print('progress', i, 'best', best, flush=True)
    print('BEST', best)
