"""Produce integer separating inequalities for both periodic survivor sets."""

from bisect import bisect_right
from collections import Counter
from functools import cache
from math import gcd, prod
import json

import numpy as np


SEEDS = (2, 3, 5, 7, 11, 13)
LIMIT = 20_000


def sieve(n):
    prime = bytearray([1]) * (n + 1)
    prime[:2] = bytes(2)
    for p in range(2, n + 1):
        if prime[p]:
            yield p
            prime[2 * p :: p] = bytes(n // p - 1)


PRIMES = tuple(sieve(LIMIT))
WHEEL = prod(SEEDS)
# Team A owns 2. The mask represents its other five seed primes.
SPLITS = tuple(
    2 * prod(p for i, p in enumerate(SEEDS[1:]) if mask >> i & 1) for mask in range(32)
)


@cache
def ranks(modulus):
    pattern = [int(gcd(j, modulus) == 1) for j in range(modulus)]
    return np.cumsum([0] + pattern + pattern)


@cache
def extrema(modulus, length):
    rank = ranks(modulus)
    turns, rem = divmod(length, modulus)
    counts = rank[rem : rem + modulus] - rank[:modulus]
    base = turns * int(rank[modulus])
    return base + int(counts.min()), base + int(counts.max())


def certificate(n, counts, a):
    b = WHEEL // a
    left = extrema(a, n)[0]
    right = extrema(b, n)[0]
    items = Counter()
    for length, multiplicity in counts.items():
        items[extrema(a, length)[1], extrema(b, length)[1]] += multiplicity
    # Test the breakpoints of the piecewise-linear support bound.
    weights = {(1, 0), (0, 1)}
    for alpha, beta in items:
        common = gcd(alpha, beta)
        weights.add((beta // common, alpha // common))
    for u, v in sorted(weights, key=lambda uv: (sum(uv), uv)):
        capacity = sum(
            k * max(u * alpha, v * beta) for (alpha, beta), k in items.items()
        )
        required = u * left + v * right
        if required > capacity:
            return [u, v, required - capacity]
    return None


def block(start, end):
    n = start - 1  # Even the shorter interval [1,start) cannot be covered.
    counts = Counter(
        (n + p - 1) // p for p in PRIMES[len(SEEDS) : bisect_right(PRIMES, end)]
    )
    witnesses = []
    for a in SPLITS:
        proof = certificate(n, counts, a)
        if proof is None:
            return None
        witnesses.append(proof)
    return {"lo": start, "hi": end, "duals": witnesses}


def scan(start, end, results):
    proof = block(start, end)
    if proof:
        results.append(proof)
        return None
    if start == end:
        return start
    middle = (start + end) // 2
    gap = scan(start, middle, results)
    return gap if gap is not None else scan(middle + 1, end, results)


def main():
    blocks = []
    gap = scan(13, 7561, blocks)
    if gap is None:
        gap = scan(7562, LIMIT, blocks)
    n = 7013 - 1
    counts = Counter((n + p - 1) // p for p in PRIMES if 13 < p <= 7013)
    print(
        json.dumps(
            {
                "seeds": SEEDS,
                "A_moduli": SPLITS,
                "scan_limit": LIMIT,
                "last_excluded": blocks[-1]["hi"],
                "first_inconclusive": gap,
                "at_7013_A210_B143": certificate(n, counts, 210),
                "blocks": blocks,
            },
            separators=(",", ":"),
        )
    )


if __name__ == "__main__":
    main()
