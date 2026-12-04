#!/usr/bin/env python3
"""Exact bounded checks for n!+1=m^2; no unbounded inference."""
from math import factorial, gcd, isqrt


def v2(x: int) -> int:
    assert x > 0
    e = 0
    while x % 2 == 0:
        x //= 2
        e += 1
    return e


solutions = []
for n in range(13):
    target = factorial(n) + 1
    m = isqrt(target)
    hits = [m] if m >= 1 and m * m == target else []
    # For m >= 1, m^2 = n!+1 is equivalent to n! = (m-1)(m+1).
    for hit in hits:
        assert factorial(n) == (hit - 1) * (hit + 1)
        solutions.append((n, hit))
    print(f"n={n:2d}  n!+1={target:9d}  solution m={hits[0] if hits else '-'}")

assert solutions == [(4, 5), (5, 11), (7, 71)]

# Check all derived invariants on every solution in the exhausted range.
for n, m in solutions:
    assert m % 2 == 1
    k = (m - 1) // 2
    assert factorial(n) == 4 * k * (k + 1)
    assert gcd(k, k + 1) == 1
    assert gcd(m - 1, m + 1) == 2
    a, b = v2(m - 1), v2(m + 1)
    assert v2(factorial(n)) == a + b
    assert sorted((a, b)) == [1, v2(factorial(n)) - 1]
    for p in (3, 5, 7, 11):
        if p <= n:
            q = p
            while q * p <= factorial(n) and factorial(n) % (q * p) == 0:
                q *= p
            assert factorial(n) % (q * p) != 0
            assert m % q in (1, q - 1)

# Adverse controls: invariants alone are not the original equation, and a
# uniform sign for a composite divisor is invalid even at a true solution.
assert gcd(5 - 1, 5 + 1) == 2 and factorial(6) != (5 - 1) * (5 + 1)
assert 71 % 15 not in (1, 14) and 15 % 3 == 0 and 15 % 5 == 0
assert factorial(7) == (71 - 1) * (71 + 1)
for n, m in solutions:
    assert factorial(n) + 1 != (m + 1) ** 2

print("PASS: exhaustive n=0..12 via math.isqrt; solutions exactly (4,5),(5,11),(7,71)")
print("PASS: normalized, gcd, 2-adic, and prime-power invariants on bounded solutions")
print("PASS: adverse controls; finite output makes no claim for n>=13")
