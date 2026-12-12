"""Independently check the finite cube-class certificate using necessary residue sets."""

import argparse
from itertools import product
import json
from math import isqrt
from pathlib import Path

REFERENCE = 646


def connector(x, p=None):
    a, b = 1, x - 1
    for _ in range(2, 12):
        a, b = b, x * b - a
        if p is not None:
            b %= p
    return b


def prime(p):
    return p >= 2 and all(p % n for n in range(2, isqrt(p) + 1))


def legendre(a, p):
    value = pow(a % p, (p - 1) // 2, p)
    return -1 if value == p - 1 else value


def all_halves(p, shift):
    roots = [x for x in range(p) if connector(x, p) == 0]
    assert len(roots) == 11
    denominators = []
    for root in roots:
        image = root
        for _ in range(shift):
            image = (2 - image * image) % p
        denominators.append(legendre(REFERENCE - image, p))
    assert all(denominators)
    signs = [0] * p
    for x in range(1, p):
        signs[x] = -1
    for x in range(1, (p + 1) // 2):
        signs[x * x % p] = 1
    inverse_four = pow(4, -1, p)
    return [
        (x + 2) * inverse_four % p
        for x in range(p)
        if all(
            signs[(x - r) % p] in (0, sign)
            for r, sign in zip(roots, denominators, strict=True)
        )
    ]


def possible_support(bound, q):
    allowed = [2, 3]
    for p in range(5, bound + 1):
        if p == 23 or p == q or not prime(p):
            continue
        if p % 46 in (1, 45):
            test = 0 in all_halves(p, 0)
        else:
            test = legendre(-23 * q, p) == 1
        if test:
            allowed.append(p)
    return allowed


def ordered_characters(p):
    test = 2
    while (omega := pow(test, (p - 1) // 3, p)) == 1:
        test += 1
    conjugate = omega**2 % p
    first, second = sorted((omega, conjugate))

    def chi(x):
        return {1: 0, first: 1, second: 2}[pow(x % p, (p - 1) // 3, p)]

    return chi


def dot(u, v):
    return sum(a * b for a, b in zip(u, v, strict=True)) % 3


def kernel_by_intersection(equations, width):
    basis = [tuple(int(i == j) for j in range(width)) for i in range(width)]
    for equation in equations:
        images = [dot(equation, vector) for vector in basis]
        pivot = next((i for i, c in enumerate(images) if c), None)
        if pivot is None:
            continue
        pivot_vector = basis.pop(pivot)
        inverse = images.pop(pivot)
        basis = [
            tuple(
                (x - c * inverse * y) % 3 for x, y in zip(v, pivot_vector, strict=True)
            )
            for v, c in zip(basis, images, strict=True)
        ]
    return basis


def check(path, bound):
    report = json.loads(path.read_bytes())
    q = connector(REFERENCE)
    assert q == 8163464078754032316632794368121
    orientations = set(range(11))
    orientation_receipt = []
    x_reference = 162
    for p in (47, 137):
        assert prime(p)
        orientations = {i for i in orientations if all_halves(p, i)}
        orientation_receipt.append(sorted(orientations))
    assert orientation_receipt == [[0, 4], [0]] == report["orientation"]

    (result,) = (r for r in report["outcomes"] if r["support_bound"] == bound)
    support = possible_support(bound, q)
    assert support == result["support"]
    width = len(support)
    constraints = []
    for row in report["rows"]:
        p = row["prime"]
        if p == q:
            halves = [x_reference]
        else:
            assert prime(p) and p % 46 in (1, 45) and p % 3 == 1
            halves = all_halves(p, 0)
        assert len(halves) == row["allowed_abscissae_count"]
        assert x_reference % p in halves and 0 not in halves
        chi = ordered_characters(p)
        values = {((chi(t) - chi(6)) % 3) for t in halves}
        assert 0 in values and len(values) in (1, 2)
        coefficients = tuple(chi(t) for t in support)
        reported_values = set(row["allowed_differences"])
        reported_coefficients = tuple(row["coefficients"][:width])
        assert (values, coefficients) == (reported_values, reported_coefficients) or (
            {2 * v % 3 for v in values},
            tuple(2 * c % 3 for c in coefficients),
        ) == (reported_values, reported_coefficients)
        constraints.append((coefficients, values))

    basis = kernel_by_intersection(
        [c for c, allowed in constraints if allowed == {0}], width
    )
    reduced = [
        (tuple(dot(c, v) for v in basis), allowed)
        for c, allowed in constraints
        if len(allowed) == 2
    ]
    left = [
        weights
        for weights in product(range(3), repeat=len(basis))
        if all(dot(weights, c) in allowed for c, allowed in reduced)
    ]
    assert len(basis) == result["dimension_before_doubleton_tests"]
    assert width - len(basis) == result["rank_exact_equalities"]
    assert 3 ** len(basis) == result["tested_vectors_after_equalities"]
    recovered = []
    for weights in left:
        vector = [
            sum(w * v[j] for w, v in zip(weights, basis, strict=True))
            for j in range(width)
        ]
        exponents = [
            (e + int(p in (2, 3))) % 3 for p, e in zip(support, vector, strict=True)
        ]
        recovered.append([(p, e) for p, e in zip(support, exponents, strict=True) if e])
    reported = [
        tuple(map(tuple, row)) for row in result["survivors_after_doubleton_tests"]
    ]
    assert set(map(tuple, recovered)) == set(reported)
    if bound == 388:
        assert recovered == [[(2, 1), (3, 1)]]
    if bound == 389:
        assert len(recovered) == 3 and [(2, 1), (3, 1)] in recovered
    assert basis
    adverse = next(
        (c for c, allowed in constraints if dot(c, basis[0]) not in allowed), None
    )
    assert adverse is not None
    return {
        "inclusive_support_bound": bound,
        "supporting_primes_after_local_check": support,
        "verified_rows": len(constraints),
        "nullity": len(basis),
        "joint_vectors": 3 ** len(basis),
        "allowed_prime_exponent_vectors": sorted(reported),
        "nonzero_equality_control_rejected_by_two_choice_test": True,
    }


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("bound", type=int)
    parser.add_argument(
        "--certificate",
        type=Path,
        default=Path(__file__).with_name("cubic-support.json"),
    )
    options = parser.parse_args()
    if not __debug__:
        parser.error("Enable Python assertions")
    print(json.dumps(check(options.certificate, options.bound), indent=2))
