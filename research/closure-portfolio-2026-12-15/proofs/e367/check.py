"""Polynomial arithmetic and valuation controls for fixed blocks."""
from collections import Counter
from fractions import Fraction as Q
from math import comb, gcd, lcm, prod
import json


def mult(u, v):
    c = [0] * (len(u) + len(v) - 1)
    for i, a in enumerate(u):
        for j, b in enumerate(v):
            c[i + j] += a * b
    return c


def power(u, e):
    a = [1]
    for _ in range(e):
        a = mult(a, u)
    return a


def degree(ell):
    polys = [[1], [1]]
    for j in range(ell + 1):
        polys[j % 2] = mult(polys[j % 2], power([j, 1], comb(ell, j)))
    u, v = polys
    d = 2**(ell - 1)
    assert len(u) == len(v) == d + 1 and u[-1] == v[-1] == 1
    assert u[0] == 0 < v[0]
    gap = max(i for i in range(d + 1) if u[i] != v[i])
    assert gap <= d - ell
    return gap


def factors(x):
    f = Counter()
    p = 2
    while p * p <= x:
        while x % p == 0:
            f[p] += 1
            x //= p
        p += 1
    if x != 1:
        f[x] += 1
    return f


def part(f, r):
    return prod(p**a for p, a in f.items() if a >= r)


def blocks():
    count = 0
    for x in range(1, 301):
        sites, total = [], Counter()
        for k in range(1, 13):
            f = factors(x + k - 1)
            sites.append(f)
            total += f
            for r in range(2, 9):
                b = part(total, r)
                a = prod(part(v, r) for v in sites)
                assert b % a == 0
                assert prod(p**(e - 1) for p, e in total.items())**r % b**(r - 1) == 0
                if r == 2:
                    ratio = prod(p**sum(v[p] == 1 for v in sites)
                                 for p, e in total.items() if e >= 2)
                    assert b == a * ratio
                    if (x, k) == (8, 3):
                        assert (a, b) == (72, 144)
                count += 1
    return count


def poly_value(f, x):
    value = 0
    for c in reversed(f):
        value = value * x + c
    return value


def lower(r):
    # Construct integral numerators of F and H and check an actual lift.
    d = r*r-r+1
    f = [Q(0)] * (d + 1)
    for i in range(r):
        f[i*r+1] = Q((-1)**(r-1-i) * comb(r-1, i), i*r+1)
    s = sum(f)
    f = [c / s for c in f]
    D = lcm(*(c.denominator for c in f))
    F = [int(c * D) for c in f]
    rem = power(F, r)
    rem[0] -= D**r
    div = power([-1] + [0]*(r-1) + [1], r)
    H = [0] * (len(rem) - len(div) + 1)
    for i in reversed(range(len(H))):
        H[i] = rem[i + len(div)-1]
        for j, c in enumerate(div):
            rem[i + j] -= H[i] * c
    assert not any(rem)
    p, a = next((p, a) for p in range(3, 500)
                if factors(p) == {p: 1} and D % p
                for a in range(p) if pow(a, r, p) != 1
                and not poly_value(H, a) % p
                and poly_value([i*c for i,c in enumerate(H)][1:], a) % p)
    m = p
    for j in range(2, r+2):
        a = next(a+i*m for i in range(p) if poly_value(H, a+i*m) % (p*m) == 0)
        m *= p
    # Common denominator D**r, t = 1 mod D**r.
    den = D**r
    t = m + ((a + ((1-a)*pow(m, -1, den) % den)*m - m) % (den*m))
    assert t % den == 1 % den and t % m == a and m <= t <= (den+1)*m
    y, rem = divmod(poly_value(F, t), D)
    assert not rem
    x = y**r - 1
    u = (t**r-1)//gcd(t**r-1, den)
    assert gcd(m, u) == 1 and x % (m*u**r) == 0
    z = (2*x+1)**r
    assert (z-1) % (m*u**r) == (z+1) % y**r == 0
    beta = 1 + Q(r*r+1, r*d)
    assert 1 + beta/r == beta + Q(1, r*r*d) == Q(r, r-1)-Q(1, (r-1)*r*r*d)
    return dict(r=r, prime=p, depth=r+1, root=a, input_bits=x.bit_length(),
                exponent=str(beta), transferred=str(1 + beta/r))


def lifts():
    count = 0
    for x in range(1, 101):
        for r in range(2, 12):
            z = (2*x + 1)**r
            assert (z - 1) % x == 0 and (z - (-1)**r) % (x + 1) == 0
            if r % 2 == 0:
                assert (z-1) % (x * (x+1)) == 0
            for k in range(1, 11):
                y = x+k
                outputs = [y**r - i**r for i in range(k+1)]
                assert len(set(outputs)) == k+1 and max(outputs)-min(outputs) == k**r
                assert all(outputs[i] % (y-i) == 0 for i in range(1, k+1))
                count += 1
    return count


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("enable assertions")
    print(json.dumps(dict(degrees=[degree(i) for i in range(1, 10)],
                          products=blocks(), transfers=lifts(),
                          lower=[lower(r) for r in (5, 7, 9)]), indent=2))
