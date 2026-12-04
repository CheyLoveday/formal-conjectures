#!/usr/bin/env python3
"""Exact transport controls and high-precision budget diagnostics for Route B.

Integer and Fraction assertions are exact.  Values headed BUDGET_DIAGNOSTIC
use mpmath at 80 decimal digits; no asymptotic claim or exclusion depends on
those rounded displays.  No factorial-square search beyond the explicitly
printed allocation domain is implied.
"""
from fractions import Fraction
from math import comb, factorial, gcd
import mpmath as mp

mp.mp.dps = 80


def primes_upto(n):
    sieve = [True] * (n + 1)
    if n >= 0:
        sieve[0] = False
    if n >= 1:
        sieve[1] = False
    for p in range(2, int(n**0.5) + 1):
        if sieve[p]:
            sieve[p*p:n+1:p] = [False] * (((n - p*p)//p) + 1)
    return [p for p, is_prime in enumerate(sieve) if is_prime]


def vp_factorial(n, p):
    total = 0
    power = p
    while power <= n:
        total += n // power
        power *= p
    return total


def block_exponents(n):
    # Exponents in n!/4, including the complete remaining 2-block.
    return {p: vp_factorial(n, p) - (2 if p == 2 else 0)
            for p in primes_upto(n)}


def ratio_from_exponents(exponents, signs):
    value = Fraction(1)
    for p, e in sorted(exponents.items()):
        block = Fraction(p**e)
        value = value * block if signs[p] == 1 else value / block
    return value


print("EXACT_KNOWN_CONTROLS")
sign_controls = {
    4: (5, {2: 1, 3: -1}),
    5: (11, {2: -1, 3: -1, 5: 1}),
    7: (71, {2: -1, 3: -1, 5: 1, 7: 1}),
}
for n, (x, signs) in sorted(sign_controls.items()):
    assert factorial(n) + 1 == x*x
    a, b = (x - 1)//2, (x + 1)//2
    exponents = block_exponents(n)
    assert set(signs) == set(exponents)
    assert all(e >= 1 for e in exponents.values())
    assert b - a == 1 and gcd(a, b) == 1
    assert a*b == factorial(n)//4
    ratio = ratio_from_exponents(exponents, signs)
    assert ratio == Fraction(a, b)
    assert abs(ratio - 1) == Fraction(1, b)
    assert ratio_from_exponents(exponents, {p: -s for p, s in signs.items()}) == Fraction(b, a)
    print(f"n={n} x={x} a={a} b={b} exponents={exponents} "
          f"B_n={max(exponents.values())} ratio={ratio} |ratio-1|={abs(ratio-1)}")

print("\nEXACT_ALLOCATION_TRANSPORT domain=4<=n<=24")
hits = []
allocation_count = 0
for n in range(4, 25):
    exponents = block_exponents(n)
    ps = sorted(exponents)
    N = factorial(n)//4
    assert eval('*'.join(f'{p}**{e}' for p, e in sorted(exponents.items()))) == N
    local_hits = []
    for mask in range(1 << len(ps)):
        signs = {p: (1 if (mask >> j) & 1 else -1) for j, p in enumerate(ps)}
        ratio = ratio_from_exponents(exponents, signs)
        u, v = ratio.numerator, ratio.denominator
        assert u*v == N and gcd(u, v) == 1
        allocation_count += 1
        if v - u == 1:
            x = 2*u + 1
            assert factorial(n) + 1 == x*x
            local_hits.append((u, v, x))
            hits.append((n, x))
    if local_hits:
        print(f"n={n} ordered_consecutive_allocations={local_hits}")
assert hits == [(4, 5), (5, 11), (7, 71)]
print(f"allocations_tested={allocation_count} hits={hits}")

print("\nEXACT_ADVERSE_CONTROLS")
# Product and coprimality alone do not force consecutiveness.  This is the
# all-blocks-in-denominator allocation at n=4, not a Diophantine counterexample.
a, b = 1, 6
assert a*b == factorial(4)//4 and gcd(a, b) == 1 and b-a == 5
ratio = ratio_from_exponents(block_exponents(4), {2: -1, 3: -1})
assert ratio == Fraction(a, b)
print(f"n=4 product_coprime_nonconsecutive: a={a} b={b} difference={b-a} ratio={ratio}")
# A relaxed prime-modulus congruence system without full blocks/product/size.
n, x = 6, 11
assert all(x*x % p == 1 for p in primes_upto(n) if p % 2 == 1)
assert gcd(x-1, x+1) == 2
assert x*x - 1 != factorial(n)
assert any((x-1) % p**vp_factorial(n, p) != 0 and
           (x+1) % p**vp_factorial(n, p) != 0
           for p in primes_upto(n) if p % 2 == 1)
print(f"n=6 x=11: relaxed odd-prime congruences and gcd=2 hold; "
      f"x^2-1={x*x-1}, n!={factorial(n)}, full-block conditions fail")
# Componentwise signs cannot be upgraded to a sign at composite modulus 15.
assert factorial(7)//16 == 315 and 315 % 15 == 0 and 71 % 15 not in (1, 14)
print(f"n=7 x=71: 15 divides 315=7!/16, but 71 mod 15={71%15}, not +/-1")

print("\nEXACT_CHEBYSHEV_LEMMA_CONTROLS domain=1<=m<=200")
for m in range(1, 201):
    middle = comb(2*m, m)
    assert 4**m <= (2*m+1)*middle
    ps = primes_upto(2*m)
    assert middle <= (2*m)**len(ps)
    for p in ps:
        vp_middle = vp_factorial(2*m, p) - 2*vp_factorial(m, p)
        assert vp_middle >= 0 and p**vp_middle <= 2*m
print("central_binomial_bounds=PASS cases=200")

print("\nBUDGET_DIAGNOSTIC precision=80_decimal_digits")
print("M_n=C'_n*log(e*B_n); L_n=log(n!/4)/2; gap=log(M_n/L_n).")
print("These displays are not exact inequalities and are not used as cutoffs.")
print("n q B_n log_L_n log_M_n log_M_minus_log_L")
for n in (4, 5, 7, 10, 100, 1000, 10000):
    exponents = block_exponents(n)
    q = len(exponents)
    B = max(exponents.values())
    logH = sum(mp.log(max(mp.mpf(1), mp.log(p))) for p in exponents)
    logC = (mp.log(mp.e/2) + mp.mpf('4.5')*mp.log(q)
            + (q+3)*mp.log(30) + logH)
    logM = logC + mp.log(mp.log(mp.e*B))
    # Sum of e_p*log(p) is exactly log(n!/4) before numerical evaluation.
    logN = sum(e*mp.log(p) for p, e in exponents.items())
    L = logN/2
    gap = logM - mp.log(L)
    assert logM > 0 and gap > 0  # Massive diagnostic margins, not proof input.
    print(f"{n} {q} {B} {mp.nstr(mp.log(L), 14)} "
          f"{mp.nstr(logM, 14)} {mp.nstr(gap, 14)}")

print("\nSTATUS exact_assertions=PASS budget_diagnostics=COMPLETED")
