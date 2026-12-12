"""Self-contained integer check of the imaginary quadratic descent at h0=2418."""

from itertools import product
from math import gcd, isqrt
import json

B = 6 * 2418**3 - 1
M = (1 + B) // 4
ROWS = [(0, 1209, 0, (0, 1)), (4, 79630, 2532, (75819908, 121))]


def prime(n):
    return n > 1 and all(n % p for p in range(2, isqrt(n) + 1))


def roots_prime(p):
    """All roots of t^2-t+M mod a prime p, checked by direct substitution."""
    if p == 2:
        assert M % 2 == 0
        return [0, 1]
    n = -B % p
    if n == 0:
        return [(p + 1) // 2]
    if pow(n, (p - 1) // 2, p) != 1:
        return []
    # Extract a square root, then verify both distinct roots.
    z = 2
    while pow(z, (p - 1) // 2, p) == 1:
        z += 1
    odd, e = p - 1, 0
    while not odd % 2:
        odd //= 2
        e += 1
    x, t, c = pow(n, (odd + 1) // 2, p), pow(n, odd, p), pow(z, odd, p)
    while t != 1:
        k = next(i for i in range(1, e) if pow(t, 1 << i, p) == 1)
        b = pow(c, 1 << (e - k - 1), p)
        c = b * b % p
        x, t, e = x * b % p, t * c % p, k
    assert x * x % p == n
    result = [((1 + s * x) * ((p + 1) // 2)) % p for s in (-1, 1)]
    assert result[0] != result[1]
    return result


def count_reduced():
    """Enumerate primitive reduced forms (a,b,c), discriminant -B."""
    limit = isqrt(B // 3)
    factor = list(range(limit + 1))
    for p in range(2, isqrt(limit) + 1):
        if factor[p] == p:
            for j in range(p * p, limit + 1, p):
                factor[j] = p
    all_roots = [[], [0]]
    count = 0
    ties = 0
    for a in range(1, limit + 1):
        if a > 1:
            p = factor[a]
            q = a // p
            if q == 1:
                roots = roots_prime(p)
            elif q % p == 0:
                roots = [
                    r + k * q
                    for r in all_roots[q]
                    for k in range(p)
                    if ((r + k * q) ** 2 - (r + k * q) + M) % a == 0
                ]
            else:
                inv = pow(q, -1, p)
                roots = [
                    r + q * ((s - r) * inv % p)
                    for r in all_roots[q]
                    for s in all_roots[p]
                ]
            all_roots.append(roots)
        for r in all_roots[a]:
            assert 0 <= r < a and (r * r - r + M) % a == 0
            b = (2 * r - 1 + a - 1) % (2 * a) - a + 1  # -a < b <= a
            c, rem = divmod(b * b + B, 4 * a)
            assert not rem and gcd(a, b, c) == 1
            if c < a or (c == a and b < 0):
                continue
            ties += b == a or c == a
            count += 1
    assert count == 493240 and count % 3 and ties == 4
    return {"a_max": limit, "boundary": ties, "class_number": count}


def mul(z, w):
    a, b = z
    c, d = w
    return (a * c - M * b * d, a * d + b * c + b * d)


def norm(z):
    a, b = z
    return a * a + a * b + M * b * b


def verify(s, m, r, g):
    assert (s * s - s + M) % 12 == (r * r - r + M) % m == 0
    assert norm(g) == 12 * m**3
    # Confirm A_s I^3 is contained in (g) by testing additive generators.
    for a, b, c, d in product(((12, 0), (-s, 1)), *[[(m, 0), (-r, 1)]] * 3):
        z = mul(mul(a, b), mul(c, d))
        quotient = mul(z, (g[0] + g[1], -g[1]))
        assert all(v % norm(g) == 0 for v in quotient)

    h = [2 * m, 2 * (1 - 2 * r), 2 * norm((-r, 1)) // m]
    z, tr, u = g, [], []
    for i, binomial in enumerate([1, 3, 3, 1]):
        a, b = z
        assert a % m**i == b % m**i == 0
        tr.append(binomial * (2 * a + b) // m**i)
        u.append(binomial * b // m**i)
        z = mul(z, (1 - r, -1))
    a, b, c, d = tr
    disc = (
        b * b * c * c
        - 4 * a * c**3
        - 4 * b**3 * d
        - 27 * a * a * d * d
        + 18 * a * b * c * d
    )
    assert disc == 27 * 144 * B**3
    assert b * b - 3 * a * c == 54 * B * h[0]
    return {"s": s, "m": m, "r": r, "generator": g, "trace": tr, "u": u, "h": h}


def main():
    assert B == 23 * 7 * 526858831 and all(prime(p) for p in (7, 23, 526858831))
    forms = [verify(*row) for row in ROWS]
    assert [forms[0][k][0] for k in ("trace", "h", "u")] == [1, 2418, 1]
    return {"B": B, "M": M, **count_reduced(), "forms": forms}


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Enable Python assertions")
    print(json.dumps(main(), indent=2))
