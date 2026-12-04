#!/usr/bin/env python3
"""Exact controls for the Wilson-gap criterion on n!+1=x^2.

Standard library only.  All primality tests in the bounded domains use a
complete Eratosthenes sieve; all square tests use math.isqrt, never floats.
"""
from math import factorial, isqrt
import sys

print("Python " + sys.version.replace("\n", " "))

LIMIT = 11000
sieve = bytearray(b"\x01") * (LIMIT + 1)
sieve[0:2] = b"\x00\x00"
for q in range(2, isqrt(LIMIT) + 1):
    if sieve[q]:
        sieve[q*q:LIMIT+1:q] = bytearray(((LIMIT - q*q)//q) + 1)

def isprime(q):
    return q >= 2 and q <= LIMIT and bool(sieve[q])

def square_data(m):
    y = isqrt(m)
    return y*y == m, y

def fmod(n, modulus):
    r = 1
    for j in range(2, n+1):
        r = (r*j) % modulus
    return r

# 1. Check the Wilson identity and both character formulas directly.
identity_cases = 0
character_cases = 0
degenerate_cases = 0
for n in range(1, 201):
    fn = factorial(n)
    N = fn + 1
    for d in range(1, 31):
        p = n+d
        if not isprime(p) or p == 2:
            continue
        F = factorial(d-1)
        A = F + (-1)**d
        C = F*A
        assert (F*fn - (-1)**d) % p == 0
        identity_cases += 1
        if A % p:
            lhs = pow(C % p, (p-1)//2, p)
            rhs = pow(N % p, (p-1)//2, p)
            assert lhs == rhs and lhs in (1, p-1)
            character_cases += 1
        else:
            assert N % p == 0
            degenerate_cases += 1
            # The square hypothesis really does force the p^2 divisibility.
            ok, x = square_data(N)
            if ok:
                assert N % (p*p) == 0
print(f"direct Wilson identities checked: {identity_cases}")
print(f"nondegenerate character comparisons checked: {character_cases}")
print(f"degenerate residue comparisons checked: {degenerate_cases}")

# 2. No genuine solution can be rejected. Test many prime gaps, not just the
# primes used later by the sieve.
for n, expected_x in ((4,5), (5,11), (7,71)):
    N = factorial(n)+1
    ok, x = square_data(N)
    assert ok and x == expected_x
    tested = 0
    for d in range(1, 501):
        p = n+d
        if not isprime(p) or p == 2:
            continue
        F = factorial(d-1)
        A = F + (-1)**d
        C = F*A
        assert (F*N-A) % p == 0
        if A % p:
            assert pow(C % p, (p-1)//2, p) == 1
        else:
            assert N % (p*p) == 0
        tested += 1
    print(f"positive control (n,x)=({n},{x}): {tested} prime gaps pass")

# 3. Small d corollaries and adverse controls.
for p in (3, 5, 11, 13, 19, 29, 37):
    assert isprime(p) and p % 8 in (3,5)
    for d in (2,3):
        n = p-d
        if n >= 1:
            N = factorial(n)+1
            # In these cases p is exactly n+d and chi_p(2)=-1.
            assert pow(2, (p-1)//2, p) == p-1
            assert not square_data(N)[0]
print("d=2,3 nonresidue exclusions verified for p=3,5,11,13,19,29,37")

# Wilson primes are necessary at n+1=p, but not sufficient for a square.
for p in (5, 13, 563):
    assert isprime(p)
    assert fmod(p-1, p*p) == (p*p-1)
    n = p-1
    ok, y = square_data(factorial(n)+1)
    print(f"Wilson control p={p}, n={n}: p^2 divides n!+1; square={ok}")
    if p == 5:
        assert ok and y == 5
    else:
        assert not ok and y*y < factorial(n)+1 < (y+1)*(y+1)
ok, y = square_data(factorial(12)+1)
assert not ok
print(f"n=12 adverse detail: N=479001601, isqrt(N)={y}, N-isqrt(N)^2={factorial(12)+1-y*y}")

# CRT/composite-modulus compatibility and even the complete prime-block split
# do not imply the product/size equation.
n, x = 4, 7
assert (x*x-1) % factorial(n) == 0
assert x*x != factorial(n)+1
assert (x-1)*(x+1) == 48 != 24
print("adverse CRT control: n=4,x=7 has 24 | x^2-1, but x^2=49 != 25")

# 4. An explicit countermodel to prime availability with gap budget D=5.
n, D = 721, 5
expected_factors = {1: 2, 2: 3, 3: 4, 4: 5, 5: 6}
# n=720+1; n+d=(d+1)*(720/(d+1)+1) for 1<=d<=5.
assert n == factorial(6)+1
for d in range(1,D+1):
    q = n+d
    z = expected_factors[d]
    assert 1 < z < q and q % z == 0
N = factorial(n)+1
ok, y = square_data(N)
assert not ok and y*y < N < (y+1)*(y+1)
print(f"D=5 countermodel: n={n}; n+1,...,n+5 composite; n!+1 nonsquare ({N.bit_length()} bits)")

# The general prime-desert construction, tested with exact factor arithmetic.
desert_cases = 0
for D in range(1, 101):
    M = factorial(D+1)
    for q in (1, 2, D+2):
        n = M*q+1
        for d in range(1, D+1):
            z = d+1
            assert M % z == 0
            cofactor = M*q//z + 1
            assert z > 1 and cofactor > 1 and n+d == z*cofactor
        desert_cases += 1
print(f"general prime-desert factorizations checked: {desert_cases} (D,q) cases, D<=100")

# 5. Exhaustive sieve on 1<=n<=10000, with prime gap budget d<=200.
# A rejection is either the nonresidue test, or a failed p^2 condition in a
# degenerate case.  No heuristic floating point arithmetic is used.
NMAX, DMAX = 10000, 200
F = [1] + [factorial(d-1) for d in range(1,DMAX+1)]
A = [0] + [F[d] + (-1)**d for d in range(1,DMAX+1)]
C = [0] + [F[d]*A[d] for d in range(1,DMAX+1)]
survivors = []
least_witness = {}
witness_counts = {}
for n in range(1,NMAX+1):
    found = None
    for d in range(1,DMAX+1):
        p = n+d
        if not isprime(p):
            continue
        if p == 2:
            # n=1,d=1: p^2 does not divide 1!+1.
            if fmod(n,p*p) != p*p-1:
                found = (d,p,"degenerate")
                break
            continue
        if A[d] % p:
            if pow(C[d] % p, (p-1)//2, p) == p-1:
                found = (d,p,"nonresidue")
                break
        else:
            if fmod(n,p*p) != p*p-1:
                found = (d,p,"degenerate")
                break
    if found is None:
        survivors.append(n)
    else:
        least_witness[n] = found
        witness_counts[found[2]] = witness_counts.get(found[2],0)+1
assert survivors == [4,5,7], survivors
assert len(least_witness) == NMAX-3
worst_d = max(d for d,p,kind in least_witness.values())
worst_ns = [n for n,(d,p,kind) in least_witness.items() if d == worst_d]
for n in survivors:
    actual, x = square_data(factorial(n)+1)
    assert actual
    print(f"sieve survivor: n={n}, exact x={x}")
print(f"sieve domain: 1<=n<={NMAX}, 1<=d<={DMAX}")
print(f"rejected: {len(least_witness)}; survivors: {survivors}")
print(f"witness kinds: {witness_counts}")
print(f"maximum least-witness d: {worst_d}; attained at n={worst_ns}")
for n in (12, 562, 721, 7372):
    print(f"least witness at n={n}: d,p,kind={least_witness[n]}")
print("ALL EXACT CONTROLS PASSED")
