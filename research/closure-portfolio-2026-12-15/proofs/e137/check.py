"""Standalone exact checks for Erdos137.erdos_137.variants.multiple_powerful_factors.

No floating-point arithmetic. Logarithmic weights are checked by comparing
products of positive integers. The uniform asymptotics require a proof.
"""

from collections import Counter
from fractions import Fraction as Q
from itertools import accumulate
from math import comb, factorial, gcd, prod
import json


def factor(t):
    assert t > 0
    p = 2
    while p * p <= t:
        if t % p == 0:
            exponent = 0
            while t % p == 0:
                exponent += 1
                t //= p
            yield p, exponent
        p += 1
    if t > 1:
        yield t, 1


def sieve(x):
    primes = []
    composite = bytearray(x + 1)
    for n in range(2, x + 1):
        if not composite[n]:
            primes.append(n)
            for t in range(n * n, x + 1, n):
                composite[t] = 1
    return primes


def count_one(m, n, prime):
    """One multiple in (m,m+n], with no multiple of p squared."""
    x = m + n
    return x // prime - m // prime == 1 and x // (prime * prime) == m // (prime * prime)


def from_k(m, n, primes):
    """Detect each prime through the index of its unique multiple."""
    groups = {}
    x = m + n
    for k in range(1, 2 * x // n + 1):
        left = max(m // k, x // (k + 1))
        right = min(x // k, m // (k - 1)) if k > 1 else x
        for p in primes:
            if p > right:
                break
            # Multiples of p squared must be rejected even when unique.
            if p > left and k % p:
                assert p not in groups
                assert m < p * k <= x
                groups[p] = k
    return groups


def check_one(m, n, primes, pf):
    x = m + n
    val = Counter()
    for t in range(m + 1, x + 1):
        val.update(pf[t])
    simple = {p for p, exponent in val.items() if exponent == 1}
    assert simple == {p for p in primes if count_one(m, n, p)}
    assert simple == set(from_k(m, n, primes))
    if 4 * x < n * n:
        unique = {p for p in primes if x // p - m // p == 1}
        assert simple == unique
    singleton_product = prod(simple)
    radical = prod(val)
    loss = prod(p ** (v - 1) for p, v in val.items() if v >= 2)
    nonsimple = prod(p for p, v in val.items() if v >= 2)
    product = factorial(n) * comb(x, n)
    assert singleton_product * nonsimple * loss == product
    assert radical * radical <= singleton_product * product
    assert loss % nonsimple == 0
    # Legendre floor differences give v_p(P)-v_p(n!) <= floor(log_p X).
    small = prod(p**v for p, v in val.items() if p <= n)
    assert small % factorial(n) == 0
    small_extra = small // factorial(n)
    assert small_extra <= x ** sum(p <= n for p in primes)
    large_repeated = prod(p**v for p, v in val.items() if p > n and v >= 2)
    large_singletons = prod(p for p in simple if p > n)
    assert small_extra * large_repeated * large_singletons == comb(x, n)
    # The product of the per-site losses counts all excess valuations above n.
    site_losses = prod(
        p ** (v - 1) for t in range(m + 1, x + 1) for p, v in pf[t].items() if p > n
    )
    assert large_repeated <= site_losses**2
    if x <= n**2:
        assert large_repeated == 1
    cofactors = [
        t // p**2
        for t in range(m + 1, x + 1)
        for p, v in pf[t].items()
        if p > n and v >= 2
    ]
    assert len(cofactors) == len(set(cofactors)) <= x // (n + 1) ** 2
    return len(simple), singleton_product


def widths(a):
    """Intersection widths for m/n = a."""
    b = a + 1
    for k in range(1, int(2 * b) + 1):
        right = min(b / k, a / (k - 1)) if k > 1 else b
        left = max(a / k, b / (k + 1))
        val = max(Q(0), right - left)
        if k <= a:
            expected = Q(1, k)
        elif k - 1 <= a:
            expected = b / (k * (k + 1))
        elif k - 1 < 2 * a:
            expected = (2 * a - k + 1) / (k * k - 1)
        else:
            expected = Q(0)
        assert val == expected
        yield val


def harmonic(t):
    return sum((Q(1, k) for k in range(1, t + 1)), Q(0))


def profile(a):
    total = sum(widths(a))
    j, b = int(a), int(2 * a)
    slope = Q(2, j + 1) - Q(1, b + 1) - Q(1, b + 2)
    assert total == 2 * harmonic(j) - harmonic(b) + (1 + a) * slope
    assert slope > 0
    return total


def stencil(x):
    left = (x + 1) ** 2 * (x + 6) ** 3 * (x + 10)
    right = x * (x + 4) ** 3 * (x + 9) ** 2
    assert left - right == 432 * (x + 5)
    return gcd(left, right)


def main():
    # Both sides are polynomials of degree at most six.
    for i in range(7):
        stencil(i)
    q, delta = Q(7, 6), Q(1, 5)
    margin = 1 - 1 / (3 - delta) - 2 * (Q(7, 6) - 1 / q)
    assert margin == Q(1, 42)
    for n in range(21, 90):
        counts = Counter(x + j for x in range(n - 10)
                         for j in (0, 1, 4, 6, 9, 10))
        assert all(counts[i] == 6 for i in range(10, n - 10))
        assert sum(counts.values()) == 6 * (n - 10)
    n_max, m_max = 100, 300
    primes = sieve(n_max + m_max)
    pf = [None] + [dict(factor(t)) for t in range(1, m_max + n_max + 1)]
    assert not count_one(3, 1, 2)  # only multiple is 4
    assert count_one(3, 5, 5)  # multiple 5 at the lower open boundary + 2
    assert not count_one(5, 2, 5)  # excluded left endpoint
    assert count_one(5, 2, 7)  # included right endpoint
    sample = {}
    for n in range(1, n_max + 1):
        results = [check_one(m, n, primes, pf) for m in range(1, m_max + 1)]
        if n in (2, 5, 10, 20, 32, 50, 64, 100):
            s = min(t[0] for t in results)
            m = next(i for i, t in enumerate(results, 1) if t[0] == s)
            sample[n] = {
                "bounded_min_count": s,
                "first_m": m,
                "product_of_singletons": str(results[m - 1][1]),
            }
    # Larger finite min checks from the exact prime-count formula.
    bound = 6000
    large = sieve(bound)
    marked = set(large)
    pi = list(accumulate(t in marked for t in range(bound + 1)))
    f = [pi[x] - pi[x // 2] for x in range(bound + 1)]
    # Only the suffix through bound is tested here.
    tail = list(reversed(list(accumulate(reversed(f), min))))
    thresholds = [x for x in range(1, bound + 1) if tail[x] > tail[x - 1]]
    assert thresholds[:8] == [2, 11, 17, 29, 41, 47, 59, 67]
    for k, t in enumerate(thresholds, 1):
        assert f[t - 1] == k - 1 and f[t] == k
        assert tail[t] == k and tail[t - 1] == k - 1
    minima = {}
    for n in (500, 1000, 1500, 2000):

        def exact(m):
            x = m + n
            assert 4 * x < n * n
            return sum(
                max(
                    0,
                    pi[min(x // k, m // (k - 1)) if k > 1 else x]
                    - pi[max(m // k, x // (k + 1))],
                )
                for k in range(1, 2 * x // n + 1)
            )

        row = [exact(m) for m in range(1, 2 * n + 1)]
        assert all(
            row[m - 1] == pi[m + n] - pi[(m + n) // 2] for m in range(1, n // 2 + 1)
        )
        first = row.index(min(row)) + 1
        last = len(row) - row[::-1].index(min(row))
        assert min(row) == tail[n + 1] == sum(t <= n + 1 for t in thresholds)
        assert last == thresholds[min(row)] - 1 - n
        direct = [p for p in large if count_one(first, n, p)]
        assert min(row) == len(direct)
        minima[n] = {
            "through_m": 2 * n,
            "last_m": last,
            "prime_tail_through": bound,
            "bounded_min_count": len(direct),
            "first_m": first,
            "product_of_singletons": str(prod(direct)),
        }
    data = [profile(Q(i, 120)) for i in range(1201)]
    assert all(a < b for a, b in zip(data, data[1:]))
    assert data[0] == Q(1, 2) and data[120] == Q(4, 3)
    return {
        "intervals": n_max * m_max,
        "small_bounds": [n_max, m_max],
        "small": sample,
        "larger": minima,
        "profile_checks": len(data),
        "F_at_alpha": {str(Q(i, 120)): str(data[i]) for i in range(0, 1201, 60)},
        "interpolation_nodes": list(range(7)),
        "limiting_margin": str(margin),
        "stencil_gcd_sample_size": 1000,
        "max_gcd_in_stencil_sample": max(stencil(i) for i in range(1, 1001)),
    }


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("enable assertions")
    print(json.dumps(main(), indent=2))
