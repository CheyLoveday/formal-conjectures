"""Independent reduced-form class count with trial division only."""

import json
from math import gcd, isqrt


def primes_upto(limit):
    sieve = bytearray([1]) * (limit + 1)
    for k in range(2, limit + 1):
        if sieve[k]:
            yield k
            for i in range(k * k, limit + 1, k):
                sieve[i] = 0


def reduced(B):
    """Enumerate reduced primitive positive forms of odd discriminant -B."""
    assert B > 0 and B % 4 == 3
    bound = isqrt(B // 3)
    primes = list(primes_upto(bound))
    for b in range(1, bound + 1, 2):
        m = n = (b * b + B) // 4
        cap = isqrt(m)
        divisors = [1]
        for p in primes:
            if p * p > n:
                break
            if n % p == 0:
                old = divisors.copy()
                step = 1
                while n % p == 0:
                    n //= p
                    step *= p
                    divisors.extend(a * step for a in old if a * step <= cap)
        if 1 < n <= cap:
            divisors += [a * n for a in divisors if a * n <= cap]
        for a in divisors:
            if a >= b:
                c = m // a
                assert b * b - 4 * a * c == -B and a <= c
                if gcd(a, b, c) == 1:
                    yield (a, b, c)
                    if b < a < c:
                        yield (a, -b, c)


def main():
    B = 6 * 2418**3 - 1
    assert B == 7 * 23 * 526858831
    for q in (7, 23, 526858831):
        assert all(q % d for d in range(2, isqrt(q) + 1))
    assert B % 24 == 23
    assert sorted(reduced(23)) == [(1, 1, 6), (2, -1, 3), (2, 1, 3)]
    assert sorted(reduced(15)) == [(1, 1, 4), (2, 1, 2)]
    total = 0
    boundaries = []
    for a, b, c in reduced(B):
        total += 1
        if abs(b) == a or a == c:
            boundaries.append((a, b, c))
    assert total == 493240 and total % 3 == 1
    print(
        json.dumps(
            dict(
                discriminant=-B,
                max_a=isqrt(B // 3),
                class_number=total,
                boundary_forms=boundaries,
            ),
            indent=2,
        )
    )


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Enable Python assertions")
    main()
