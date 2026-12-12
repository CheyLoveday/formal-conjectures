"""Verify the squarefree-kernel sieve for the degree-23 connector, through 10^7.

Input rows give (rational prime, coefficients of one generator, low degree first).
The table is untrusted. Numeric output and all sign, norm and coverage tests use
integer arithmetic. Run --first-prime to replay the 1657 proof and controls.
"""

import argparse
import json
from itertools import product
from math import isqrt, prod
from typing import NamedTuple
from pathlib import Path

F = (1, -6, -15, 35, 35, -56, -28, 36, 9, -10, -1, 1)
N = len(F) - 1
LABELS = tuple(range(21, 0, -2))
BOUND = 10_000_000
# D is the prime-to-23 squarefree kernel in F(X) = 23^e D z^2.
RESIDUES = (1, 505, 551)
EXPECTED_SURVIVORS = {
    1: (6234289, 9373513),
    505: (980857, 5385817),
    551: (1165271, 1208327, 3308687, 3845783, 5124767, 8749751, 8922527),
}


def evaluate(poly, x, modulus=0):
    value = 0
    for coeff in reversed(poly):
        value = value * x + coeff
        if modulus:
            value %= modulus
    return value


def multiply(a, b, modulus=0):
    """Multiply two elements of Z[alpha] in the power basis."""
    z = [0] * (2 * N - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            z[i + j] += x * y
    for i in range(len(z) - 1, N - 1, -1):
        carry = z[i]
        for j, c in enumerate(F[:-1]):
            z[i - N + j] -= carry * c
    return tuple(c % modulus if modulus else c for c in z[:N])


def norm(poly):
    """Determinant of multiplication, using integer-preserving elimination."""
    rows = [list(poly) + [0] * (N - len(poly))]
    for _ in range(1, N):
        rows.append(list(multiply(rows[-1], (0, 1))))
    last, sign = 1, 1
    for j in range(N - 1):
        if rows[j][j] == 0:
            idx = next((i for i in range(j + 1, N) if rows[i][j]), None)
            if idx is None:
                return 0
            rows[j], rows[idx] = rows[idx], rows[j]
            sign = -sign
        pivot = rows[j][j]
        for i in range(j + 1, N):
            left = rows[i][j]
            for k in range(j + 1, N):
                numerator = rows[i][k] * pivot - left * rows[j][k]
                assert numerator % last == 0
                rows[i][k] = numerator // last
        last = pivot
    return sign * rows[-1][-1]


def fingerprint(poly):
    """Coefficients of (poly(alpha)^2047-1)/2 mod 2, encoded as an integer."""
    a = poly
    # Binary powering with all eleven exponent bits set.
    y = (1,)
    for _ in range(11):
        y = multiply(y, a, 4)
        a = multiply(a, a, 4)
    v = list(y)
    v[0] = (v[0] - 1) % 4
    assert all(c % 2 == 0 for c in v)
    return sum((c // 2) << i for i, c in enumerate(v))


def homogeneous(poly, num, den):
    """Return den^degree * poly(num/den), exactly."""
    value = poly[-1]
    den_power = den
    for coeff in reversed(poly[:-1]):
        value = value * num + coeff * den_power
        den_power *= den
    return value


def isolate():
    # Each interval initially has width 1/64. Disjoint sign changes use all
    # eleven roots. Refine them to fix signs even for larger table entries.
    mids = []
    for j in range(-128, 128):
        lo, den = j, 64
        left = homogeneous(F, lo, den)
        right = homogeneous(F, lo + 1, den)
        assert left and right
        if (left > 0) == (right > 0):
            continue
        for _ in range(52):
            trial = 2 * lo + 1
            den *= 2
            middle = homogeneous(F, trial, den)
            assert middle
            if (middle > 0) == (left > 0):
                lo, left = trial, middle
            else:
                lo *= 2
        mids.append((2 * lo + 1, 2 * den))
    assert len(mids) == N
    return mids


def signature(poly, mids):
    derivative_bound = sum(j * abs(c) * 2 ** (j - 1) for j, c in enumerate(poly) if j)
    values = [homogeneous(poly, num, den) for num, den in mids]
    for v, (_, den) in zip(values, mids):
        # All roots lie in [-2,2], at distance <= 1/den from this midpoint.
        assert abs(v) * den > derivative_bound * den ** (len(poly) - 1)
    return sum((v < 0) << j for j, v in enumerate(values))


class UnitSystem(NamedTuple):
    generators: tuple
    masks: dict
    characters: dict


def normalizations(mids):
    cos = [(2,) + (0,) * (N - 1), (0, 1) + (0,) * (N - 2)]
    for _ in range(2, 22):
        x = multiply((0, 1), cos[-1])
        cos.append(tuple(a - b for a, b in zip(x, cos[-2])))
    options = {0: (0, 0)}
    for idx, a in enumerate(LABELS):
        sign = sum(
            (min((a * b) % 46, (-a * b) % 46) > 11) << j for j, b in enumerate(LABELS)
        )
        s = signature(cos[a], mids)
        assert norm(cos[a]) == -1 and s == sign
        b = fingerprint(cos[a])
        new = {
            sg ^ s: (char ^ b, mask | (1 << idx))
            for sg, (char, mask) in options.items()
        }
        assert options.keys().isdisjoint(new)
        options.update(new)
    assert len(options) == 2**N
    return UnitSystem(
        tuple(cos[a] for a in LABELS),
        {s: mask for s, (_, mask) in options.items()},
        {s: char for s, (char, _) in options.items()},
    )


def positive_class(g, q, mids, units):
    assert len(g) <= N and abs(norm(g)) == q
    return fingerprint(g) ^ units.characters[signature(g, mids)]


def positive_generator(g, q, mids, units):
    mask = units.masks[signature(g, mids)]
    u = g
    for index, correction in enumerate(units.generators):
        if (mask >> index) & 1:
            u = multiply(u, correction)
    assert norm(u) == q and signature(u, mids) == 0
    b = fingerprint(u)
    assert b == positive_class(g, q, mids, units)
    return {
        "prime": q,
        "raw_generator": g,
        "unit_mask": mask,
        "positive_generator": u,
        "fingerprint": b,
    }


def square_f2(a):
    bits = tuple((a >> j) & 1 for j in range(N))
    return sum(x << j for j, x in enumerate(multiply(bits, bits, 2)))


def orbit(a):
    out = [a]
    for _ in range(1, N):
        out.append(square_f2(out[-1]))
    assert square_f2(out[-1]) == a
    return out


def isprime(n):
    return n >= 2 and all(n % d for d in range(2, isqrt(n) + 1))


def test_cases(mids, units):
    # Norm one, total positivity and the zero fingerprint at the boundary.
    assert norm((2, -1)) == 1 and signature((2, -1), mids) == 0
    assert fingerprint((2, -1)) == 0
    h = (4, 1, -15, 17, 17, -33, -1, 18, -4, -3, 1)
    assert isprime(1657) and norm(h) == 1657 and signature(h, mids) == 0
    first = orbit(fingerprint(h))
    assert len(set(first)) == 11 and 0 not in first and first[0] == 949

    # A real even abscissa of the required 2-adic type with a nontrivial
    # two-prime kernel. Both prime contributions are needed for cancellation.
    a = (5, 5, -18, -5, 12, 1, -2)
    b = (3, -19, 30, 64, -79, -64, 62, 24, -19, -3, 2)
    assert isprime(229) and isprime(982789)
    assert multiply(a, b) == (6, -1) + (0,) * (N - 2)
    assert evaluate(F, 6) == 229 * 982789 and evaluate(F, 6) % 552 == 1
    assert (
        positive_class(a, 229, mids, units)
        == positive_class(b, 982789, mids, units)
        == 1405
    )
    # Ramification has a nonzero contribution even though there is just one
    # prime ideal above 23. The actual integer 90 tests this sign and parity.
    ramified = (2, 1)
    private = (47, -36, -12, 76, 32, -128, 8, 68, -16, -12, 4)
    assert norm(ramified) == 23 and signature(ramified, mids) == 0
    assert fingerprint(ramified) == 1 and orbit(1) == [1] * N
    assert multiply(ramified, private) == (90, -1) + (0,) * (N - 2)
    assert private and signature(private, mids) == 0 and fingerprint(private) == 1
    assert fingerprint((90, -1)) == 0
    assert (evaluate(F, 90) // 23) % 552 == 551
    assert evaluate(F, 90) == 23 * norm(private)
    # This represented kernel lies in the other unramified progression.
    negative_factors = (137, 829, 18077, 28657)
    assert all(isprime(p) for p in negative_factors)
    assert evaluate(F, 18) == prod(negative_factors) and evaluate(F, 18) % 552 == 505
    assert fingerprint((18, -1)) == 0 and signature((18, -1), mids) == 0
    return {
        "positive_1657_generator": h,
        "fingerprints_at_1657": first,
        "boundary_fingerprint": 0,
        "two_prime_control": {
            "X": 6,
            "F": evaluate(F, 6),
            "prime_factors": [229, 982789],
            "positive_fingerprints": [1405, 1405],
        },
        "second_unramified_control": {
            "X": 18,
            "F": evaluate(F, 18),
            "prime_factors": negative_factors,
        },
        "ramified_control": {
            "X": 90,
            "ramified_generator": ramified,
            "positive_quotient": private,
            "quotient_norm": norm(private),
            "two_fingerprints": [1, 1],
        },
    }


def eligible_factors(d, primes):
    rest, factors = d, []
    for p in primes:
        if p * p > rest:
            break
        if rest % p == 0:
            rest //= p
            if rest % p == 0 or p % 46 not in (1, 45):
                return None
            factors.append(p)
    if rest > 1:
        if rest % 46 not in (1, 45):
            return None
        factors.append(rest)
    assert prod(factors) == d and all(isprime(p) for p in factors)
    return tuple(factors)


def eligibility(bound, residue):
    assert residue in RESIDUES
    primes = [d for d in range(2, isqrt(bound) + 1) if isprime(d)]
    first = 553 if residue == 1 else residue
    return {
        d: factors
        for d in range(first, bound + 1, 552)
        if (factors := eligible_factors(d, primes)) is not None
    }


def marked_shifts(primes, classes, ramification):
    # The target (0 or 1) is Frobenius invariant. Simultaneously rotating all
    # private-prime orientations thus preserves success, even in the ramified case.
    ranges = [[0]] + [range(N)] * (len(primes) - 1)
    offsets = []
    for exponents in product(*ranges):
        total = ramification
        for p, e in zip(primes, exponents):
            total ^= classes[p][e]
        if total == 0:
            offsets.append(exponents)
    return offsets


def sieve(table, mids, units):
    allowed = {r: eligibility(BOUND, r) for r in RESIDUES}
    expected = {p for values in allowed.values() for fs in values.values() for p in fs}
    classes, generators = {}, {}
    for line in table.read_text().splitlines():
        k, g = line.split("\t")
        p = int(k)
        assert p in expected and p not in classes
        generators[p] = tuple(map(int, g.split()))
        classes[p] = orbit(positive_class(generators[p], p, mids, units))
    assert set(classes) == expected
    assert set(classes[1657]) == set(orbit(949))
    survivors, totals = [], []
    for residue, eligible in allowed.items():
        e = int(residue == 551)
        current = []
        for d, primes in eligible.items():
            offsets = marked_shifts(primes, classes, e)
            if offsets:
                current.append(
                    {
                        "D": d,
                        "residue": residue,
                        "ramification": e,
                        "primes": primes,
                        "shift_representatives": offsets,
                        "starting_fingerprints": [classes[p][0] for p in primes],
                    }
                )
        assert tuple(row["D"] for row in current) == EXPECTED_SURVIVORS[residue]
        totals.append(
            {
                "residue": residue,
                "ramification": e,
                "eligible": len(eligible),
                "pass_dyadic": len(current),
                "excluded_dyadic": len(eligible) - len(current),
            }
        )
        survivors.extend(current)
    table_entries = [
        positive_generator(generators[q], q, mids, units)
        for q in sorted({p for row in survivors for p in row["primes"]})
    ]
    total = sum(len(es) for es in allowed.values())
    return {
        "inclusive_bound": BOUND,
        "allowed_before_dyadic_test": total,
        "distinct_prime_generators": len(expected),
        "exclusions": total - len(survivors),
        "covering": "all private squarefree D > 1 with primes +/-1 mod 46 in the given classes",
        "classes": totals,
        "survivors": survivors,
        "surviving_prime_generators": table_entries,
    }


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run without Python optimization")
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--first-prime",
        action="store_true",
        help="skip the sweep and check 1657 and controls",
    )
    args = parser.parse_args()
    intervals = isolate()
    corrections = normalizations(intervals)
    result = {"controls": test_cases(intervals, corrections)}
    if not args.first_prime:
        result["sieve"] = sieve(
            Path(__file__).with_name("kernel-generators.tsv"), intervals, corrections
        )
    print(json.dumps(result, indent=2))
