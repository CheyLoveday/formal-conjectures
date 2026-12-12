"""Exact cubic-character sieve for a bounded set of prime divisors of c."""

from argparse import ArgumentParser
from functools import cache
from itertools import count, product
from json import dumps
from math import isqrt
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "round2"))
from hilbert_units import F, Q, evaluate, q_test  # noqa: E402

REFERENCE = 646
REFERENCE_H = (REFERENCE + 2) // 4


def prime(p):
    return p >= 2 and all(p % d for d in range(2, isqrt(p) + 1))


def split(p):
    return p % 46 in (1, 45)


@cache
def roots(p):
    assert split(p)
    if p % 46 == 1:
        v = next(
            t
            for b in count(2)
            if (t := pow(b, (p - 1) // 46, p)) > 1
            and t != p - 1
            and pow(t, 23, p) == p - 1
        )
        pairs = [(pow(v, j, p), 0) for j in range(1, 22, 2)]
    else:
        nz = next(x for x in count(2) if pow(x, (p - 1) // 2, p) == p - 1)

        def mul(a, b):
            return (
                (a[0] * b[0] + nz * a[1] * b[1]) % p,
                (a[0] * b[1] + a[1] * b[0]) % p,
            )

        def extension_power(a, e):
            out = (1, 0)
            while e:
                if e & 1:
                    out = mul(out, a)
                a = mul(a, a)
                e //= 2
            return out

        v = next(
            t
            for b in count(1)
            if (t := extension_power((b, 1), (p * p - 1) // 46))[1]
            and extension_power(t, 23) == (p - 1, 0)
        )
        assert extension_power(v, p) == (v[0], -v[1] % p)
        pairs = [extension_power(v, j) for j in range(1, 22, 2)]
    if p % 46 == 1:
        values = sorted({(t + pow(t, -1, p)) % p for t, _ in pairs})
    else:
        values = sorted({2 * t % p for t, _ in pairs})
    assert len(values) == 11 and all(evaluate(F, x, p) == 0 for x in values)
    return values


def projected(p, orientation=0):
    rr = roots(p)
    rr2 = rr.copy()
    for _ in range(orientation):
        rr2 = [(2 - x * x) % p for x in rr2]
    assert sorted(rr2) == rr
    squares = bytearray(p)
    for x in range((p + 1) // 2):
        squares[x * x % p] = 1
    candidates = list(range(p))
    for a, g in zip(rr, rr2, strict=True):
        denominator = (REFERENCE - g) % p
        assert denominator
        # If y=a+denominator*s, then multiplication of (y-a) by the
        # denominator preserves the same square condition as division.
        candidates = [y for y in candidates if squares[(y - a) * denominator % p]]
    return set(candidates)


def h_support(p):
    if p in (2, 3):
        # Both occur in the exact point H=162, even though that point is unmarked.
        return True
    if p in (23, Q):
        return False
    if split(p):
        return all(
            pow((-2 - a) * (REFERENCE - a) % p, (p - 1) // 2, p) == 1 for a in roots(p)
        )
    return pow(-23 * Q % p, (p - 1) // 2, p) == 1


def character_table(p):
    exponent = (p - 1) // 3
    for base in count(2):
        gen = pow(base, exponent, p)
        if gen != 1:
            assert pow(gen, 3, p) == 1
            return {1: 0, gen: 1, gen * gen % p: 2}
    raise AssertionError("no cubic generator")


def sieve_rows(support, panel_limit):
    panel = [
        p for p in range(5, panel_limit + 1) if split(p) and p % 3 == 1 and prime(p)
    ]
    rows = []
    for p in panel + [Q]:
        values = projected(p) if p != Q else {REFERENCE}
        assert REFERENCE % p in values
        if (-2) % p in values:
            continue
        assert p not in support
        exponent = (p - 1) // 3
        chart = character_table(p)

        def chi(unit):
            return chart[pow(unit % p, exponent, p)]

        ref = chi(REFERENCE_H)
        assert ref == chi(6)
        mask = sorted({(chi((x + 2) * pow(4, -1, p)) - ref) % 3 for x in values})
        assert 0 in mask
        if len(mask) < 3:
            rows.append(
                {
                    "prime": p,
                    "allowed_abscissae_count": len(values),
                    "allowed_differences": mask,
                    "coefficients": [chi(r) for r in support],
                }
            )
    return rows, len(panel)


def null_space(rows, width):
    a = [r["coefficients"][:width] for r in rows if r["allowed_differences"] == [0]]
    pivots = []
    for j in range(width):
        r = len(pivots)
        pivot = next((k for k in range(r, len(a)) if a[k][j]), None)
        if pivot is None:
            continue
        a[r], a[pivot] = a[pivot], a[r]
        a[r] = [a[r][j] * x % 3 for x in a[r]]
        for k in range(len(a)):
            if k != r:
                scale = a[k][j]
                a[k] = [(x - scale * y) % 3 for x, y in zip(a[k], a[r], strict=True)]
        pivots.append(j)
    basis = []
    for j in range(width):
        if j in pivots:
            continue
        v = [0] * width
        v[j] = 1
        for r, i in enumerate(pivots):
            v[i] = -a[r][j] % 3
        basis.append(v)
    return pivots, basis


def pairings(a, b):
    return sum(x * y for x, y in zip(a, b, strict=True)) % 3


def coefficient(support, difference):
    exponents = [
        (d + (p in (2, 3))) % 3 for p, d in zip(support, difference, strict=True)
    ]
    return [(p, e) for p, e in zip(support, exponents, strict=True) if e]


def surviving(rows, support, dimension_limit):
    width = len(support)
    pivots, basis = null_space(rows, width)
    dim = len(basis)
    report = {
        "support": support,
        "rank_exact_equalities": len(pivots),
        "dimension_before_doubleton_tests": dim,
    }
    if dim > dimension_limit:
        return report
    matches = []
    double = [
        (
            [pairings(row["coefficients"][:width], v) for v in basis],
            set(row["allowed_differences"]),
        )
        for row in rows
        if len(row["allowed_differences"]) == 2
    ]
    for x in product(range(3), repeat=dim):
        if all(pairings(x, coeffs) in allowed for coeffs, allowed in double):
            delta_e = [
                sum(basis[i][j] * x[i] for i in range(dim)) % 3 for j in range(width)
            ]
            matches.append(coefficient(support, delta_e))
    report["tested_vectors_after_equalities"] = 3**dim
    report["survivors_after_doubleton_tests"] = matches
    return report


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument(
        "--size", action="store_true", help="print the short count summary"
    )
    options = parser.parse_args()
    q_test()
    assert 24 * 3**3 - 2 == REFERENCE
    assert REFERENCE_H == 6 * 3**3
    derivative = [index * value for index, value in enumerate(F) if index]
    assert evaluate(F, -2) == -23 and evaluate(derivative, -2, 23) == 0
    assert all(evaluate(F, value, 2) == 1 for value in (0, 1))
    active = list(range(11))
    orientation = []
    for p in (47, 137):
        active = [j for j in active if projected(p, j)]
        orientation.append(active)
    assert orientation == [[0, 4], [0]]
    limits = (100, 200, 300, 350, 388, 389)
    panel_limit = 60000
    all_ps = [p for p in range(2, max(limits) + 1) if prime(p)]
    support = [p for p in all_ps if h_support(p)]
    rows, panel_count = sieve_rows(support, panel_limit)
    outcomes = []
    for limit in limits:
        report = surviving(rows, [p for p in support if p <= limit], 12)
        outcomes.append({"support_bound": limit, **report})
    closing, boundary = outcomes[-2:]
    assert closing["survivors_after_doubleton_tests"] == [[(2, 1), (3, 1)]]
    assert len(boundary["survivors_after_doubleton_tests"]) == 3
    p_closed = closing["support"]
    _, basis = null_space(rows, len(p_closed))
    rejected = basis[0]
    failures = [
        r["prime"]
        for r in rows
        if pairings(rejected, r["coefficients"][: len(p_closed)])
        not in r["allowed_differences"]
    ]
    assert failures and coefficient(p_closed, rejected) != [(2, 1), (3, 1)]
    full = {
        "orientation": orientation,
        "sieve_depth": panel_limit,
        "split_cubic_test_count": panel_count,
        "locally_allowed_support_bound": max(limits),
        "locally_allowed_primes": support,
        "excluded_prime_supports": sorted(set(all_ps) - set(support)),
        "rows": rows,
        "outcomes": outcomes,
        "known_point": {
            "h": 3,
            "H": REFERENCE_H,
            "X": REFERENCE,
            "c": 6,
            "upper_depth_at_2": 1,
        },
        "adverse_coefficient_at_bound_388": {
            "prime_exponents": coefficient(p_closed, rejected),
            "exact_equalities_all_pass": True,
            "failed_two_class_test_primes": failures,
        },
    }
    if options.size:
        full = [
            {
                k: v
                for k, v in o.items()
                if k
                in (
                    "support_bound",
                    "rank_exact_equalities",
                    "dimension_before_doubleton_tests",
                    "tested_vectors_after_equalities",
                )
            }
            | {"survivors": len(o["survivors_after_doubleton_tests"])}
            for o in outcomes
        ]
    print(dumps(full, indent=2))


if __name__ == "__main__":
    main()
