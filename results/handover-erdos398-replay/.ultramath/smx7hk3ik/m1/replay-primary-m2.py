#!/usr/bin/env python3
"""Exact, standalone controls for the R3 scoped synthesis.

Searches are deliberately small: square search 1 <= n <= 64 and subset
reconstruction 4 <= n <= 16. No result outside those ranges is inferred.
All tests used for cutoffs are integer/Fraction comparisons. Decimal displays
are diagnostic only.
"""
from fractions import Fraction
from math import factorial, isqrt, prod
from decimal import Decimal, localcontext


def primes_through(n):
    ans = []
    for p in range(2, n + 1):
        if all(p % q for q in range(2, isqrt(p) + 1)):
            ans.append(p)
    return ans


def vp(n, p):
    e = 0
    while n % p == 0:
        n //= p
        e += 1
    return e


def factor(n):
    out = {}
    p = 2
    while p * p <= n:
        while n % p == 0:
            out[p] = out.get(p, 0) + 1
            n //= p
        p += 1 if p == 2 else 2
    if n > 1:
        out[n] = out.get(n, 0) + 1
    return out


def K(n):
    return max(factor(n).values(), default=0)


def omega(n):
    return len(factor(n))


def dec(x):
    with localcontext() as ctx:
        ctx.prec = 30
        return str(Decimal(x.numerator) / Decimal(x.denominator))


def e_upper(taylor_last=24):
    # e = sum_{j=0}^N 1/j! + R_N, with
    # R_N <= 1/(N+1)! * sum_{j>=0} 1/(N+2)^j.
    N = taylor_last
    partial = sum((Fraction(1, factorial(j)) for j in range(N + 1)), Fraction())
    tail = Fraction(1, factorial(N + 1)) * Fraction(N + 2, N + 1)
    return partial + tail


# Independent exact square search, with no truncation in x.
square_hits = []
for n in range(1, 65):
    N = factorial(n) + 1
    x = isqrt(N)
    if x * x == N:
        square_hits.append((n, x))
assert square_hits == [(4, 5), (5, 11), (7, 71)]
print("square_search n=1..64 hits:", square_hits)

# Same-witness common-witness table and sign quantifier controls.
print("n x s v2(x-1) v2(x+1) delta K-/K+ omega-/omega+ squarefree_signs primepower_signs")
known = {}
for n, x in square_hits:
    f = factorial(n)
    s = vp(f, 2)
    vm, vp_ = vp(x - 1, 2), vp(x + 1, 2)
    assert {vm, vp_} == {1, s - 1}
    delta = 1 if vm == s - 1 else -1
    u, rem = divmod(x - delta, 2 ** (s - 1))
    assert rem == 0 and u % 2 == 1
    dm, dp = factor(x - 1), factor(x + 1)
    km = max(dm.values())
    kp = max(dp.values())
    om, op = len(dm), len(dp)
    sf_signs = [eps for eps in (1, -1) if K(x - eps) <= 1]
    pp_signs = [eps for eps in (1, -1) if omega(x - eps) <= 1]
    for p in primes_through(n):
        if p == 2:
            continue
        q = p ** vp(f, p)
        assert x % q in (1, q - 1), (n, x, p, q)
    known[n] = dict(x=x, s=s, delta=delta, sf=sf_signs, pp=pp_signs)
    print(n, x, s, vm, vp_, delta, f"{km}/{kp}", f"{om}/{op}", sf_signs, pp_signs)

# Existential is not universal, for either fixed-cofactor predicate.
assert K(11 - 1) == 1 and K(11 + 1) == 2
assert known[5]["sf"] == [1]
assert omega(5 - 1) == 1 and omega(5 + 1) == 2
assert known[4]["pp"] == [1]
# The cofactor sign epsilon is independent of the 2-adic sign delta.
assert all(known[n]["sf"] == [-known[n]["delta"]] for n in (4, 5, 7))
assert known[4]["pp"] == [known[4]["delta"]]
print("SIGN_CONTROLS PASS: some sign does not mean both; epsilon need not equal delta")

# A uniform sign at prime factors does not survive aggregation into an
# arbitrary composite modulus, even for this genuine solution.
assert 71 % 15 == 11 and 71 % 15 not in (1, 14)
print("COMPOSITE_MODULUS_CONTROL PASS: 71 mod 15 = 11, neither +1 nor -1")

