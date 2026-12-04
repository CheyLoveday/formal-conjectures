#!/usr/bin/env python3
"""Non-author exact audit of the frozen primary m4 modular filter.

No primary code is imported. Direct implicit-mask enumeration is used through
n=50; an independently written residue join is used for n=51..150.
"""
from math import factorial, isqrt


def prime_list(n):
    return [p for p in range(2, n + 1) if all(p % d for d in range(2, isqrt(p) + 1))]


def exponent(n, p):
    total = 0
    while n:
        n //= p
        total += n
    return total


def data(n):
    s = exponent(n, 2)
    qs = [p ** exponent(n, p) for p in prime_list(n) if p != 2]
    odd_part = 1
    for q in qs:
        odd_part *= q
    return s - 2, odd_part, qs


def residue_array(qs, modulus):
    """res[mask] is the subset residue; masks are implicit, not stored pairs."""
    res = [0] * (1 << len(qs))
    res[0] = 1
    for mask in range(1, len(res)):
        bit = mask & -mask
        j = bit.bit_length() - 1
        res[mask] = res[mask ^ bit] * qs[j] % modulus
    return res


def exact_product(mask, qs):
    value = 1
    while mask:
        bit = mask & -mask
        value *= qs[bit.bit_length() - 1]
        mask ^= bit
    return value


def audit_n(n):
    h, odd_part, qs = data(n)
    modulus = 1 << h
    q = len(qs)
    masks = set()
    if n <= 50:
        method = "direct"
        residues = residue_array(qs, modulus)
        for mask, value in enumerate(residues):
            if value == 1 or value == modulus - 1:
                masks.add(mask)
    else:
        method = "join"
        cut = q // 2
        left_qs, right_qs = qs[:cut], qs[cut:]
        left = residue_array(left_qs, modulus)
        right = residue_array(right_qs, modulus)
        right_by_residue = {}
        for rmask, value in enumerate(right):
            right_by_residue.setdefault(value, []).append(rmask)
        for lmask, lvalue in enumerate(left):
            inverse = pow(lvalue, -1, modulus)
            for rvalue in (inverse, -inverse % modulus):
                for rmask in right_by_residue.get(rvalue, ()):
                    masks.add(lmask | (rmask << cut))
    exact_hits = []
    nonzero = []
    for mask in sorted(masks):
        S = exact_product(mask, qs)
        T = odd_part // S
        difference = abs(S - (1 << h) * T)
        if difference == 1:
            x = S + (1 << h) * T
            assert x * x - 1 == factorial(n)
            exact_hits.append((mask, x))
        if mask:
            nonzero.append((mask, S, difference))
    return method, q, h, len(masks), nonzero, exact_hits


def main():
    print("Independent frozen-m4 audit; no primary code imported")
    all_hits = []
    nonzero_rows = []
    counts = {}
    for n in range(4, 151):
        method, q, h, count, nonzero, exact_hits = audit_n(n)
        counts[n] = count
        print("n", n, "method", method, "q", q, "h", h,
              "modular_masks", count, "nonzero", len(nonzero),
              "exact_hits", exact_hits)
        if nonzero:
            nonzero_rows.append((n, nonzero))
        all_hits.extend((n, x) for _, x in exact_hits)
    print("NONZERO SURVIVOR ROWS:", nonzero_rows)
    for n in range(4):
        N = factorial(n)
        y = isqrt(N + 1)
        if y * y == N + 1 and y > 0:
            all_hits.append((n, y))
    all_hits.sort()
    print("ALL EXACT POSITIVE SOLUTIONS 0<=n<=150:", all_hits)
    assert all_hits == [(4, 5), (5, 11), (7, 71)]
    assert all(counts[n] == 1 for n in range(9, 151))

    h, O, qs = data(15)
    ps = [p for p in prime_list(15) if p != 2]
    assert ps == [3, 5, 7, 11, 13] and h == 9
    q5 = 5 ** exponent(15, 5)
    q7 = 7 ** exponent(15, 7)
    q13 = 13 ** exponent(15, 13)
    A, B = q5, q7 * q13
    assert (A, B) == (125, 637) and B - A == 512
    assert A % (1 << h) == B % (1 << h) == 125
    print("n=15 INJECTIVITY CONTROL: distinct full-block products", A, B,
          "differ by 512 and collide modulo 2^9")
    print("PASS: full n=4..150 domain computed; exact survivors independently recovered")
    print("LIMIT: this finite computation supplies no asymptotic exclusion or uniform coverage")


if __name__ == "__main__":
    main()
