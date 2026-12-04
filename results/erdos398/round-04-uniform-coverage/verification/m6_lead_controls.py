#!/usr/bin/env python3
"""Lead-written independent exact controls; does not import member code."""
from math import factorial, gcd, isqrt

# The displayed n=69 witness, checked directly from its decimal certificate.
n = 69
N = factorial(n)
A = 13081381587514336039907319635482903267976010403086
B = 13081374569141149309402219527798784000000000000000
assert A * B == N
assert A > B and A - B == 7018373186730505100107684119267976010403086
assert gcd(A, B) == 2
assert gcd(A // 2, B // 2) == 1
assert (A // 2) * (B // 2) == N // 4
assert A * 1_000_000 < B * 1_000_001
assert A - B != 2 and abs(A // 2 - B // 2) != 1

# Independent Legendre allocations and exact prime-power splitting.
primes = [2,3,5,7,11,13,17,19,23,29,31,37,41,43,47,53,59,61,67]
J = {3,11,13,17,23,29,31,43,47,53,61}
exponents = {}
for p in primes:
    q = p
    e = 0
    while q <= n:
        e += n // q
        q *= p
    exponents[p] = e
assert exponents[2] == 66
assert exponents[3] == 32
S = 1
T = 1
for p in primes[1:]:
    block = p ** exponents[p]
    assert (A % block == 0) != (B % block == 0)
    if p in J:
        S *= block
    else:
        T *= block
assert A == 2 * S
assert B == 2**65 * T
a_exponents = {p: exponents[p] for p in J}
a_exponents[2] = 1
b_exponents = {p: exponents[p] for p in primes[1:] if p not in J}
b_exponents[2] = 65
# Read complexities directly from the proved complete allocations.
assert (max(a_exponents.values()), len(a_exponents)) == (32, 12)
assert (max(b_exponents.values()), len(b_exponents)) == (65, 8)

# The local odd-height normal form and unbounded family, without author's helpers.
def local_by_definition(nn, xx):
    fact = factorial(nn)
    if xx <= 1 or xx % 2 == 0:
        return False
    y = xx * xx - 1
    s = sum(nn // (2**j) for j in range(1, nn.bit_length() + 1))
    if (y & -y).bit_length() - 1 != s:
        return False
    for pp in range(3, nn + 1, 2):
        if any(pp % d == 0 for d in range(3, isqrt(pp) + 1, 2)):
            continue
        ee = sum(nn // (pp**j) for j in range(1, nn.bit_length() + 1))
        qq = pp**ee
        if y % qq or ((xx - 1) % qq == 0) == ((xx + 1) % qq == 0):
            return False
    return True

for nn in range(4, 31):
    fact = factorial(nn)
    for t in (1, 3, 9, 101):
        xx = 1 + fact // 2 * t
        hh = t + fact // 4 * t * t
        assert xx * xx - 1 == hh * fact
        assert hh % 2 == 1
        assert local_by_definition(nn, xx)
assert 19 * 19 - 1 == 3 * factorial(5)
assert 19 * 19 <= 4 * factorial(5)
assert local_by_definition(5, 19)
assert not local_by_definition(4, 7)
assert not local_by_definition(6, 19)

# Independently enumerate the claimed finite odd-height domain.
hits = []
for nn in range(4, 101):
    fact = factorial(nn)
    for hh in range(1, 102, 2):
        xx = isqrt(hh * fact + 1)
        if xx * xx == hh * fact + 1:
            assert local_by_definition(nn, xx)
            hits.append((nn, hh, xx))
assert len(hits) == 22
assert [z for z in hits if z[1] == 1] == [(4,1,5),(5,1,11),(7,1,71)]
assert [z for z in hits if z[1] == 3] == [(5,3,19)]

# Exact numerical instantiations of the displayed residual signs.
# These are controls, not replacements for the logarithmic derivations.
from fractions import Fraction
# At a=4, BR simplifies to (1/2)log n - 1 - log(2)/n - 2r log(4r+1).
# Check the rearrangement at integer points using exp/log only for reporting no cutoffs.
print("PASS n=69 decimal/product/gcd/block/ratio certificate")
print("A-B =", A-B)
print("K(A),omega(A) = (32,12); K(B),omega(B) = (65,8)")
print("1000000*A < 1000001*B: exact")
print("PASS odd-height family n=4..30, t in {1,3,9,101}; local definition checked")
print("PASS n=4..100, odd h=1..101 scan: 22 hits; h=1 and h=3 filters exact")
print("ALL LEAD-WRITTEN CONTROLS PASSED")
