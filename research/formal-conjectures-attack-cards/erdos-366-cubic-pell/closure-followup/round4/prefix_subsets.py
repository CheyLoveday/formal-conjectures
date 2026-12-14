#!/usr/bin/env python3
"""Independent compulsory-prefix check by evaluating earlier degrees."""

import json
import sys
from math import isqrt


def is_prime(n, primes):
    for p in primes:
        if p > isqrt(n):
            return True
        if n % p == 0:
            return False
    return True


def chebyshev(x, index, modulus):
    """Evaluate T_index by adjacent scalar doubling identities."""
    a, b = 1, x % modulus
    for bit in bin(index)[2:]:
        middle = (2 * a * b - x) % modulus
        if bit == "0":
            a, b = (2 * a * a - 1) % modulus, middle
        else:
            a, b = middle, (2 * b * b - 1) % modulus
    return a


def small_exponent(n, p, threshold):
    for e in range(1, threshold + 1):
        if n % p ** (e + 1):
            return e if n % p**e == 0 else None
    return None


def check_record(record):
    H, cutoff = record["H"], record["cutoff"]
    if H <= 1 or cutoff < 2:
        raise ValueError("Invalid panel")
    L, S = H - 1, 2 * H - 1
    lo_two = small_exponent(L, 2, 1)
    hi_two = small_exponent(H, 2, 2)
    two = ["lower", lo_two] if lo_two else ["upper", hi_two] if hi_two else None
    if two:
        assert record["obstruction_at_2"] == two
        assert record["obligations"] == [] and record["degree_divisor"] is None
        return
    assert record["obstruction_at_2"] is None
    primes = [2]
    # Each product is stored with its factors. No product can first appear
    # at a tested prime when its value exceeds (q+1)/2.
    candidate_degrees = [(1, ())]
    divisor, recovered = 1, []
    for q in range(3, cutoff + 1, 2):
        if not is_prime(q, primes):
            continue
        primes.append(q)
        lower = small_exponent(L, q, 1)
        upper = small_exponent(H, q, 2)
        if lower:
            row = [q, "lower", lower]
        elif upper:
            row = [q, "upper", upper]
        elif L % q and H % q:
            row = None
            for d, ps in candidate_degrees[1:]:
                if d > (q + 1) // 2 or (chebyshev(S, d, q) + 1) % q:
                    continue
                if any((chebyshev(S, d // p, q) + 1) % q == 0 for p in ps):
                    continue
                # A first index is unique. In the new upper half,
                # q appears to even depth, once doubled from the connector.
                T = chebyshev(S, d, q**3)
                assert (T + 1) % (q * q) == 0
                if (T + 1) % (q**3):
                    row = [q, "primitive", d]
                break
        else:
            row = None
        if row:
            recovered.append(row)
            divisor *= q
            candidate_degrees += [
                (d * q, (*ps, q))
                for d, ps in candidate_degrees
                if d * q <= (cutoff + 1) // 2
            ]
    assert recovered == record["obligations"], (H, recovered, record["obligations"])
    assert divisor == record["degree_divisor"]


def main():
    if not __debug__:
        raise RuntimeError("Keep assertions enabled")
    records = json.load(sys.stdin)
    for record in records:
        check_record(record)
    print(
        json.dumps(
            {
                "verified_starts": len(records),
                "cutoffs": sorted({row["cutoff"] for row in records}),
                "verified_primitive_obligations": sum(
                    row[1] == "primitive"
                    for record in records
                    for row in record["obligations"]
                ),
            },
            indent=2,
        )
    )


if __name__ == "__main__":
    main()
