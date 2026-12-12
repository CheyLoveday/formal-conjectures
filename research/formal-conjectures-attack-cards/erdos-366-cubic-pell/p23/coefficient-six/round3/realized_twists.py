"""Reuse the certified units on an exact sample of other prime kernels."""

from itertools import count
from json import dumps
from math import isqrt
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent / "round2"))
from hilbert_units import F, UNITS, evaluate, fingerprint, lmul, norm, trace2  # noqa: E402
from uniform_unit_signs import bit, unit_at  # noqa: E402

THIRD_UNIT = (
    (-64, 145, 2158, 2461, -5017, -4639, 4803, 2457, -1964, -375, 267),
    (100, -590, -1481, 2965, 2378, -4183, -827, 2038, -132, -300, 57),
    (141, -898, -1715, 5267, 1717, -7886, 1013, 3963, -1215, -594, 229),
)
FOURTH_UNIT = (
    (36, -503, -466, 3367, 422, -4856, 494, 2439, -543, -393, 118),
    (-109, 654, 1431, -3835, -2299, 5838, 523, -3083, 424, 515, -134),
    (90, -466, -909, 3080, 1155, -4574, 74, 2356, -454, -387, 113),
)


def split_primes(bound):
    return [
        p
        for p in range(47, bound + 1, 2)
        if p % 46 in (1, 45) and all(p % d for d in range(2, isqrt(p) + 1))
    ]


def cover_menu(p, shift, x0):
    roots = [r for r in range(p) if evaluate(F, r, p) == 0]
    assert len(roots) == 11
    residues = {a * a % p for a in range((p + 1) // 2)}
    remaining = set(range(p))
    for r in roots:
        image = r
        for _ in range(shift):
            image = (2 - image**2) % p
        value = (x0 - image) % p
        assert value
        remaining = {x for x in remaining if ((x - r) * value) % p in residues}
    return remaining


def absolute_dyadic_bit(unit, h):
    element = ((6 * h,) + (0,) * 10, (-1,) + (0,) * 10, (0,) * 11)
    return trace2(lmul(fingerprint(element), fingerprint(unit), 2)[0])


def unit_signs(unit, p, alpha, roots):
    return [
        bit(unit_at(unit, alpha, gamma, gamma * gamma * pow(3, -1, p) % p, p), p)
        for gamma in roots
    ]


def check_seed(h0, q, units):
    x0 = 24 * h0**3 - 2
    assert evaluate(F, x0) == q and q % 3 == 1
    orientations = list(range(11))
    history = []
    for p in split_primes(2000):
        orientations = [j for j in orientations if cover_menu(p, j, x0)]
        assert 0 in orientations
        history.append((p, orientations))
        if orientations == [0]:
            break
    assert orientations == [0]
    w = next(v for a in count(2) if (v := pow(a, (q - 1) // 3, q)) != 1)
    assert pow(w, 3, q) == 1
    g = 6 * h0
    roots = [g * pow(w, i, q) % q for i in range(3)]
    assert all(pow(a, 3, q) == 9 * (2 + x0) % q for a in roots)
    rows = [unit_signs(unit, q, x0, roots) for unit in units]
    assert [r[0] for r in rows] == [h0 % 2, h0 % 2, 0, 0]
    remaining = [i for i in range(3) if all(row[i] == 0 for row in rows[:2])]
    history_by_units = [remaining]
    for row in rows[2:]:
        remaining = [i for i in remaining if row[i] == 0]
        history_by_units.append(remaining)
    assert h0 % 2 or 0 in remaining
    return {
        "reference_h": h0,
        "reference_X": x0,
        "prime_kernel": q,
        "orientation_tests": history,
        "cubic_root_residues": roots,
        "unit_sign_bits": rows,
        "roots_for_even_h_by_number_of_units": dict(
            zip((2, 3, 4), history_by_units, strict=True)
        ),
    }


def compute():
    units = (*UNITS, THIRD_UNIT, FOURTH_UNIT)
    assert [norm(u) for u in units] == [1, 1, 1, 1]
    wrong_coefficient = (*THIRD_UNIT[2][:9], 594, THIRD_UNIT[2][10])
    assert norm((*THIRD_UNIT[:2], wrong_coefficient)) not in (1, -1)
    dyadic = [[absolute_dyadic_bit(u, h) for u in units] for h in (2, 1)]
    assert dyadic == [[0, 0, 0, 0], [1, 1, 0, 0]]
    prime_values = [
        tuple(map(int, line.split()))
        for line in (HERE / "realized-primes.tsv").read_text().splitlines()
    ]
    assert len(prime_values) == 24
    check = [check_seed(h, q, units) for h, q in prime_values]
    closed = {
        n: [
            r["reference_h"]
            for r in check
            if not r["roots_for_even_h_by_number_of_units"][n]
        ]
        for n in (2, 3, 4)
    }
    assert closed[4] == [h for h, q in prime_values if h % 2] and len(closed[4]) == 13
    added = {n: sorted(set(closed[n]) - set(closed[n - 1])) for n in (3, 4)}
    assert added == {3: [79], 4: [409, 855]}
    return {
        "reference_h_range": [1, 1000],
        "exact_prime_kernels_in_reference_panel": len(check),
        "closed_reference_h_by_number_of_units": closed,
        "additional_closures": added,
        "unit_norms": [1, 1, 1, 1],
        "unit_dyadic_bits_even_then_odd": dyadic,
        "changed_unit_coefficient_rejected": True,
        "twists": check,
    }


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Enable Python assertions")
    print(dumps(compute(), indent=2))
