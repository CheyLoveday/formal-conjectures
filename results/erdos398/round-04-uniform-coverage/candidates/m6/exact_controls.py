#!/usr/bin/env python3
"""Exact standard-library controls for Erdos 398 Round 4, route F.

All asserted arithmetic is integer arithmetic. Floating point is not used.
The finite scan is only over 4 <= n <= 100 and odd 1 <= h <= 101.
"""

from math import factorial, gcd, isqrt


def prime_factorial_valuation(n, p):
    e = 0
    power = p
    while power <= n:
        e += n // power
        power *= p
    return e


def primes_through(n):
    return [p for p in range(2, n + 1)
            if all(p % d for d in range(2, isqrt(p) + 1))]


def factor(n):
    out = []
    d = 2
    while d * d <= n:
        if n % d == 0:
            e = 0
            while n % d == 0:
                n //= d
                e += 1
            out.append((d, e))
        d += 1 if d == 2 else 2
    if n > 1:
        out.append((n, 1))
    return out


def complexity(n):
    f = factor(n)
    return max(e for _, e in f), len(f)


def local_height(n, x):
    """Return h iff the exact odd-block/V2 local system holds; else None."""
    f = factorial(n)
    y = x * x - 1
    if x <= 1 or x % 2 == 0 or y <= 0 or y % f:
        return None
    h = y // f
    if h % 2 != 1:
        return None
    # These are consequences of odd h; check them independently anyway.
    s = prime_factorial_valuation(n, 2)
    assert (y & -y).bit_length() - 1 == s
    for p in primes_through(n)[1:]:
        q = p ** prime_factorial_valuation(n, p)
        assert y % q == 0
        assert ((x - 1) % q == 0) != ((x + 1) % q == 0)
    vminus = ((x - 1) & -(x - 1)).bit_length() - 1
    vplus = ((x + 1) & -(x + 1)).bit_length() - 1
    assert sorted((vminus, vplus)) == [1, s - 1]
    return h


print("KNOWN ORIGINAL SOLUTION CONTROLS")
expected = {4: 5, 5: 11, 7: 71}
for n, x in expected.items():
    assert x * x == factorial(n) + 1
    assert local_height(n, x) == 1
    print((n, x), "x-1", factor(x - 1), complexity(x - 1),
          "x+1", factor(x + 1), complexity(x + 1))
for n in range(1, 101):
    y = factorial(n) + 1
    x = isqrt(y)
    if x * x == y:
        assert n in expected and x == expected[n]
print("Square scan n=1..100: exactly", sorted(expected.items()))

print("\nSHARP HEIGHT-WINDOW ADVERSE MODEL")
n, x = 5, 19
assert local_height(n, x) == 3
assert x * x - 1 == 3 * factorial(n)
assert x * x <= 4 * factorial(n)
assert factorial(n) % (x - 1) != 0
assert factorial(n) % (x + 1) == 0
assert complexity(x - 1) == (2, 2)
assert complexity(x + 1) == (2, 2)
print("n,x,h =", (n, x, 3), "; x^2,n!,4n! =", x*x, factorial(n), 4*factorial(n))
print("x-1 =", factor(x - 1), "; x+1 =", factor(x + 1))
print("n! mod (x-1), n! mod (x+1) =", factorial(n) % (x - 1), factorial(n) % (x + 1))
print("Thus x-1 does not divide n!, although x+1 does; no both-cofactors claim is made.")
# Verify the boundary theorem for every generated square in a finite box.
for H in (1, 2, 3):
    for nn in range(4, 21):
        for hh in range(1, 4 * H, 2):
            y = hh * factorial(nn) + 1
            xx = isqrt(y)
            if xx * xx == y and xx * xx <= H * factorial(nn):
                assert hh == 1
print("Height-window boundary H=1,2,3 checked on generated squares n=4..20, h in range")

