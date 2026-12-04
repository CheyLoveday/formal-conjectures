#!/usr/bin/env python3
"""Exact standard-library controls for Erdos 398 Round 4, route D.

Nothing in the finite computations is used as an asymptotic proof.  The
script independently checks the finite statements printed in route-d.md.
"""

from collections import Counter
from fractions import Fraction
import math
import time

START = time.time()


def primes(n):
    sieve = bytearray(b"\1") * (n + 1)
    if n >= 0:
        sieve[0] = 0
    if n >= 1:
        sieve[1] = 0
    for p in range(2, math.isqrt(n) + 1):
        if sieve[p]:
            sieve[p * p : n + 1 : p] = b"\0" * ((n - p * p) // p + 1)
    return [p for p in range(2, n + 1) if sieve[p]]


def vp_factorial(n, p):
    answer = 0
    power = p
    while power <= n:
        answer += n // power
        power *= p
    return answer


def block_data(n):
    """Odd primes, full odd factorial blocks, odd part, s, h=s-2."""
    ps = [p for p in primes(n) if p != 2]
    blocks = [p ** vp_factorial(n, p) for p in ps]
    odd_part = math.prod(blocks)
    s = vp_factorial(n, 2)
    assert s == n - n.bit_count()
    assert odd_part * 2**s == math.factorial(n)
    return ps, blocks, odd_part, s, s - 2


def product_mask(mask, values):
    answer = 1
    while mask:
        bit = mask & -mask
        answer *= values[bit.bit_length() - 1]
        mask -= bit
    return answer


def enum_side(values, modulus):
    """All (residue,mask) pairs; list index order is immaterial."""
    result = [(1, 0)]
    for j, q in enumerate(values):
        result += [(value * q % modulus, mask | (1 << j))
                   for value, mask in result]
    assert len(result) == 2 ** len(values)
    return result


def modular_survivors(n):
    """Enumerate every S_J congruent to +1 or -1 modulo 2^h by MITM.

    Returns (primes,blocks,odd part,h,entries), where an entry is
    (mask,S_J,eta,exact_difference_boolean).  The dictionary on the right
    retains every mask, so modular collisions cannot hide a survivor.
    """
    ps, blocks, O, s, h = block_data(n)
    assert h >= 1
    modulus = 1 << h
    cut = len(blocks) // 2
    left = enum_side(blocks[:cut], modulus)
    right = enum_side(blocks[cut:], modulus)
    right_by_residue = {}
    for residue, mask in right:
        right_by_residue.setdefault(residue, []).append(mask)
    entries = {}
    targets = (1,) if modulus == 2 else (1, -1)
    for left_residue, left_mask in left:
        inverse = pow(left_residue, -1, modulus)
        for eta in targets:
            wanted = (eta % modulus) * inverse % modulus
            for right_mask in right_by_residue.get(wanted, []):
                mask = left_mask | (right_mask << cut)
                S = (product_mask(left_mask, blocks[:cut])
                     * product_mask(right_mask, blocks[cut:]))
                assert O % S == 0
                T = O // S
                assert S % modulus == eta % modulus
                exact = abs(S - (1 << h) * T) == 1
                entry = (mask, S, eta, exact)
                assert mask not in entries
                entries[mask] = entry
                if exact:
                    A, B = 2 * S, 2 ** (h + 1) * T
                    assert A * B == math.factorial(n)
                    assert abs(A - B) == 2
                    x = (A + B) // 2
                    assert x * x == math.factorial(n) + 1
    return ps, blocks, O, h, sorted(entries.values())


def brute_entries(n):
    """Independent direct all-subsets enumeration for cross-checking."""
    ps, blocks, O, s, h = block_data(n)
    modulus = 1 << h
    exact_products = [1]
    for q in blocks:
        exact_products += [value * q for value in exact_products]
    entries = []
    for mask, S in enumerate(exact_products):
        residue = S % modulus
        if residue == 1 or residue == modulus - 1:
            eta = 1 if residue == 1 else -1
            T = O // S
            entries.append((mask, S, eta,
                            abs(S - (1 << h) * T) == 1))
    return sorted(entries)


def all_residue_groups(n):
    _, blocks, _, _, h = block_data(n)
    modulus = 1 << h
    residues = [1]
    for q in blocks:
        residues += [value * q % modulus for value in residues]
    groups = {}
    for mask, residue in enumerate(residues):
        groups.setdefault(residue, []).append(mask)
    return h, residues, groups


def factor_small(x):
    result = []
    p = 2
    while p * p <= x:
        if x % p == 0:
            exponent = 0
            while x % p == 0:
                x //= p
                exponent += 1
            result.append((p, exponent))
        p += 1 if p == 2 else 2
    if x > 1:
        result.append((x, 1))
    return result


print("ROUTE D EXACT CONTROLS")
print("python", __import__("sys").version.replace("\n", " "))

print("\n[1] Rational constants (no floating-point cutoffs)")
# The tail after j=10 is at most (1/11!)*sum_{t>=0}12^(-t).
e_upper = sum((Fraction(1, math.factorial(j)) for j in range(11)),
              Fraction(12, 11 * math.factorial(11)))
assert e_upper < Fraction(11, 4)
assert 4 * e_upper < 11
assert 8 * 11**4 < 20**4  # 8^(1/4) < 20/11
assert e_upper * Fraction(20, 11) < 5
print("e_upper =", e_upper, "approximately", float(e_upper))
print("e_upper < 11/4; 4*e_upper < 11")
print("8*11^4 =", 8 * 11**4, "< 20^4 =", 20**4,
      "; e_upper*(20/11) < 5")

print("\n[2] Complete-block and p^2 <= 3^(p-1) checks")
# The displayed domain is evidence only; route-d.md proves both generally.
for n in range(4, 151):
    _, blocks, _, _, _ = block_data(n)
    for q in blocks:
        assert q * q <= 3**n  # equivalent to q <= 3^(n/2)
assert all(p * p <= 3 ** (p - 1) for p in range(3, 10000, 2))
print("q_p^2 <= 3^n verified for every complete odd block, 4 <= n <= 150")
print("p^2 <= 3^(p-1) verified for every odd integer 3 <= p <= 9999")

print("\n[3] MITM versus direct enumeration, and exact surviving family")
for n in range(4, 41):
    assert modular_survivors(n)[-1] == brute_entries(n)
print("MITM and direct all-subsets enumeration agree for every 4 <= n <= 40")
aggregate = Counter()
exact_hits = []
for n in range(4, 151):
    ps, blocks, O, h, entries = modular_survivors(n)
    nonempty = [entry for entry in entries if entry[0] != 0]
    exact = [entry for entry in entries if entry[3]]
    if n <= 8:
        print("n=", n, "odd_blocks=", len(blocks), "h=", h,
              "targets=", len(entries), "nonempty=", len(nonempty),
              "exact=", len(exact), "entries=", entries)
    else:
        assert len(entries) == 1 and entries[0][0] == 0
        assert not nonempty and not exact
    aggregate["targets"] += len(entries)
    aggregate["nonempty"] += len(nonempty)
    aggregate["exact"] += len(exact)
    for _, S, eta, _ in exact:
        T = O // S
        x = (2 * S + 2 ** (h + 1) * T) // 2
        exact_hits.append((n, x))
assert exact_hits == [(4, 5), (5, 11), (7, 71)]
print("For every 9 <= n <= 150: only the empty subset hits +/-1; it is not exact")
print("All exact subset solutions with 4 <= n <= 150:", exact_hits)
print("Aggregate over 4 <= n <= 150:", dict(aggregate))

print("\n[4] Adverse modular controls and collisions through n=70")
collision_ns = []
for n in range(4, 71):
    h, residues, groups = all_residue_groups(n)
    collisions = len(residues) - len(groups)
    if collisions:
        collision_ns.append(n)
        print("n=", n, "h=", h, "subsets=", len(residues),
              "distinct_residues=", len(groups),
              "collision_excess=", collisions)
assert collision_ns == [4, 5, 6, 7, 15, 19]
print("Complete collision domain: collision n's in [4,70] are", collision_ns)

# n=8: injective, a nonempty -1 target, but no exact consecutive factors.
h8, residues8, groups8 = all_residue_groups(8)
assert len(groups8) == len(residues8) == 8
entries8 = brute_entries(8)
nonempty8 = [entry for entry in entries8 if entry[0]]
assert nonempty8 == [(5, 63, -1, False)]
assert 9 * 7 == 63 and 315 // 63 == 5
assert 63 % 32 == 31 and abs(63 - 32 * 5) == 97
print("n=8 adverse target: S=9*7=63, T=5, modulus=32, difference=97;")
print("all eight subset residues are distinct, so injectivity does not rule it out")

# n=15: a collision among genuine full blocks, including low primes.
_, blocks15, O15, s15, h15 = block_data(15)
assert blocks15 == [729, 125, 49, 11, 13]
assert h15 == 9 and O15 == 638512875
assert 49 * 13 - 125 == 2**h15 == 512
assert (49 * 13) % 512 == 125 % 512 and 49 * 13 != 125
entries15 = brute_entries(15)
assert [entry[0] for entry in entries15] == [0]
print("n=15 collision: 5-block 125 and 7,13-block product 637 differ by 512")
print("Their residues agree modulo 512, but the only +/-1 target mask is empty")

print("\n[5] Positive solutions through n=8018 and conditional omega classifications")
factorial = 1
square_hits = []
for n in range(1, 8019):
    factorial *= n
    x = math.isqrt(factorial + 1)
    if x * x == factorial + 1:
        square_hits.append((n, x))
assert square_hits == [(4, 5), (5, 11), (7, 71)]
print("Exhaustive square test for every positive n <= 8018:", square_hits)
for n, x in square_hits:
    f = math.factorial(n)
    for d in (x - 1, x + 1):
        factors = factor_small(d)
        R = len(factors)
        r = R - 1
        assert d % 2 == 0 and R >= 1
        assert n < 11 * 3**r
        if factors[0][1] == 1:
            assert n < 5 * 3**r
        for p, exponent in factors:
            if p != 2:
                q = p ** vp_factorial(n, p)
                assert exponent == vp_factorial(n, p)
                assert d % q == 0 and q * q <= 3**n
        print("(n,x,d)=", (n, x, d), "factorization=", factors,
              "omega=", R, "uniform_rhs=", 11 * 3**r)

# If some sign has omega <= r, the theorem gives n < 11*3^(r-1).
# The largest cutoff needed below is r=7: n < 8019, exactly the searched range.
for r in range(1, 8):
    cutoff = 11 * 3 ** (r - 1)
    assert cutoff <= 8019
    qualifying = []
    for n, x in square_hits:
        if cutoff <= 8019 and n < cutoff:
            if min(len(factor_small(x - 1)), len(factor_small(x + 1))) <= r:
                qualifying.append((n, x))
    expected = [(4, 5)] if r == 1 else square_hits
    assert qualifying == expected, (r, qualifying, expected)
print("For each fixed r=1,...,7, the theorem reduces the existential-sign")
print("omega<=r classification to n < 11*3^(r-1) <= 8019, searched above.")
print("All three hits have a sign with omega<=2, hence qualify for every r>=2;")
print("only (4,5) qualifies for r=1.")

print("\n[6] Additional sign/product controls")
assert factor_small(10) == [(2, 1), (5, 1)]
assert factor_small(12) == [(2, 2), (3, 1)]
assert max(e for _, e in factor_small(10)) == 1
assert max(e for _, e in factor_small(12)) == 2
assert len(factor_small(4)) == 1 and len(factor_small(6)) == 2
assert 71 % 15 not in (1, 14)
assert (5 - 1) * (5 + 1) == 24 and 24 != math.factorial(6)
print("n=5: x-1=10 squarefree, x+1=12 not squarefree (no both-sign K upgrade)")
print("n=4: omega(x-1)=1 but omega(x+1)=2")
print("n=7: 71 mod 15 is", 71 % 15, ", neither composite-modulus sign")
print("n=6,x=5: gcd/sign algebra holds locally but (x-1)(x+1)=24 != 6!")
print("\nALL ASSERTIONS PASSED; elapsed_seconds=", time.time() - START)
