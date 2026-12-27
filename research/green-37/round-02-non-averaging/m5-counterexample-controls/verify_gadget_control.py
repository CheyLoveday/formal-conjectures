#!/usr/bin/env python3
"""Exact arithmetic controls for gadget_tensor_control.md.

The constructions are checked with Fraction-valued supports and integer
multiplicities. These examples are controls, not substitutes for the proof.
"""
from __future__ import annotations

from collections import Counter
from fractions import Fraction
from itertools import product
import math

S = math.log(3)
DELTA = 2 * math.log(2) / 3
H0 = S - DELTA
BASE = [(Fraction(0), Fraction(-1)), (Fraction(-2), Fraction(1)), (Fraction(-2), Fraction(0))]


def project(point, slope):
    x, y = point
    return y if slope is None else x + slope * y


def entropy_from_multiplicities(counts):
    total = sum(counts)
    return -sum((v / total) * math.log(v / total) for v in counts)


def support_entropy(support, slope):
    return entropy_from_multiplicities(list(Counter(project(p, slope) for p in support).values()))


def transformed_pair(r, r_prime):
    a = r_prime - r
    assert a != 0
    return [(a * x - r * y, y) for x, y in BASE]


def check_base_and_pairs():
    assert len({project(p, None) for p in BASE}) == 3
    for slope in [Fraction(0), Fraction(1)]:
        counts = sorted(Counter(project(p, slope) for p in BASE).values())
        assert counts == [1, 2]
        assert abs(support_entropy(BASE, slope) - H0) < 1e-14
    # Every nonbad finite slope is injective on the original triangle.
    original = [(Fraction(0), Fraction(1)), (Fraction(1), Fraction(0)), (Fraction(1), Fraction(1))]
    for r in range(-5, 6):
        if r not in [0, 1]:
            assert len({project(p, Fraction(r)) for p in original}) == 3
    for r, r_prime in [(Fraction(0), Fraction(2)), (Fraction(-3, 2), Fraction(4, 5)), (Fraction(7), Fraction(-2))]:
        support = transformed_pair(r, r_prime)
        assert len(set(support)) == 3
        assert len({project(p, None) for p in support}) == 3
        assert abs(support_entropy(support, r) - H0) < 1e-14
        assert abs(support_entropy(support, r_prime) - H0) < 1e-14


def product_support(gadgets):
    return [tuple(point) for point in product(*gadgets)]


def product_projection(point, slope):
    return tuple(project(p, slope) for p in point)


def check_product(slopes):
    q = len(slopes)
    pairs = []
    for i in range(0, q, 2):
        if i + 1 < q:
            pairs.append((slopes[i], slopes[i + 1]))
        else:
            auxiliary = Fraction(1009)
            assert auxiliary != slopes[i]
            pairs.append((slopes[i], auxiliary))
    gadgets = [transformed_pair(*pair) for pair in pairs]
    support = product_support(gadgets)
    u = len(gadgets)
    assert len(support) == 3 ** u
    output_entropy = math.log(len(support))
    max_entropy = 0.0
    for slope in slopes:
        entropy = entropy_from_multiplicities(list(Counter(product_projection(p, slope) for p in support).values()))
        assert entropy <= u * S - DELTA + 1e-11
        max_entropy = max(max_entropy, entropy)
    ratio = output_entropy / max_entropy
    guaranteed = 1 / (1 - DELTA / (u * S))
    assert ratio >= guaranteed - 1e-12
    upper = 2.0
    if q > 2 * math.log(2) / math.log(3):
        upper = min(upper, 1 / (1 - 2 * math.log(2) / (q * math.log(3))))
        assert ratio <= upper + 1e-12
    print(f"q={q}, u={u}: exact-support ratio={ratio:.12f}, guaranteed>={guaranteed:.12f}, orbit_upper={upper:.12f}")


def main():
    check_base_and_pairs()
    print("base triangle and explicit two-slope transformations checked with exact rational supports")
    check_product([Fraction(0), Fraction(2)])
    check_product([Fraction(0), Fraction(1), Fraction(2)])
    check_product([Fraction(-3), Fraction(-1, 2), Fraction(2, 3), Fraction(5)])
    check_product([Fraction(i, 3) for i in range(6)])
    print(f"triangle constants: S={S:.15f}, delta={DELTA:.15f}, sharp_q3={S/H0:.15f}")


if __name__ == "__main__":
    main()
