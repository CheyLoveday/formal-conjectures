"""Direct trace, sixth-power, box-sieve and orientation checks."""

from collections import Counter
from fractions import Fraction as F
from math import gcd, prod
import json


def trace(k, a):
    x, y = 1, a
    for _ in range(k):
        x, y = y, 2 * a * y - x
    return x


def endpoints(k, a):
    t = trace(k, a)
    assert t % 2
    return ((t - 1) // 2, (t + 1) // 2)


def ord_q(n, q):
    assert n
    v = 0
    while n % q == 0:
        n //= q
        v += 1
    return v, n


def powerful(n, r):
    p = 2
    while p <= n:
        v, n = ord_q(n, p)
        if 0 < v < r:
            return False
        p += 1
    return True


def lift(k, p, a, side, multiplicity):
    assert gcd(6 * k, p) == 1
    before = endpoints(k, a)
    depth = ord_q(before[side], p)[0]
    assert depth == multiplicity
    if multiplicity == 1:

        def f(x):
            return x - 1
    elif k % 2 == 0:
        assert side == 1

        def f(x):
            return trace(k // 2, x)
    else:
        assert side == 1

        def f(x):
            v, w = 0, 1
            for _ in range(k // 2):
                v, w = w, 2 * x * w - v
            return w - v

    assert ord_q(f(a), p)[0] == 1
    # Odd representatives preserve integer halves. Each next digit is unique.
    b = a
    for i in range(1, 17):
        (b,) = [
            b + 2 * j * p**i
            for j in range(p)
            if (f(b + 2 * j * p**i) - p**6 * f(a)) % p ** (i + 1) == 0
        ]
    after = endpoints(k, b)
    depths = []
    for i in range(2):
        v, u = ord_q(before[i], p)
        w, z = ord_q(after[i], p)
        assert w - v == (6 * multiplicity if i == side else 0)
        assert z % p == u % p and (w == 0 or w >= 2 + i)
        depths.append(w)
    return dict(
        k=k, q=p, A=a, lift=b, side=side, multiplicity=multiplicity, depths=depths
    )


def progression(k):
    p = next(q for q in (5, 7, 11) if k % q)
    primes = [q for q in (3, 5, 7, 23) if (3 * k) % q == 0]
    modulus = 8 * prod(q * q for q in primes)
    a = 1 + modulus * p * pow(modulus, -1, p)
    n, h = endpoints(k, a)
    assert n % 4 == 0 and all(n % (q * q) == 0 for q in primes)
    assert all(h % q for q in [2] + primes)
    assert a % (p * p) == 1 + p and ord_q(n, p)[0] == 1
    return lift(k, p, a, 0, 1)


def sieve(q, ell, g):
    assert gcd(6 * ell * g, q) == 1
    mod = q * q
    coeff = pow(g**3, -1, mod) * ell**5 % mod
    cubes = [pow(v, 3, mod) for v in range(mod)]
    bad = Counter()
    for i in range(mod):
        a = coeff * pow(i, 4, mod) % mod
        for c in cubes:
            h = a * c % mod
            events = [(h - 1) % mod, (4 * h - 3) % mod]
            which = [j for j, v in enumerate(events) if v and v % q == 0]
            assert len(which) <= 1
            bad.update(which)
    assert bad == {0: q * (q - 1) ** 2, 1: q * (q - 1) ** 2}
    units = {pow(i, 3, q) for i in range(1, q)}
    lower = sum(
        y == 0 and (i * ell * ell) % q not in units
        for i in range(1, q)
        for y in range(q)
    )
    assert lower == (2 * (q - 1) // 3 if q % 3 == 1 else 0)
    return dict(q=q, ell=ell, g=g, upper_per_factor=bad[0], lower=lower)


def main():
    assert all(
        (F(1, 3) + 3 * (j - F(1, 3)) / 4) == ans
        for j, ans in [(1, F(5, 6)), (2, F(19, 12))]
    )
    assert max(6 * F(1, 1000) - F(1, 30), 10 * F(1, 1000) - F(2, 30)) < 0
    assert F(2, 25) > F(1, 15)
    assert powerful(8, 3) and powerful(9, 2) and not powerful(9, 3)
    for x in range(2, 251):
        n, h = endpoints(2, x)
        assert h == x * x and n == (x - 1) * (x + 1)
        assert powerful(n, 2) == all(
            powerful(ord_q(v, 2)[1], 2) for v in (x - 1, x + 1)
        )
        assert powerful(h, 3) == powerful(x, 2)
    for H in range(2, 122):
        n, h = endpoints(3, 2 * H - 1)
        assert n == (H - 1) * (4 * H - 1) ** 2 and h == H * (4 * H - 3) ** 2
    # A=5 gives a good upper mark at 7, hence is not a repair target.
    assert ord_q(endpoints(4, 5)[1], 7)[0] == 4
    data = {
        "deep_control": [4, 5, 7, 4],
        "simple": [progression(k) for k in (1, 2, 3, 4, 5, 6, 9, 23, 46)],
        "double": [lift(2, 5, 5, 1, 2), lift(3, 5, 3, 1, 2), lift(4, 7, 9, 1, 2)],
        "sieve": [
            sieve(q, ell, g)
            for q in (5, 7, 11, 13, 17, 19)
            for ell, g in ((1, 1), (2, 3))
        ],
        "dyadic_checks": 249,
        "tripling_checks": 120,
        "reversed": [8, 9],
    }
    print(json.dumps(data, indent=2))


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Enable assertions")
    main()
