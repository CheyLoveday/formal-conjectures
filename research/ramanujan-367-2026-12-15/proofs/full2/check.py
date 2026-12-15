"""Exact finite identities in the cubic critical-point obstruction. Standard library."""
from collections import defaultdict
from itertools import product
import json
from math import gcd, prod


def determinant(rows):
    """Fraction-free elimination with exact division and row pivoting."""
    rows = [row[:] for row in rows]
    n = len(rows)
    old, sign = 1, 1
    for k in range(n-1):
        pivot = next((i for i in range(k, n) if rows[i][k]), None)
        if pivot is None:
            return 0
        if k != pivot:
            rows[pivot], rows[k] = rows[k], rows[pivot]
            sign = -sign
        t = rows[k][k]
        for i in range(k+1, n):
            for j in range(k+1, n):
                a = t*rows[i][j] - rows[i][k]*rows[k][j]
                rows[i][j], rem = divmod(a, old)
                assert rem == 0
        old = t
    return sign*rows[-1][-1]


def resultant(f, g):
    # Ascending coefficients. Preserve leading zeros on specialisation.
    rows = []
    for a, n in [(f, len(g)-1), (g, len(f)-1)]:
        rows.extend([0]*i + a[::-1] + [0]*(n-1-i) for i in range(n))
    return determinant(rows)


def pair_conditions():
    # Sparse bivariate polynomials indexed by the powers of u and v.
    def add(*ps):
        out = defaultdict(int)
        for p in ps:
            for k, z in p.items():
                out[k] += z
        return {key: z for key, z in out.items() if z}

    def mul(p, q):
        out = defaultdict(int)
        for (a, b), z in p.items():
            for (c, d), w in q.items():
                out[a+c, b+d] += z*w
        return {key: z for key, z in out.items() if z}

    def scale(p, z):
        return {k: z*a for k, a in p.items() if z*a}

    one, u, v = {(0, 0): 1}, {(1, 0): 1}, {(0, 1): 1}
    q = [scale(v, -1), add(v, scale(u, -1)), add(u, scale(one, -1)), one]
    coeff = [one]
    for _ in range(6):
        out = [{} for _ in range(len(coeff)+3)]
        for i, p in enumerate(coeff):
            for j, s in enumerate(q):
                out[i+j] = add(out[i+j], mul(p, s))
        coeff = out
    # Remainders of T^i mod T^2+uT+v in (constant, linear) order.
    rem = [(one, {})]
    for _ in range(18):
        a, b = rem[-1]
        rem.append((scale(mul(v, b), -1), add(a, scale(mul(u, b), -1))))
    f0, f1 = [add(*(scale(mul(h, rem[i][j]), 2520//(i-9))
                    for i, h in enumerate(coeff) if i != 9)) for j in range(2)]
    b0, b1 = rem[9]
    return coeff[9], add(mul(f1, b0), scale(mul(f0, b1), -1))


def check_pair():
    c, d = pair_conditions()
    degree = lambda p: (max(i for i, j in p), max(j for i, j in p))
    assert (degree(c), degree(d)) == ((6, 4), (8, 13))

    def at(p, t):
        a = [0]*(degree(p)[0]+1)
        for (i, j), z in p.items():
            a[i] += z*t**j
        return a

    for t in range(111):
        r = resultant(at(c, t), at(d, t))
        h = t**6 + 27*t**5 + 189*t**4 + 722*t**3 + 189*t*t + 27*t + 1
        g = 4*t**6 - 297*t**5 + 3024*t**4 - 6346*t**3 + 3024*t*t - 297*t + 4
        assert r == 10**14 * 11**10 * t**48 * h * g**6
        assert h == (t*t+1)**3 + 27*t*(t*t+1)**2 + 186*t*t*(t*t+1) + 668*t**3
        assert g == 4*(t*t+1)**3 - 297*t*(t*t+1)**2 + 3012*t*t*(t*t+1) - 5752*t**3
    for z in range(23):
        assert (z**3 + 27*z*z + 186*z + 668) % 23
        assert (4*z**3 - 297*z*z + 3012*z - 5752) % 23
    return dict(degree_bound=110, determinant_checks=111, roots_mod_23=[0, 0])


def check_distinct():
    f = [0, 8, -27, 6, 1]
    g = [121, -330, 363, -176, 33, -3, 1]
    r = resultant(f, g)
    assert r == 3**6 * 11**2 * 13**3 * 17**3

    def binary(h, a, b):
        return sum(t*a**i*b**(len(h)-1-i) for i, t in enumerate(h))

    for x in range(7):
        A = x-2
        num = -2*(A**3+9*A*A+9*A+1)
        assert 3*x*(A*A+18*A-27) - 4*num == 11*(x**3+6*x*x-27*x+8)
        assert num**2 - 36*x*x*A**3 == 4*binary(g, x, 1)
    candidates = sorted(prod(p**j for p, j in zip((3, 11, 13, 17), exps))
                        for exps in product(range(2), repeat=4))
    survivors = {}
    for mod in (32, 81):
        squares = {i*i % mod for i in range(mod)}
        passed = set()
        for a, b in product(range(mod), repeat=2):
            if gcd(a, b, mod) != 1:
                continue
            F, G = binary(f, a, b), binary(g, a, b)
            for z in candidates:
                if (33*z*F) % mod in squares and z*G % mod in squares:
                    passed.add(z)
        survivors[mod] = sorted(passed)
    assert survivors == {32: [1, 17, 33, 561], 81: [1, 13, 187, 2431]}
    return dict(resultant=r, survivors=survivors)


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Enable assertions")
    print(json.dumps(dict(two_values=check_pair(), distinct=check_distinct()), indent=2))
