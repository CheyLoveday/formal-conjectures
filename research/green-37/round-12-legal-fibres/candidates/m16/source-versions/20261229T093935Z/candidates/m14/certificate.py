#!/usr/bin/env python3
"""Exact four-slope SD obstruction certificate; Python stdlib only.

Default: recompute and verify certificate.json beside this file.
--write: atomically regenerate certificate.json after all checks pass.

The proof of the asymptotic statement is in FOUR_SLOPE_OBSTRUCTION.md.
No floating-point calculation is used in any accepted inequality.
"""
from __future__ import annotations

import hashlib
import itertools
import json
import math
import sys
from collections import Counter
from fractions import Fraction
from pathlib import Path

sys.set_int_max_str_digits(0)

ROOT = Path(__file__).resolve().parent
JSON_PATH = ROOT / "certificate.json"
K = 20000
EXP_NUM = 167
EXP_DEN = 100

# (x, y, multiplicity), after deleting every zero-difference atom.
ATOMS = [
    (5, 4, 5),
    (7, 2, 240),
    (7, 3, 3227),
    (7, 4, 171),
    (7, 5, 140),
    (9, 1, 4986),
    (9, 2, 898),
    (9, 3, 4908),
    (11, 0, 265),
    (11, 1, 4058),
    (11, 2, 334),
    (13, -1, 263),
    (13, 0, 78),
    (13, 1, 413),
    (15, -1, 13),
    (15, 0, 1),
]

# name, frozen slope t, unscaled coordinate form F, scale lambda with
# P_t(A,D) = lambda F(X,Y), where A=X and D=(Y-X)/2.
FORMS = [
    ("P_0", Fraction(0), "X", Fraction(1), lambda x, y: x),
    ("P_1", Fraction(1), "X+Y", Fraction(1, 2), lambda x, y: x + y),
    ("P_2", Fraction(2), "Y", Fraction(1), lambda x, y: y),
    ("P_4/3", Fraction(4, 3), "X+2Y", Fraction(1, 3), lambda x, y: x + 2 * y),
]

EXPECTED_HASHES = {
    "N": "d0597292efb126293e1ecde991bcfc50ca26c1ba289e75bcfe4383a6be1fa2de",
    "P_0": "eea4300faa756092b9f554a0c08e1edec0f3778d4fced5178881412c672589bb",
    "P_1": "ea066450f1e07802a8773220f552c7fb774853cf782d7a4b31e0b57c0817a6e4",
    "P_2": "5a23213bb2906c1d22edea6ab9890e1a9d50882dc4e1ff601574664744a8089a",
    "P_4/3": "4add5dec1aa9fa670abe30f20d4ead7f4a7b0ed02487c9ba4ba6c61becad0624",
}


def sha_decimal(n: int) -> str:
    return hashlib.sha256(str(n).encode("ascii")).hexdigest()


def validate_atoms(atoms) -> None:
    assert len(atoms) == 16
    assert sum(k for x, y, k in atoms) == K
    assert all(k > 0 for x, y, k in atoms)
    points = [(x, y) for x, y, k in atoms]
    assert len(set(points)) == len(points)
    differences = [x - y for x, y in points]
    assert all(d != 0 for d in differences), "zero direction"
    assert len(set(differences)) == len(differences), "direction collision"
    for x, y, k in atoms:
        A = Fraction(x)
        D = Fraction(y - x, 2)
        for name, t, form, scale, F in FORMS:
            actual = A + t * D
            expected = scale * F(x, y)
            assert actual == expected, (name, x, y, actual, expected)


def multinomial(factorial_K: int, counts) -> int:
    denominator = math.prod(math.factorial(int(c)) for c in counts if c)
    assert factorial_K % denominator == 0
    return factorial_K // denominator


def build_certificate() -> dict:
    validate_atoms(ATOMS)
    factorial_K = math.factorial(K)
    N = multinomial(factorial_K, [k for x, y, k in ATOMS])
    assert sha_decimal(N) == EXPECTED_HASHES["N"]

    projections = []
    cardinalities = []
    for name, t, form, scale, F in FORMS:
        aggregate = Counter()
        for x, y, k in ATOMS:
            aggregate[F(x, y)] += k
        assert sum(aggregate.values()) == K
        Nr = multinomial(factorial_K, list(aggregate.values()))
        assert sha_decimal(Nr) == EXPECTED_HASHES[name]
        cardinalities.append(Nr)
        projections.append({
            "name": name,
            "slope": str(t),
            "unscaled_form": form,
            "scale": str(scale),
            "aggregate_counts": {str(v): aggregate[v] for v in sorted(aggregate)},
            "cardinality_decimal": str(Nr),
            "cardinality_sha256": sha_decimal(Nr),
            "bits": Nr.bit_length(),
        })

    M = max(cardinalities)
    assert M > 1
    # These are the accepted inequalities, in the polarity that refutes SD.
    left_167 = pow(N, EXP_DEN)
    left_5_3 = pow(N, 3)
    power_checks = []
    for name, Nr in zip((f[0] for f in FORMS), cardinalities):
        check_167 = left_167 > pow(Nr, EXP_NUM)
        check_5_3 = left_5_3 > pow(Nr, 5)
        assert check_167 and check_5_3, name
        power_checks.append({"projection": name, "N^100>N_r^167": check_167,
                             "N^3>N_r^5": check_5_3})
    assert left_167 > pow(M, EXP_NUM)
    assert not (left_167 < pow(M, EXP_NUM)), "reversed polarity control"

    return {
        "schema": "green37-round12-m14-four-slope-v1",
        "K": K,
        "atoms_xy_count": [[x, y, k] for x, y, k in ATOMS],
        "roster": [str(f[1]) for f in FORMS],
        "direction_convention": "A=X, D=(Y-X)/2; P_t=A+tD",
        "N_decimal": str(N),
        "N_sha256": sha_decimal(N),
        "N_bits": N.bit_length(),
        "M_projection": FORMS[cardinalities.index(M)][0],
        "M_decimal": str(M),
        "exponent_certificate": {"numerator": EXP_NUM, "denominator": EXP_DEN,
                                  "statement": "N^100 > N_r^167 for every roster projection"},
        "power_checks": power_checks,
        "projections": projections,
    }


