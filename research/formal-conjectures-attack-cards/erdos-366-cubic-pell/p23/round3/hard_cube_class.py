"""Recover admissible upper cube classes for the represented large prime twist."""

import json
from math import isqrt
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "round2"))
from rank_certificate import F

REFERENCE_X = 646
Q = 8163464078754032316632794368121
PLACES = (47, 137, 139, 229, 277)


def evaluate(coefficients, x):
    value = 0
    for c in reversed(coefficients):
        value = value * x + c
    return value


def local_rows(prime):
    assert all(prime % d for d in range(2, isqrt(prime) + 1))
    roots = {r for r in range(prime) if evaluate(F, r) % prime == 0}
    orbit = [min(roots)]
    for _ in range(10):
        orbit.append((2 - orbit[-1] ** 2) % prime)
    assert (
        set(orbit) == roots
        and len(roots) == 11
        and (2 - orbit[-1] ** 2) % prime == orbit[0]
    )
    squares = {y * y % prime for y in range(prime)}
    rows = []
    for shift in range(11):
        # Embedding alpha -> orbit[j] evaluates sigma^shift(alpha) at orbit[j+shift].
        denominators = [
            (REFERENCE_X - orbit[(j + shift) % 11]) % prime for j in range(11)
        ]
        assert all(denominators)
        rows.append(
            [
                x
                for x in range(prime)
                if all(
                    (x - r) * u % prime in squares for r, u in zip(orbit, denominators)
                )
            ]
        )
    return rows


def compute():
    assert evaluate(F, REFERENCE_X) == Q
    places = {p: local_rows(p) for p in PLACES}
    orientations = set(range(11))
    reductions = []
    for p in PLACES[:2]:
        orientations &= {j for j in orientations if places[p][j]}
        reductions.append({"prime": p, "surviving_indices": sorted(orientations)})
    assert orientations == {0}
    tests = []
    coefficients = {d for d in range(1, 24) if d % 8}
    # The only prime cubes not exceeding 23 are powers of 2 starting at 8.
    for p in PLACES:
        xs = places[p][0]
        cubes = {pow(h, 3, p) for h in range(p)}
        assert (REFERENCE_X % p) in xs
        coefficients &= {
            c
            for c in coefficients
            if any((x + 2) * pow(4 * c, -1, p) % p in cubes for x in xs)
        }
        tests.append(
            {
                "prime": p,
                "allowed_X_for_index_zero": xs,
                "remaining_coefficients_through_23": sorted(coefficients),
            }
        )
    assert coefficients == {6}
    return {
        "fixed_prime": Q,
        "forcing_the_orientation": reductions,
        "upper_half_class_tests": tests,
        "surviving_cube_free_coefficients_through_23": sorted(coefficients),
        "control": {"X": 646, "H": 162, "c": 6, "h": 3},
    }


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Enable Python assertions")
    print(json.dumps(compute(), indent=2))
