"""Check coverage of the local filtering and the inverses in the monic receipt."""

import argparse
import json
from math import gcd, isqrt
from pathlib import Path

MODULI = (9, 7, 13, 19, 31, 37, 43, 61, 67, 73, 23)


def factors(bound):
    least = list(range(bound + 1))
    for p in range(2, isqrt(bound) + 1):
        if least[p] == p:
            for n in range(p * p, bound + 1, p):
                if least[n] == n:
                    least[n] = p
    rows = [None, {}]
    for n in range(2, bound + 1):
        p = least[n]
        row = rows[n // p].copy()
        row[p] = row.get(p, 0) + 1
        rows.append(row)
    return rows


def expected_inputs(bound):
    rows = factors(bound)
    cubes = {
        m: (
            {(6 * h**3 - 1) % m for h in range(m) if h % gcd(6, m) == 0},
            {y**3 % m for y in range(m) if m != 23 or y},
        )
        for m in MODULI
    }
    cube_free = bad_support = bad_split = 0
    bad_affine = [0] * len(MODULI)
    selected = set()
    for c in range(1, bound + 1):
        primes = rows[c]
        if any(e >= 3 for e in primes.values()):
            continue
        cube_free += 1
        if gcd(c, 138) != 1:
            bad_support += 1
            continue
        if any(p % 3 == 1 and pow(6, (p - 1) // 3, p) != 1 for p in primes):
            bad_split += 1
            continue
        for i, (m, (lhs, rhs)) in enumerate(cubes.items()):
            if lhs.isdisjoint(23 * c * c * y % m for y in rhs):
                bad_affine[i] += 1
                break
        else:
            selected.add(c)
    return (cube_free, bad_support, bad_split, bad_affine, selected)


def check(path):
    rows = [json.loads(line) for line in path.read_text().splitlines()]
    assert rows[-2][0] == "count" and rows[-1][0] == "changed_coefficient_control"
    (
        _,
        bound,
        raw,
        bad_support,
        bad_split,
        moduli,
        bad_affine,
        selected_count,
        signed_count,
        evaluated_count,
        marked_count,
    ) = rows[-2]
    assert bound == 10_000 and tuple(moduli) == MODULI
    a, b, c, d, selected = expected_inputs(bound)
    assert (raw, bad_support, bad_split, bad_affine) == (a, b, c, d)
    assert selected_count == len(selected)
    seen = set()
    signed = evaluated = marked = 0
    for row in rows[:-2]:
        label, c, scale, radicand, solutions, inverses = row
        assert label == "nonempty" and c in selected and c not in seen
        seen.add(c)
        assert radicand * scale**3 == 828 * c**2
        assert solutions and list(map(tuple, solutions)) == sorted(
            set(map(tuple, solutions))
        )
        recovered_pairs = []
        for x, z in solutions:
            assert x**3 - radicand * z**3 == 36
            signed += 1
            if x <= 0 or x % 36 or z <= 0 or z % scale:
                continue
            h, y = x // 6, z // scale
            assert 6 * h**3 - 23 * c**2 * y**3 == 1
            evaluated += 1
            if y % 2 and y % 23:
                recovered_pairs.append((h, y))
        matched_pairs = []
        for h, b, t, w in inverses:
            assert h > 0 and h % 6 == 0 and b > 0 and w > 0
            assert t == c * w**3 and gcd(23, b * t) == 1
            assert 6 * h**3 - 23 * b**3 * t**2 == 1
            assert all(b % (p * p) for p in range(2, isqrt(b) + 1))
            matched_pairs.append((h, b * w**2))
        assert sorted(recovered_pairs) == sorted(matched_pairs)
        marked += len(inverses)
    assert (signed_count, evaluated_count, marked_count) == (signed, evaluated, marked)
    _, coefficient, scale, radicand, solutions = rows[-1]
    assert coefficient == 36 * (6 * 6**3 - 1)
    assert radicand * scale**3 == coefficient
    assert [36, scale] in solutions
    assert all(x**3 - radicand * z**3 == 36 for x, z in solutions)
    print(
        json.dumps(
            {
                "selected": selected_count,
                "nonempty": len(seen),
                "checked_monic_roots": signed,
                "checked_original_roots": marked,
                "positive_control": [36, scale],
            },
            indent=2,
        )
    )


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Enable Python assertions")
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("receipt", type=Path)
    check(parser.parse_args().receipt)
