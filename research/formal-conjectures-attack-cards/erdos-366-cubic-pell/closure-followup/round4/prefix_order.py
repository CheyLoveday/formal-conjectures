#!/usr/bin/env python3
"""Exact compulsory-prime prefix using multiplicative orders."""

import argparse
import json
from math import prod


def smallest_factors(limit):
    """Tabulate the least prime divisor by the Eratosthenes sieve."""
    table = list(range(limit + 1))
    p = 2
    while p * p <= limit:
        if table[p] == p:
            for n in range(p * p, limit + 1, p):
                if table[n] == n:
                    table[n] = p
        p += 1
    return table


def factor(n, table):
    factors = {}
    while n > 1:
        p = table[n]
        factors[p] = factors.get(p, 0) + 1
        n //= p
    return factors


def power_w(trace, exponent, modulus):
    """Power of w with w² = 2 S w - 1, as its two coordinates."""

    def multiply(x, y):
        a, b = x
        c, d = y
        return (
            (a * c - b * d) % modulus,
            (a * d + b * c + 2 * trace * b * d) % modulus,
        )

    result = (1, 0)
    base = (0, 1)
    while exponent:
        if exponent % 2:
            result = multiply(result, base)
        base = multiply(base, base)
        exponent //= 2
    return result


def upper_rank(q, S, table):
    discriminant = (S * S - 1) % q
    # Split: Frobenius fixes both roots. Inert: it interchanges inverse roots.
    order = q - 1 if pow(discriminant, (q - 1) // 2, q) == 1 else q + 1
    for p in factor(order, table):
        while order % p == 0 and power_w(S, order // p, q) == (1, 0):
            order //= p
    return order // 2 if order % 4 == 2 else None


def inherited(q, L, H):
    if L % q == 0 and L % (q * q) != 0:
        return "lower", 1
    if H % q == 0 and H % (q**3) != 0:
        return "upper", 1 if H % (q * q) else 2
    return None


def closure_prefix(H, cutoff, table):
    if H <= 1 or cutoff < 2:
        raise ValueError("Require H > 1 and a prime cutoff >= 2")
    S, L = 2 * H - 1, H - 1
    two = inherited(2, L, H)
    if two:
        return {
            "H": H,
            "cutoff": cutoff,
            "obstruction_at_2": list(two),
            "obligations": [],
            "degree_divisor": None,
        }
    obligations = []
    known = set()
    for q in range(3, cutoff + 1, 2):
        if table[q] != q:
            continue
        old = inherited(q, L, H)
        if old:
            obligations.append([q, *old])
            known.add(q)
            continue
        if L % q == 0 or H % q == 0:
            continue
        d = upper_rank(q, S, table)
        if d is None:
            continue
        assert 1 < d < q
        factors = factor(d, table)
        if any(e != 1 or p not in known for p, e in factors.items()):
            continue
        q3 = q**3
        a, b = power_w(S, d, q3)
        # w^{-1}=2S-w, and (w^d+w^{-d}+2)/4 is the upper half.
        if (a + S * b + 1) % q3:
            obligations.append([q, "primitive", d])
            known.add(q)
    return {
        "H": H,
        "cutoff": cutoff,
        "obstruction_at_2": None,
        "obligations": obligations,
        "degree_divisor": prod(known),
    }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--cutoff", type=int, required=True)
    parser.add_argument("H", nargs="+", type=int)
    args = parser.parse_args()
    factors = smallest_factors(args.cutoff + 1)
    records = [closure_prefix(H, args.cutoff, factors) for H in args.H]
    print(json.dumps(records, indent=2))


if __name__ == "__main__":
    main()
