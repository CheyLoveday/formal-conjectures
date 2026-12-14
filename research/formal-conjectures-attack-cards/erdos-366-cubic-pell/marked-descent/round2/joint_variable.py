#!/usr/bin/env python3
"""Check principal generators and intersect compatible unit exponents."""

import json
import sys
from itertools import product
from math import gcd
from pathlib import Path

UNIT = (1, -6, 3)
EXPS = (0, 1, 2)


def factor(n):
    out = []
    p = 2
    while p * p <= n:
        e = 0
        while n % p == 0:
            n //= p
            e += 1
        if e:
            out.append((p, e))
        p += 1
    if n > 1:
        out.append((n, 1))
    return out


def valid_c(c):
    return (
        gcd(c, 138) == 1
        and c % 9 in (4, 5)
        and all(
            e <= 2 and (p % 3 != 1 or pow(6, (p - 1) // 3, p) == 1)
            for p, e in factor(c)
        )
    )


def mul(x, y, p, r):
    """Multiply in F_p[a]/(a² + r a + r²)."""
    a, b = x
    c, d = y
    return ((a * c - r * r * b * d) % p, (a * d + b * c - r * b * d) % p)


def fpower(value, e, p, r):
    acc = (1, 0)
    while e:
        if e % 2:
            acc = mul(acc, value, p, r)
        value = mul(value, value, p, r)
        e //= 2
    return acc


def quadratic_value(coefficients, p, r):
    a, b, c = coefficients
    return ((a - r * r * c) % p, (b - r * c) % p)


def scalar_value(coefficients, p, r):
    a, b, c = coefficients
    return (a + b * r + c * r * r) % p


def label(coords):
    a, b, c = coords
    assert a % 3
    x = a * b % 3
    y = a * c % 3
    image = fpower(quadratic_value(coords, 23, 8), 176, 23, 8)
    generator = (0, 3)
    assert fpower(generator, 3, 23, 8) == (1, 0)
    assert image != (0, 0)
    return (
        x,
        (y + x * x) % 3,
        [fpower(generator, j, 23, 8) for j in EXPS].index(image),
    )


def read_generators(path, candidates):
    rows = [json.loads(line) for line in Path(path).read_bytes().splitlines()]
    assert rows[0] == ["field", -972, 1, list(UNIT)]
    assert label(UNIT) == (0, 0, 0)
    assert label((-1, 3, 0))[-1] == 1
    expected = {23, *(p for c in candidates for p, _ in factor(c))}
    nodes = {}
    for kind, *args in rows:
        if kind != "prime":
            continue
        p, table = args
        assert p in expected and p not in nodes and factor(p) == [(p, 1)]
        roots = [r for r in range(1, p) if pow(r, 3, p) == 6 % p]
        assert roots == [row[0] for row in table]
        for r, coords, tag in table:
            a, b, c = coords
            norm = a**3 + 6 * b**3 + 36 * c**3 - 18 * a * b * c
            assert abs(norm) == p and scalar_value(coords, p, r) == 0
            assert tuple(tag) == label(coords)
        nodes[p] = table
    assert set(nodes) == expected
    assert len(nodes[23]) == 1 and nodes[23][0][0] == 8
    return nodes, rows


def unramified_test(p, r, coeff, all_roots):
    """Compare alpha against delta times a common unit and a cube."""
    h = pow(r, -1, p)
    if len(all_roots) == 1:
        # Only the quadratic prime complements the chosen linear prime.
        exp = (p * p - 1) // 3
        a = fpower(quadratic_value((-1, h, 0), p, r), exp, p, r)
        u = fpower(quadratic_value(UNIT, p, r), exp, p, r)
        g = (1, 0)
        for coords, e in coeff:
            u0 = quadratic_value(coords, p, r)
            assert u0 != (0, 0)
            g = mul(g, fpower(u0, e, p, r), p, r)
        g = fpower(g, exp, p, r)
        return {j for j in EXPS if mul(g, fpower(u, j, p, r), p, r) == a}
    # Each of the other two degree-one primes imposes an independent test.
    assert len(all_roots) == 3
    admissible = set(EXPS)
    exp = (p - 1) // 3
    for s in all_roots:
        if s == r:
            continue
        a = pow((h * s - 1) % p, exp, p)
        u = pow(scalar_value(UNIT, p, s), exp, p)
        g = 1
        for coords, e in coeff:
            u0 = scalar_value(coords, p, s)
            assert u0
            g = g * pow(u0, e, p) % p
        g = pow(g, exp, p)
        admissible.intersection_update(j for j in EXPS if g * pow(u, j, p) % p == a)
    return admissible


def polynomial_multiply(x, y, p):
    """Independent global evaluation basis. Multiply using a³=6."""
    coeffs = [0] * 3
    for i, a in enumerate(x):
        for j, b in enumerate(y):
            power = i + j
            coeffs[power % 3] += a * b * (6 if power >= 3 else 1)
    return tuple(k % p for k in coeffs)


def quotient_cubic(product_coords, alpha, p, r, s=None):
    """Independent test by cubing residue-field elements in small controls."""
    if s is None:
        delta = quadratic_value(product_coords, p, r)
        numerator = quadratic_value(alpha, p, r)
        values = ((i, j) for i in range(p) for j in range(p))
        return any(mul(delta, fpower(y, 3, p, r), p, r) == numerator for y in values)
    delta = scalar_value(product_coords, p, s)
    numerator = scalar_value(alpha, p, s)
    return any(delta * (y**3) % p == numerator for y in range(p))


def exact_control(p, r, coeff, all_roots):
    alpha = (-1, pow(r, -1, p), 0)
    base = (1, 0, 0)
    for coords, exponent in coeff:
        for _ in range(exponent):
            base = polynomial_multiply(base, coords, p)
    found = set()
    for j in EXPS:
        if j:
            base = polynomial_multiply(base, UNIT, p)
        if len(all_roots) == 1:
            match = quotient_cubic(base, alpha, p, r)
        else:
            match = all(
                quotient_cubic(base, alpha, p, r, s) for s in all_roots if s != r
            )
        if match:
            found.add(j)
    return found


def main(path):
    cs = [c for c in range(1, 10001) if valid_c(c)]
    data, rows = read_generators(path, cs)
    target = (0, 0, 1)
    expected_rows = {}
    sub = []
    survivors, failures, controls = [], [], []
    min_common_conflict = None
    for c in cs:
        fs = factor(c)
        passed_earlier = []
        possibilities = set()
        for choices in product(*(data[p] for p, _ in fs)):
            tag = tuple(
                (
                    data[23][0][2][i]
                    + sum(
                        2 * e * q[2][i] for (_, e), q in zip(fs, choices, strict=True)
                    )
                )
                % 3
                for i in range(3)
            )
            possibilities.add(tag)
            if tag == target:
                passed_earlier.append(choices)
        expected_rows[c] = sorted(possibilities)
        if not passed_earlier:
            continue
        sub.append(c)
        surviving_orientations = []
        for choices in passed_earlier:
            coeff = [
                (data[23][0][1], 1),
                *((entry[1], 2 * e) for (_, e), entry in zip(fs, choices, strict=True)),
            ]
            sets = []
            for (p, _), entry in zip(fs, choices, strict=True):
                roots = [r for r, _, _ in data[p]]
                allowed = unramified_test(p, entry[0], coeff, roots)
                if p <= 59:
                    assert allowed == exact_control(p, entry[0], coeff, roots)
                    controls.append([c, p, entry[0], sorted(allowed)])
                sets.append((p, entry[0], sorted(allowed)))
            common = set(EXPS)
            for _, _, exps in sets:
                common.intersection_update(exps)
            if min_common_conflict is None and not common and all(x[2] for x in sets):
                min_common_conflict = [c, sets]
            if common:
                surviving_orientations.append(
                    [
                        [
                            (p, entry[0])
                            for (p, _), entry in zip(fs, choices, strict=True)
                        ],
                        sorted(common),
                    ]
                )
        if surviving_orientations:
            survivors.append([c, surviving_orientations])
        else:
            failures.append(c)
    earlier_rows = [(row[1], row[2]) for row in rows if row[0] == "coefficient"]
    assert earlier_rows == [(c, [list(el) for el in expected_rows[c]]) for c in cs]
    assert rows[-1][4] == sub and len(cs) == 565 and len(sub) == 116
    result = {
        "coefficient_count": len(cs),
        "pass_3_and_quadratic_at_23": len(sub),
        "pass_all": len(survivors),
        "failed_varying_prime_test": len(failures),
        "smallest_new_failure": min(failures),
        "first_orientation_disagreement_on_common_unit_power": min_common_conflict,
        "surviving_orientations_and_unit_powers": survivors,
        "varying_prime_failures": failures,
        "direct_cube_enumeration_controls_at_primes_up_to_59": controls,
    }
    print(json.dumps(result, indent=2))


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Keep assertions enabled")
    main(sys.argv[1])
