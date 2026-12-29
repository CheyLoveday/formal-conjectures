#!/usr/bin/env python3
"""Independent replay using iterative binomials, not certificate.py code."""
import json
import math
import sys
from fractions import Fraction
from pathlib import Path

sys.set_int_max_str_digits(0)
ROOT = Path(__file__).resolve().parent
DATA = json.loads((ROOT / "certificate.json").read_text(encoding="utf-8"))


def multinomial_iterative(counts):
    """Return n!/prod(k_i!) by successive binomial coefficients."""
    total = 0
    value = 1
    for count in counts:
        count = int(count)
        if count == 0:
            continue
        total += count
        value *= math.comb(total, count)
    return value


atoms = DATA["atoms_xy_count"]
K = DATA["K"]
assert sum(k for x, y, k in atoms) == K
assert all(x != y for x, y, k in atoms)
assert len({x - y for x, y, k in atoms}) == len(atoms)
N = multinomial_iterative([k for x, y, k in atoms])
assert str(N) == DATA["N_decimal"]

forms = [
    ("P_0", lambda x, y: x),
    ("P_1", lambda x, y: x + y),
    ("P_2", lambda x, y: y),
    ("P_4/3", lambda x, y: x + 2 * y),
]
projection_values = []
for (name, F), recorded in zip(forms, DATA["projections"]):
    assert name == recorded["name"]
    aggregate = {}
    for x, y, k in atoms:
        value = F(x, y)
        aggregate[value] = aggregate.get(value, 0) + k
    assert {str(v): aggregate[v] for v in sorted(aggregate)} == recorded["aggregate_counts"]
    Nr = multinomial_iterative(list(aggregate.values()))
    assert str(Nr) == recorded["cardinality_decimal"]
    projection_values.append(Nr)

M = max(projection_values)
assert str(M) == DATA["M_decimal"]
assert pow(N, 100) > pow(M, 167)
assert pow(N, 3) > pow(M, 5)
for Nr in projection_values:
    assert pow(N, 100) > pow(Nr, 167)
    assert pow(N, 3) > pow(Nr, 5)

# Check the affine roster invariance on a small explicit line family.
lines = [(2, 1), (-1, 3), (4, -2)]
A_affine, B_affine = 3, -2
phi = lambda t: A_affine * t + B_affine
transformed = [(A_affine * a - B_affine * d, d) for a, d in lines]
assert len({d for a, d in transformed}) == len(lines)
for t in [Fraction(0), Fraction(1), Fraction(2), Fraction(4, 3)]:
    original_values = {a + t * d for a, d in lines}
    transformed_values = {a + phi(t) * d for a, d in transformed}
    assert transformed_values == {A_affine * v for v in original_values}

print("iterative-binomial cardinalities: PASS")
print("N^100 > M^167 and N^3 > M^5: PASS")
print("all four separate projection inequalities: PASS")
print("affine roster/profile invariance control: PASS")
print("INDEPENDENT EXACT REPLAY PASS")
