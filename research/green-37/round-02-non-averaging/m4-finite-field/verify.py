#!/usr/bin/env python3
"""Finite controls for finite-field-polynomial.md; not a universal proof."""
from itertools import product
from math import comb, isqrt, log
from sympy import symbols, prod, expand, real_roots, N, degree

x = symbols('x')


def check_dimension_counts():
    for n in range(1, 7):
        for D in range(0, 12):
            # Direct compositions count monomials of each degree e<=D.
            def compositions(total, slots):
                if slots == 1:
                    yield (total,)
                else:
                    for a in range(total + 1):
                        for rest in compositions(total - a, slots - 1):
                            yield (a,) + rest
            count = sum(1 for e in range(D + 1)
                        for _ in compositions(e, n))
            assert count == comb(n + D, n), (n, D, count)
    print('dimension-count controls: passed')


def check_root_countermodels():
    for k, m in [(1, 1), (2, 1), (2, 3), (4, 2)]:
        q = expand(prod((x - j)**m for j in range(k)))
        assert degree(q, x) == k*m
        for j in range(k):
            # q=(x-j)^m r with r(j) nonzero.
            r = q
            for _ in range(m):
                r = expand(r / (x-j))
            assert r.subs(x, j) != 0
        assert q.subs(x, k) != 0
    print('root-threshold countermodels: passed')


def check_homogeneous_countermodels():
    # H=xy(x^(p-1)-y^(p-1)) vanishes on all F_p^2.
    for p in [2, 3, 5, 7, 11, 13]:
        for a, b in product(range(p), repeat=2):
            h = a*b*(pow(a, p-1, p)-pow(b, p-1, p)) if p > 2 else a*b*(a-b)
            assert h % p == 0, (p, a, b)
    print('top-homogeneous countermodels: passed')


def difference_basis(p):
    B = {(a, a*a % p) for a in range(p)} | {(0, z) for z in range(p)}
    assert len(B) == 2*p-1
    for u, v in product(range(p), repeat=2):
        assert any(((a-u) % p, (b-v) % p) in B for a, b in B), (p, u, v)
    # Every pair is a 2-AP with their difference.
    return len(B)


def check_difference_bases():
    for p in [3, 5, 7, 11, 13, 17, 19, 23, 29, 31]:
        size = difference_basis(p)
        lower = (1 + (4*p*p-3)**0.5)/2
        assert size >= lower
        print(f'p={p:2d}: explicit 2-AP cover size={size:2d}, endpoint lower={lower:.3f}')
    print('difference-basis controls: passed')


def check_asymptotics():
    # Fixed n,k: optimized binomial ratio approaches k^n.
    for n, k in [(1, 2), (2, 2), (2, 5), (4, 3)]:
        vals = []
        for m in [10, 100, 1000]:
            ratio = comb(n+k*m-1, n) / comb(n+m-1, n)
            vals.append(ratio / k**n)
        assert abs(vals[-1]-1) < 0.03
        print(f'n={n}, k={k}: ratio/k^n at m=10,100,1000 = {vals}')
    # Diagonal p approximately k: logarithmic exponent approaches n.
    n = 3
    for k in [10, 100, 1000]:
        p = k+1  # Primality is irrelevant to this binomial asymptotic control.
        value = log(comb(n+k-1, n))/log(p)
        assert value < n
        print(f'diagonal n=3,k={k}: log binomial/log p={value:.6f}')
    print('asymptotic controls: passed')


def check_carry_obstruction():
    # Base-3 digits of the integer AP 2,3,4 do not form a vector AP in F_3^2.
    def digits(a):
        return (a % 3, (a//3) % 3)
    v = [digits(a) for a in [2, 3, 4]]
    assert v[0] == (2, 0) and v[1] == (0, 1) and v[2] == (1, 1)
    # First coordinates form an AP, second coordinates do not.
    assert (2*v[1][1]-v[0][1]-v[2][1]) % 3 != 0
    print('base-p carry obstruction control: passed')


def residual():
    a = symbols('a')
    alpha = max(real_roots(a**3-4*a+2))
    print('alpha =', N(alpha, 25))
    print('1/alpha =', N(1/alpha, 25))
    print('tail residual 1-1/alpha =', N(1-1/alpha, 25))


if __name__ == '__main__':
    check_dimension_counts()
    check_root_countermodels()
    check_homogeneous_countermodels()
    check_difference_bases()
    check_asymptotics()
    check_carry_obstruction()
    residual()
