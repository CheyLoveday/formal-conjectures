"""Exact finite controls for the two additive tail groups in README.md."""

from fractions import Fraction
from functools import reduce
from hashlib import sha256
from math import gcd, isqrt, lcm
from pathlib import Path
import json
from zipfile import ZipFile


def prime(n):
    if n < 2 or (n != 2 and n % 2 == 0):
        return False
    return all(n % d for d in range(3, isqrt(n) + 1, 2))


def first_prime_at_least(lower):
    n = lower
    while not prime(n):
        n += 1
    return n


def generator(values):
    denominator = lcm(*(value.denominator for value in values))
    numerator = reduce(gcd, (int(value * denominator) for value in values))
    return Fraction(numerator, denominator)


def index(full, sub):
    value = generator(sub) / generator(full)
    assert value.denominator == 1
    return int(value)


def main():
    if not __debug__:
        raise RuntimeError("Run the exact controls without -O")
    archive = Path(__file__).resolve().parents[1] / "inputs/round2.zip"
    with ZipFile(archive) as packet:
        raw = packet.read("inputs/beta-census-3000.txt")
    digest = sha256(raw).hexdigest()
    assert digest == "9a813e175dba97ecbd3d8816543fdd096f2dec478b077cd198cedb5273c4cb18"
    centers = [Fraction(int(v), 2**42) for v in raw.splitlines()[:31]]
    # All model ordinates are measured in units of the first dyadic center.
    target = [v / centers[0] for v in centers]
    fresh, dyadic = [Fraction(1)], [Fraction(1)]
    denominators = []
    q = 10**6
    for t in target[1:]:
        q = first_prime_at_least(q + 1)
        p = round(q * t)
        if p % q == 0:
            p += 1
        fresh.append(Fraction(p, q))
        denominators.append(q)
    for j in range(15):
        d = 2 ** (17 + j)
        pair = [first_prime_at_least(round(d * t)) for t in target[1 + 2*j:3 + 2*j]]
        assert pair[0] != pair[1] and gcd(*pair) == 1
        dyadic.extend(Fraction(p, d) for p in pair)
        assert generator(dyadic[-2:]) == Fraction(1, d)

    errors = []
    for model in (fresh, dyadic):
        assert all(x < y for x, y in zip(model, model[1:]))
        error = max(abs(x - y) * centers[0] for x, y in zip(model, target))
        assert error < Fraction(1, 128)
        errors.append(str(error))

    for cut in range(2, len(target)-1):
        # Each suffix still includes the complete highest-denominator dyadic pair.
        assert index(dyadic, dyadic[cut:]) == 1
        fresh_index = index(fresh, fresh[cut:])
        assert all(fresh_index % q == 0 for q in denominators[:cut-1])
    # Restricting to a single dyadic point removes its Bézout partner.
    assert index(dyadic, dyadic[-1:]) == dyadic[-1].numerator > 1

    print(json.dumps({
        "scope": "rational controls using finite beta-bracket centers as target locations",
        "centers": len(centers),
        "tested_suffixes": len(target)-3,
        "matched_dyadic_pairs": 15,
        "maximum_native_error_fresh_and_dyadic": errors,
        "fresh_primes": [denominators[0], denominators[-1]],
        "dyadic_maximum_denominator": 2**31,
        "missing_partner_control": "index strictly greater than one",
        "census_sha256": digest,
    }, indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