print("\nINFINITE LOCAL-ONLY FAMILY: FINITE INSTANCES")
for n in range(4, 21):
    for t in (1, 3, 5, 101):
        x = 1 + (factorial(n) // 2) * t
        h = t + (factorial(n) // 4) * t * t
        assert h % 2 == 1
        assert x * x - 1 == h * factorial(n)
        assert local_height(n, x) == h
print("Checked n=4..20 and t=1,3,5,101: identity, odd h, full blocks, V2")
n, t = 4, 1
x = 1 + factorial(n) // 2 * t
h = t + factorial(n) // 4 * t * t
print("Base instance n=4,t=1:", "x =", x, "h =", h,
      "x^2-1 =", x*x-1, "h*n! =", h*factorial(n))

print("\n2-ADIC GUARD ADVERSE CONTROLS")
# n!/2 divides y at n=6,x=19, but exact v2(n!) does not.
n, x = 6, 19
y = x*x - 1
s = prime_factorial_valuation(n, 2)
assert y == factorial(n) // 2
assert (y & -y).bit_length() - 1 == s - 1
assert local_height(n, x) is None
print("n=6,x=19: x^2-1=n!/2, v2(x^2-1)=", s-1, "but v2(n!)=", s)
# n=4,x=7 has n! divisibility but even height h=2 and hence fails V2.
n, x = 4, 7
y = x*x - 1
assert y == 2 * factorial(n)
assert local_height(n, x) is None
print("n=4,x=7: x^2-1=2*n!, even height, local_height =", local_height(n, x))

print("\nEXACT-PRODUCT, FULL-BLOCK, RELATIVE-BALANCE COUNTERMODEL")
n = 69
J = {3, 11, 13, 17, 23, 29, 31, 43, 47, 53, 61}
primes = primes_through(n)
exponents = {p: prime_factorial_valuation(n, p) for p in primes}
s = exponents[2]
assert s == 66
S = 1
T = 1
for p in primes[1:]:
    block = p ** exponents[p]
    if p in J:
        S *= block
    else:
        T *= block
A = 2 * S
B = 2 ** (s - 1) * T
D = abs(A - B)
assert A * B == factorial(n)
assert gcd(A, B) == 2
assert D != 2
assert A > B
assert A * 1_000_000 < B * 1_000_001
assert complexity(A) == (32, 12)
assert complexity(B) == (65, 8)
a, b = A // 2, B // 2
assert gcd(a, b) == 1
assert a * b == factorial(n) // 4
assert abs(a - b) != 1
print("n =", n, "; s =", s, "; J =", sorted(J))
print("odd block exponents =", [(p, exponents[p], p in J) for p in primes[1:]])
print("A =", A)
print("B =", B)
print("A-B =", D)
print("factor(A) =", factor(A), "; (K,omega) =", complexity(A))
print("factor(B) =", factor(B), "; (K,omega) =", complexity(B))
print("AB=69!: True; gcd(A,B) =", gcd(A,B), "; gcd(A/2,B/2) =", gcd(a,b))
print("Exact ratio check: 1000000*A < 1000001*B:", A * 1_000_000 < B * 1_000_001)
print("Thus A/B < 1.000001; no floating-point ratio is used.")

print("\nCOMPLEMENT AND SIGN CONTROLS")
# R3's n=4 complementary subset: product survives, difference two fails.
n = 4
A0, B0 = 2, 12
assert A0 * B0 == factorial(n) and abs(A0 - B0) == 10
print("n=4 complement A,B =", (A0, B0), "product =", A0*B0, "difference =", abs(A0-B0))
# At the actual n=5 solution only one sign is squarefree.
assert complexity(11 - 1)[0] == 1
assert complexity(11 + 1)[0] == 2
print("n=5,x=11: K(x-1)=1 but K(x+1)=2; both-sign upgrade false")

print("\nEXACT FINITE ODD-HEIGHT SCAN")
hits = []
for n in range(4, 101):
    f = factorial(n)
    for h in range(1, 102, 2):
        y = h * f + 1
        x = isqrt(y)
        if x * x == y:
            assert local_height(n, x) == h
            hits.append((n, h, x))
assert [row for row in hits if row[1] == 1] == [(4, 1, 5), (5, 1, 11), (7, 1, 71)]
assert [row for row in hits if row[1] == 3] == [(5, 3, 19)]
print("Domain: n=4..100, odd h=1..101; hits:", len(hits))
for row in hits:
    print(row)
print("The scan is finite and makes no asymptotic claim.")
print("\nALL EXACT ASSERTIONS PASSED")
