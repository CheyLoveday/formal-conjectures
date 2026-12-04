#!/usr/bin/env python3
"""Exact standard-library controls; no author script is imported."""
from collections import Counter
from fractions import Fraction
from math import factorial, gcd, isqrt

DIRECT_LIMIT = 6531
SUBSET_LIMIT = 29

def factor(n):
    out = Counter()
    d = 2
    while d * d <= n:
        while n % d == 0:
            out[d] += 1
            n //= d
        d += 1 if d == 2 else 2
    if n > 1:
        out[n] += 1
    return dict(out)

def K(n):
    f = factor(n)
    assert f
    return max(f.values())

def omega(n):
    return len(factor(n))

def v2(n):
    v = 0
    while n % 2 == 0:
        v += 1
        n //= 2
    return v

print("CONTROL exact Python integers and fractions; no floating-point decisions")
e_lo = Fraction(5, 2)
# Truncate exp(1) after j=10; the remaining tail is at most
# (1/11!) * sum_{t>=0} (1/12)^t = 12/(11*11!).
e_series_hi = sum((Fraction(1, factorial(j)) for j in range(11)), Fraction()) + Fraction(12, 11*factorial(11))
e_hi = Fraction(2718282, 1000000)
assert e_series_hi < e_hi
root2_hi = Fraction(141422, 100000)
root4_hi = Fraction(118921, 100000)
assert e_lo < e_hi and root2_hi**2 > 2 and root4_hi**4 > 2
# e < e_hi follows from the series/tail inequality stated in the proof note.
squarefree_bound = root4_hi * e_hi**4
prime_power_bound = root2_hi * e_hi**2 * 5**4
seven_free_bound = root4_hi * e_hi**19
source_repair = root2_hi * e_hi**2 * 9**8
printed_lower = 4 * e_lo**2 * 9**8
assert squarefree_bound < 65
assert prime_power_bound < 6532
assert seven_free_bound < 10**9
assert source_repair < 10**9
assert printed_lower > 10**9
print("PROVED squarefree bound <", squarefree_bound, "< 65; integer n <= 64")
print("PROVED prime-power bound <", prime_power_bound, "< 6532; integer n <= 6531")
print("PROVED 7-free bound <", seven_free_bound, "< 1000000000 (no search claim)")
print("PROVED repaired source comparison sqrt(2)e^2*9^8 < 1000000000")
print("PROVED printed comparison false: 4*(5/2)^2*9^8 =", printed_lower, "> 1000000000")

assert 2 < Fraction(63, 50)**3
assert 3 < Fraction(29, 20)**3
assert 9 < Fraction(21, 10)**3
a8_upper = Fraction(63, 50) * (3 * Fraction(29, 20)) * (81 * Fraction(21, 10)**2)
assert a8_upper == Fraction(195786801, 100000) < 2000
print("PROVED R2-m1 a=8,r=1 bound <", a8_upper, "< 2000")

f = 1
hits = []
for n in range(DIRECT_LIMIT + 1):
    if n:
        f *= n
    x = isqrt(f + 1)
    if x * x == f + 1:
        hits.append((n, x))
assert hits == [(4, 5), (5, 11), (7, 71)], hits
print(f"SEARCH 0 <= n <= {DIRECT_LIMIT}: {hits}; no other square")

print("COFACTORS n,x,epsilon,x-epsilon,K,omega")
for n, x in hits:
    for epsilon in (1, -1):
        d = x - epsilon
        print(" ", n, x, epsilon, d, K(d), omega(d))
assert K(10) == 1 and K(12) == 2
assert omega(4) == 1 and omega(6) == 2
print("PASS existential signs: (5,11) squarefree only for epsilon=+1; both-sign upgrade false")
print("PASS prime-power sign: (4,5) has omega=1 only for epsilon=+1")

for n, x in hits:
    a, b = (x - 1)//2, (x + 1)//2
    N = factorial(n)
    s = v2(N)
    assert b-a == 1 and a*b == N//4 and gcd(a, b) == 1
    assert sorted((v2(x-1), v2(x+1))) == [1, s-1]
    signatures = []
    for p, e in sorted(factor(N).items()):
        if p == 2:
            continue
        q = p**e
        residue = x % q
        assert residue in (1, q-1)
        signatures.append((p, e, 1 if residue == 1 else -1))
    print("WITNESS", (n, x), "a,b=", (a, b), "s=", s,
          "v2=", (v2(x-1), v2(x+1)), "odd_signatures=", signatures)

assert 71 % 15 == 11
print("PASS n=7,x=71: x mod 15 = 11, neither +1 nor -1; no uniform sign at composite 15")
assert gcd(4, 6) == 2 and 4*6 != factorial(6)
print("PASS parity/coprimality alone insufficient: n=6,x=5 has product 24 != 720")

def presentations(n):
    vals = factor(factorial(n))
    V = vals[2]
    odd_primes = sorted(p for p in vals if p != 2)
    O = 1
    for p in odd_primes:
        O *= p**vals[p]
    for mask in range(1 << len(odd_primes)):
        S = 1
        for j, p in enumerate(odd_primes):
            if mask >> j & 1:
                S *= p**vals[p]
        T = O//S
        A, B = 2*S, 2**(V-1)*T
        yield mask, S, A, B

n4 = list(presentations(4))
sol = next(row for row in n4 if row[1] == 3)
comp = next(row for row in n4 if row[1] == 1)
assert sol[2:] == (6, 4) and abs(sol[2]-sol[3]) == 2
assert comp[2:] == (2, 12) and abs(comp[2]-comp[3]) == 10
print("PASS complement counterexample at n=4: S=3 -> (A,B)=(6,4), x=5;")
print("     complement S=1 -> (A,B)=(2,12), |A-B|=10, hence no solution")

subset_hits = []
candidates = 0
for n in range(4, SUBSET_LIMIT + 1):
    for mask, S, A, B in presentations(n):
        candidates += 1
        if abs(A-B) == 2:
            x = (A+B)//2
            assert A*B == factorial(n) and x*x == factorial(n)+1
            subset_hits.append((n, x))
assert candidates == 2890
assert subset_hits == hits
print(f"SEARCH all subsets, 4 <= n <= {SUBSET_LIMIT}: {candidates} candidates; hits {subset_hits}")
print("PASS complement failure does not reject the all-subsets characterization")
print("ALL CHECKS PASSED; finite scope only; no uniform fixed-r/k coverage proved")