# Independent all-subsets reconstruction, including every subset each time.
subset_hits = []
subset_candidates = 0
for n in range(4, 17):
    f = factorial(n)
    s = vp(f, 2)
    O = f // (2 ** s)
    odd_primes = [p for p in primes_through(n) if p != 2]
    blocks = [p ** vp(f, p) for p in odd_primes]
    assert O == prod(blocks)
    for mask in range(1 << len(blocks)):
        subset_candidates += 1
        S = prod(block for j, block in enumerate(blocks) if (mask >> j) & 1)
        T = O // S
        A, B = 2 * S, (2 ** (s - 1)) * T
        if abs(A - B) == 2:
            assert (A + B) % 2 == 0
            x = (A + B) // 2
            assert A * B == f and x * x == f + 1
            subset_hits.append((n, x))
assert subset_hits == square_hits
print(f"subset_search n=4..16 candidates={subset_candidates} hits:", subset_hits)

# The complement is not a 2-adic switch for a fixed solution. The all-subsets
# theorem above remains valid and the same enumeration includes both masks.
n, x = 4, 5
s, O = 3, 3
S, T = 3, 1
A, B = 2 * S, 2 ** (s - 1) * T
assert (A, B, abs(A - B), (A + B) // 2) == (6, 4, 2, 5)
Ac, Bc = 2 * T, 2 ** (s - 1) * S
assert (Ac, Bc, abs(Ac - Bc)) == (2, 12, 10)
assert ((Ac + Bc) // 2) ** 2 - 1 == 48 != factorial(4)
print("COMPLEMENT_CONTROL PASS: (A,B)=(6,4) solves; complement (2,12) has |A-B|=10")

# Exact analytic cutoff controls. e_upper is proved above by a Taylor tail;
# rational radical upper bounds are certified by powers, not decimals.
E = e_upper()
assert E < Fraction(27183, 10000)
C2 = Fraction(14143, 10000)
C4 = Fraction(11893, 10000)
assert C2 * C2 > 2 and C4 ** 4 > 2
B_k2 = C4 * E ** 4
B_k3 = C4 * E ** 7
B_k7 = C4 * E ** 19
B_r1 = C2 * E ** 2 * 5 ** 4
B_r2 = C2 * E ** 2 * 9 ** 8
assert B_k2 < 65
assert B_k3 < 1305
assert B_k7 < 213000000 and B_k7 < 10 ** 9
assert B_r1 < 6532
assert B_r2 < 450000000
print("RATIONAL_UPPER_BOUNDS (diagnostic decimals; comparisons exact)")
print("k=2:", dec(B_k2), "< 65")
print("k=3:", dec(B_k3), "< 1305")
print("k=7:", dec(B_k7), "< 213000000 < 1e9 (range not searched)")
print("r=1,a=4:", dec(B_r1), "< 6532")
print("r=2,a=4:", dec(B_r2), "< 450000000 (range not searched)")

# Independently reproduce the accepted a=8 prime-power certificate n<2000.
assert Fraction(2) < Fraction(63, 50) ** 3
assert E < 3 < Fraction(29, 20) ** 3
assert Fraction(9) < Fraction(21, 10) ** 3
B8_certificate = Fraction(63, 50) * (3 * Fraction(29, 20)) * 81 * Fraction(21, 10) ** 2
assert B8_certificate == Fraction(195786801, 100000) < 2000
print("a=8,r=1 certified upper diagnostic:", dec(B8_certificate), "< 2000")
# The printed source comparison is false, using only e > 1+1+1/2 = 5/2.
assert 25 * 9 ** 8 > 10 ** 9
print("SOURCE_CONSTANT_CONTROL PASS: 4e^2*9^8 > 25*9^8 =", 25 * 9 ** 8, "> 1e9")

# Two guards on the divisor lemmas; these are examples, not general proofs.
assert 29 % factorial(2) != 0 and E ** 3 < 27 < 29
assert factorial(4) % 8 == 0 and vp(8, 2) == 3 > Fraction(4, 2)
print("DIVISOR_GUARD_CONTROLS PASS: X|n! is essential; n/(p-1), not n/p")
print("ALL SCOPED CONTROLS PASS")
