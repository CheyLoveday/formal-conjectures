#!/usr/bin/env python3
"""Two-independent-copy entropy LP with exact Zhang--Yeung constraints.

Coordinates in each copy are X,Y,Z=X+Y,D=X-Y.  Any two coordinates in a
copy determine that whole copy.  The two copies are independent and have
the same law.  ZY is used in the primary form
  2 I(U;V) <= I(Z;X)+I(Z;(U,V))+3 I(U;V|Z)+I(U;V|X).
"""
from itertools import combinations, permutations
import numpy as np
from scipy.sparse import coo_matrix
from scipy.optimize import linprog


def swap_copy(s):
    return ((s & 15) << 4) | ((s & 240) >> 4)


def closure(s):
    out = s
    if (s & 15).bit_count() >= 2:
        out |= 15
    if (s >> 4).bit_count() >= 2:
        out |= 240
    return out


def mi_terms(a, b, cond=0):
    """Entropy coefficient list for I(a;b|cond), as integer masks."""
    ac, bc, abc = a | cond, b | cond, a | b | cond
    return [(ac, 1), (bc, 1), (abc, -1), (cond, -1)]


def zy_terms(u, v, z, x):
    """LHS minus RHS of the displayed ZY inequality."""
    t = {}
    def add(terms, weight=1):
        for s, c in terms:
            t[s] = t.get(s, 0) + weight*c
    add(mi_terms(u, v), 2)
    add(mi_terms(z, x), -1)
    add(mi_terms(z, u | v), -1)
    add(mi_terms(u, v, z), -3)
    add(mi_terms(u, v, x), -1)
    return [(s, c) for s, c in t.items() if c]


def solve(use_zy=True, verbose=False):
    n = 8
    ri, ci, data, rhs = [], [], [], []
    def add(terms, b=0, equality=False):
        nonlocal rhs
        for sign in ((1, -1) if equality else (1,)):
            r = len(rhs)
            for s, c in terms:
                if c:
                    ri.append(r); ci.append(s); data.append(sign*c)
            rhs.append(sign*b)
    add([(0, 1)], equality=True)
    # Basic Shannon inequalities.
    for i in range(n):
        for C in range(1 << n):
            if not C >> i & 1:
                add([(C | 1 << i, -1), (C, 1)])
    for i, j in combinations(range(n), 2):
        for C in range(1 << n):
            if not C & ((1 << i) | (1 << j)):
                add([(C | 1 << i, -1), (C | 1 << j, -1),
                     (C, 1), (C | 1 << i | 1 << j, 1)])
    # Exact algebraic and two-copy constraints.
    for s in range(1 << n):
        cl = closure(s)
        if cl != s:
            add([(s, 1), (cl, -1)], equality=True)
        sw = swap_copy(s)
        if sw != s:
            add([(s, 1), (sw, -1)], equality=True)
        left, right = s & 15, s & 240
        if left and right:
            add([(s, 1), (left, -1), (right, -1)], equality=True)
    for s in (1, 2, 4):
        add([(s, 1)], 1)
    if use_zy:
        for u, v, z, x in permutations(range(n), 4):
            add(zy_terms(1 << u, 1 << v, 1 << z, 1 << x))
    A = coo_matrix((data, (ri, ci)), shape=(len(rhs), 1 << n)).tocsr()
    c = np.zeros(1 << n); c[8] = -1
    res = linprog(c, A_ub=A, b_ub=np.array(rhs),
                  bounds=[(None, None)] * (1 << n), method='highs')
    if not res.success:
        raise RuntimeError(res.message)
    if verbose:
        print('rows', len(rhs), 'nnz', A.nnz, 'objective', -res.fun)
        for s in range(256):
            if s == closure(s) and not ((s & 15) and (s >> 4)) and s <= swap_copy(s):
                print(f'{s:08b}: {res.x[s]:.12g}')
    return -res.fun, res


if __name__ == '__main__':
    print('Shannon', solve(False)[0])
    print('ZY', solve(True)[0])