def toy_type_class_and_power_control() -> None:
    # Six explicitly enumerated sequences exercise the type-class image,
    # nonzero direction uniqueness, fractional roster identities and powers.
    atoms = [(0, 1), (1, 0), (2, 0)]
    assert len({x - y for x, y in atoms}) == 3
    assert all(x != y for x, y in atoms)
    sequences = list(itertools.permutations(range(3)))
    lines = []
    for seq in sequences:
        X = tuple(atoms[i][0] for i in seq)
        Y = tuple(atoms[i][1] for i in seq)
        A = X
        D = tuple(Fraction(y - x, 2) for x, y in zip(X, Y))
        lines.append((A, D))
    assert len(lines) == math.factorial(3) == 6
    assert len({D for A, D in lines}) == 6
    assert all(all(d != 0 for d in D) for A, D in lines)

    base_projection_sizes = []
    for name, t, form, scale, F in FORMS:
        actual = {tuple(A[j] + t * D[j] for j in range(3)) for A, D in lines}
        expected = {tuple(scale * F(atoms[i][0], atoms[i][1]) for i in seq)
                    for seq in sequences}
        assert actual == expected, name
        aggregate = Counter(F(x, y) for x, y in atoms)
        expected_size = multinomial(math.factorial(3), list(aggregate.values()))
        assert len(actual) == expected_size, name
        base_projection_sizes.append(len(actual))

    square = [((A1 + A2), (D1 + D2)) for A1, D1 in lines for A2, D2 in lines]
    assert len(square) == 36
    assert len({D for A, D in square}) == 36
    for (_, t, _, _, _), base_size in zip(FORMS, base_projection_sizes):
        values = {tuple(A1[j] + t * D1[j] for j in range(3)) +
                  tuple(A2[j] + t * D2[j] for j in range(3))
                  for (A1, D1), (A2, D2) in
                  ((line1, line2) for line1 in lines for line2 in lines)}
        assert len(values) == base_size ** 2


def hostile_controls() -> None:
    bad_duplicate = list(ATOMS)
    # Distinct point (6,2), duplicating the retained difference 4 of (7,3).
    bad_duplicate[1] = (6, 2, bad_duplicate[1][2])
    try:
        validate_atoms(bad_duplicate)
    except AssertionError:
        pass
    else:
        raise AssertionError("duplicate-direction control was not rejected")

    bad_count = list(ATOMS)
    bad_count[0] = (5, 4, 6)
    try:
        validate_atoms(bad_count)
    except AssertionError:
        pass
    else:
        raise AssertionError("bad-count control was not rejected")

    # The opposite sign does not satisfy the frozen P_2=Y identity.
    x, y, _ = ATOMS[0]
    wrong_D = Fraction(x - y, 2)
    assert Fraction(x) + 2 * wrong_D != y


def main() -> None:
    toy_type_class_and_power_control()
    hostile_controls()
    computed = build_certificate()
    mode = sys.argv[1] if len(sys.argv) > 1 else "--verify"
    if mode == "--write":
        payload = json.dumps(computed, indent=2, sort_keys=True) + "\n"
        temporary = ROOT / ".certificate.json.tmp"
        temporary.write_text(payload, encoding="utf-8")
        temporary.replace(JSON_PATH)
        print("wrote", JSON_PATH)
    elif mode == "--verify":
        recorded = json.loads(JSON_PATH.read_text(encoding="utf-8"))
        assert recorded == computed, "certificate.json differs from exact recomputation"
        print("certificate.json exact recomputation: PASS")
    else:
        raise SystemExit("usage: python3 certificate.py [--verify|--write]")

    print("K", K, "atoms", len(ATOMS), "N bits", computed["N_bits"])
    print("N sha256", computed["N_sha256"])
    for projection in computed["projections"]:
        print(projection["name"], "bits", projection["bits"],
              "sha256", projection["cardinality_sha256"])
    print("maximum projection", computed["M_projection"])
    print("N^100 > every N_r^167: PASS")
    print("N^3 > every N_r^5: PASS")
    print("toy type-class/roster/Cartesian-power controls: PASS")
    print("duplicate-direction/bad-count/sign/polarity controls: PASS")
    print("certificate.json sha256", hashlib.sha256(JSON_PATH.read_bytes()).hexdigest())
    print("ALL EXACT FOUR-SLOPE CHECKS PASS")


if __name__ == "__main__":
    main()
