#!/usr/bin/env python3
"""Read-only mathematical audit of m14's fixed-roster type-class certificate.

This checks source correspondence and the Cartesian-power consequence; it is
not a custody replay, a Sat(h) audit, or promotion of an SD upper bound.
"""
from collections import Counter
from fractions import Fraction as F
from math import comb
from pathlib import Path
import json
import sys

sys.set_int_max_str_digits(0)

ROOT = Path(__file__).resolve().parent
PATH = ROOT.parent / "m14" / "certificate.json"
DATA = json.loads(PATH.read_text(encoding="utf-8"))
ATOMS = [tuple(map(int, row)) for row in DATA["atoms_xy_count"]]
K = int(DATA["K"])


def validate_atoms(atoms):
    assert len(atoms) == 16
    assert sum(k for x, y, k in atoms) == K
    assert all(k > 0 for x, y, k in atoms)
    assert len({(x, y) for x, y, k in atoms}) == len(atoms)
    differences = [x - y for x, y, k in atoms]
    assert all(d != 0 for d in differences)
    assert len(set(differences)) == len(differences)


def multinomial_successive(counts):
    total = 0
    value = 1
    for count in counts:
        count = int(count)
        assert count >= 0
        total += count
        value *= comb(total, count)
    assert total == K
    return value


validate_atoms(ATOMS)
# Hostile direction-collision control must be rejected.
bad = list(ATOMS)
bad[1] = (bad[0][0], bad[0][1], bad[1][2])
try:
    validate_atoms(bad)
except AssertionError:
    pass
else:
    raise AssertionError("duplicate direction accepted")

N = multinomial_successive([k for x, y, k in ATOMS])
assert str(N) == DATA["N_decimal"]
assert N > 1

FORMS = [
    ("P_0", F(0), F(1), lambda x, y: x),
    ("P_1", F(1), F(1, 2), lambda x, y: x + y),
    ("P_2", F(2), F(1), lambda x, y: y),
    ("P_4/3", F(4, 3), F(1, 3), lambda x, y: x + 2 * y),
]
assert [str(t) for name, t, scale, fn in FORMS] == DATA["roster"]
cardinalities = []
for (name, t, scale, fn), recorded in zip(FORMS, DATA["projections"]):
    assert name == recorded["name"]
    assert str(t) == recorded["slope"]
    assert str(scale) == recorded["scale"]
    aggregate = Counter()
    for x, y, multiplicity in ATOMS:
        A = F(x)
        D = F(y - x, 2)
        assert A + t * D == scale * fn(x, y)
        aggregate[fn(x, y)] += multiplicity
    assert sum(aggregate.values()) == K
    assert {str(v): aggregate[v] for v in sorted(aggregate)} == recorded["aggregate_counts"]
    Nr = multinomial_successive(list(aggregate.values()))
    assert str(Nr) == recorded["cardinality_decimal"]
    cardinalities.append(Nr)

M = max(cardinalities)
assert str(M) == DATA["M_decimal"]
assert M > 1
# Exact accepted polarities; the reversed strict inequality is false.
assert pow(N, 100) > pow(M, 167)
assert not (pow(N, 100) < pow(M, 167))
assert pow(N, 3) > pow(M, 5)
for Nr in cardinalities:
    assert pow(N, 100) > pow(Nr, 167)
    assert pow(N, 3) > pow(Nr, 5)
margin = F(167, 100) - F(5, 3)
assert margin == F(1, 300)

print("read-only source:", PATH)
print("atoms/direction uniqueness and all four affine projection identities: PASS")
print("successive-binomial N and every projection cardinality: PASS")
print("N bits:", N.bit_length(), "M bits:", M.bit_length())
print("N^100 > M^167 and N^3 > M^5: PASS")
print("exact exponent margin 167/100 - 5/3 =", margin)
print("duplicate-direction and reversed-polarity hostile controls: PASS")
print("power consequence: for R={0,1,2,4/3}, SD(R,beta) is false for every beta<=167/100")
print("proof: G^k has N^k lines and maximum projection M^k; (N^100/M^167)^k is unbounded")
print("scope: fixed roster only; no other-roster SD bound, no Sat(h), no growing-height outer caps")
print("scope: no genuine sampled chain, legal middle support, full-J weights, or full-premise adversary")
print("ROUND-12 M14 MATHEMATICAL SCOPE AUDIT PASS")
