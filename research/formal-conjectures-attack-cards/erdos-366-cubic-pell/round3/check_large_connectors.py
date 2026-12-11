"""Independently verify polynomial identities, all-height square gaps and each finite range."""

from math import isqrt
import json
from pathlib import Path
import sys


def recurrence_q(p, s):
    # Q_1=1, Q_3=2s-1, Q_(j+2)=2sQ_j-Q_(j-2).
    previous, value = 1, 2*s-1
    for _ in range((p-3)//2):
        previous, value = value, 2*s*value-previous
    return value


def binomial_certificate(values):
    # For integer t>=0, P(B+t)=sum_j delta^j P(B) binom(t,j).
    first = []
    while values:
        first.append(values[0])
        values = [b-a for a, b in zip(values, values[1:])]
    return first[0] > 0 and min(first) >= 0


def polynomial(row, s):
    return sum(c * s**i for i, c in enumerate(row))


def check(row):
    p = row["prime"]
    degree = (p-1)//2
    start = row["square_sandwich_from"]
    scale = row["scale"]
    c = row["center_low_to_high"]
    r = row["remainder_low_to_high"]
    q = row["connector_low_to_high"]
    assert scale > 0 and len(c)-1 == degree//2 and len(q)-1 == degree
    assert 0 <= len(r)-1 < degree//2 and start >= 2
    # These degree-bounded integer polynomials agree on more points than their degrees.
    for s in range(degree+1):
        actual = recurrence_q(p,s)
        assert polynomial(q,s) == actual
        assert scale**2*actual == polynomial(c,s)**2+polynomial(r,s)
    sign = 1 if r[-1] > 0 else -1
    heights = list(range(start, start+degree+1))
    centers = [polynomial(c,s) for s in heights]
    positive_remainders = [sign*polynomial(r,s) for s in heights]
    margins = [2*x+sign-y for x,y in zip(centers,positive_remainders)]
    assert all(binomial_certificate(v) for v in (centers,positive_remainders,margins))

    # A separate modular sieve on the recurrence, then integer square roots.
    possible = bytearray([1])*start
    for modulus in (16, 9, 5, 7, 11, 13, 17, 19):
        squares = {x*x % modulus for x in range(modulus)}
        for a in range(modulus):
            if recurrence_q(p,a) % modulus not in squares:
                possible[a::modulus] = bytes(len(possible[a::modulus]))
    survivors = 0
    for s in range(2,start):
        if possible[s]:
            survivors += 1
            actual = recurrence_q(p,s)
            assert isqrt(actual)**2 != actual
    assert not row["square_inputs_at_or_above_two"]
    return {"prime": p, "large_range_from": start, "finite_inputs": start-2,
            "finite_exact_checks_after_independent_sieve": survivors}


if __name__ == "__main__":
    rows = json.loads(Path(sys.argv[1]).read_text())
    assert [row["prime"] for row in rows] == [13,17,29,37,41,53,61]
    print(json.dumps([check(row) for row in rows], indent=2))
