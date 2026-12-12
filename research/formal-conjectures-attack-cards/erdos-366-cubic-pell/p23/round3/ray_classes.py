"""Exact relative densities for necessary ideal-class tests on prime degree-23 twists."""

from fractions import Fraction
from math import isqrt, prod
import json

DEGREE = 11
MASKS = 2**DEGREE
DENSITY_DENOMINATOR_AT_TWO = 2 ** (DEGREE - 1)
AUXILIARY_LIMIT = MASKS


def is_prime_small(n):
    return n >= 2 and all(n % i for i in range(2, isqrt(n) + 1))


def f(x):
    a, b = 1, x - 1
    for _ in range(2, 12):
        a, b = b, x * b - a
    return b


def rotate(mask):
    return ((mask << 1) & (MASKS - 1)) | (mask >> (DEGREE - 1))


def sign_masks(prime):
    roots = [r for r in range(prime) if f(r) % prime == 0]
    if len(roots) != DEGREE or prime % 46 not in (1, 45):
        raise ValueError("Prime must split in the real cyclotomic field")
    ordered = [roots[0]]
    # Use the very same generator sigma(alpha)=alpha^3-3alpha at every prime.
    for _ in range(DEGREE - 1):
        r = ordered[-1]
        ordered.append((r**3 - 3 * r) % prime)
    assert set(ordered) == set(roots)
    assert (ordered[-1] ** 3 - 3 * ordered[-1]) % prime == ordered[0]
    nonzero_squares = {i * i % prime for i in range(1, prime)}
    allowed = set()
    for x in range(prime):
        mask, free = 0, 0
        for j, r in enumerate(ordered):
            d = (x - r) % prime
            if d == 0:
                free = 1 << j
            elif d not in nonzero_squares:
                mask |= 1 << j
        allowed.add(mask)
        if free:
            allowed.add(mask | free)
    rotations = []
    rotated = allowed
    for _ in range(DEGREE):
        rotations.append(sum(1 << m for m in rotated))
        rotated = {rotate(m) for m in rotated}
    assert rotated == allowed and len(allowed) <= prime + DEGREE
    return rotations


def intersections(rotations):
    # A word has one bit per sign pattern. Subset bits index the 11 rotations.
    words = [(1 << MASKS) - 1]
    for word in rotations:
        words += [a & word for a in words]
    return [v.bit_count() for v in words]


def density(factors):
    numerator = sum(
        n if i.bit_count() % 2 == 1 else -n for i, n in enumerate(factors) if i
    )
    assert 0 < numerator <= factors[0]
    return Fraction(numerator, factors[0] * DENSITY_DENOMINATOR_AT_TWO)


def example():
    x = 646
    q = f(x)
    prime_factors = [2, 3, 5, 7, 13, 17, 19, 23, 43, 47, 647, 683, 2927, 19031, 2022767]
    assert all(is_prime_small(p) for p in prime_factors)
    assert prod(prime_factors) * 4 == q - 1
    a = 11
    assert pow(a, q - 1, q) == 1 and all(
        pow(a, (q - 1) // p, q) != 1 for p in prime_factors
    )
    assert q == 8163464078754032316632794368121 and q % 552 == 1
    assert x % 4 == 2 and (x - 2) % 23 == 0 and (x - 2) % 529 != 0
    return {
        "x": x,
        "S": x // 2,
        "L": (x - 2) // 4,
        "H": (x + 2) // 4,
        "prime_F": q,
        "order_certificate_base": a,
        "q_minus_one_factors": [[p, 3 if p == 2 else 1] for p in prime_factors],
    }


def compute():
    primes = [
        prime
        for prime in range(3, AUXILIARY_LIMIT + 1)
        if prime % 46 in (1, 45) and is_prime_small(prime)
    ]
    counts = [1] * MASKS
    counts_by_l = {}
    d3 = None
    for i, prime in enumerate(primes, 1):
        rotations = sign_masks(prime)
        c = intersections(rotations)
        assert c[0] == MASKS and all(c[1 << j] == c[1] for j in range(DEGREE))
        counts_by_l[prime] = c[1]
        counts = [n * v for n, v in zip(counts, c)]
        if i == 3:
            d3 = density(counts)
            assert primes[:3] == [47, 137, 139]
    result = density(counts)
    assert d3 is not None and 0 < result <= d3 < Fraction(17, 10**7)
    assert counts[0] == MASKS ** len(primes)
    bound = (result.denominator // result.numerator).bit_length() - 1
    assert result < Fraction(1, 1 << bound)
    return {
        "rational_prime_progression": "q = 1 mod 552",
        "necessary_condition": "D is a single prime, F(2S)=D*z^2, S>1 is odd, and 23 divides (S-1)/2",
        "unrestricted_prime_denominator_omitted": "densities below are relative to q = 1 mod 552",
        "dyadic_only": str(Fraction(1, DENSITY_DENOMINATOR_AT_TWO)),
        "first_three_split_primes": primes[:3],
        "dyadic_and_first_three": str(d3),
        "split_prime_upper_bound": AUXILIARY_LIMIT,
        "auxiliary_sign_mask_counts": counts_by_l,
        "auxiliary_prime_count": len(primes),
        "dyadic_and_all": str(result),
        "strict_upper_bound_power_two": -bound,
        "explicit_point_passing_every_listed_test": example(),
    }


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run with ordinary Python assertions")
    print(json.dumps(compute(), indent=2))
