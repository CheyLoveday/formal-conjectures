"""Exact finite controls. Run python3 -B check.py from any directory."""

import argparse
from collections import Counter
from hashlib import sha256
import json
from math import comb, isqrt
from pathlib import Path

HERE = Path(__file__).resolve().parent
SOURCE_HASH = "14e548382af234843672f5ce00dc42382914e1676bcbae3adc9274bebca2f601"
PINS = {
    "Challenge.lean": "d012e89d3016dfa56b119f7fb0c927bf9401724752130b9189b14763b061351c",
    "Solution.lean": "e3ecb0227679019b74e9c79298c4a34a963d1b21092fa281b13017063d6f0dd3",
}
PREFIXES = ("def a ", "def sMod ", "theorem conjecture_2")


def declarations(data):
    text = data.decode()
    return [
        text[text.index(name) :].split("\n\n")[0].split(":= by")[0] for name in PREFIXES
    ]


def correspondence(external):
    data = (HERE.parent.parent / "inputs/190969.lean").read_bytes()
    assert sha256(data).hexdigest() == SOURCE_HASH
    assert "theorem conjecture_1 " in data.decode() and "sMod p 2 = 0" in data.decode()
    expected = declarations(data)
    if external:
        for name, digest in PINS.items():
            source = (external / name).read_bytes()
            assert sha256(source).hexdigest() == digest
            assert declarations(source) == expected
    return {k: sha256(v.encode()).hexdigest() for k, v in zip(PREFIXES, expected)}


def literal(p):
    data = [0, 1]
    for _ in range(4 * p):
        data.append(5 * data[-1] - 8 * data[-2])
    return [
        (data[4 * k] * comb(2 * k, k) ** 3 * pow(-4096, -k, p**3)) % p**3
        for k in range(p)
    ]


def quadratic(p):
    # Pairs denote a+b*w with w^2=w-2.
    q = p**2
    m = (p - 1) // 2

    def mul(x, y):
        a, b = x
        c, d = y
        return ((a * c - 2 * b * d) % q, (a * d + b * c + b * d) % q)

    def horner(z, coefficients):
        a, b = 0, 0
        for c in reversed(coefficients):
            a, b = mul((a, b), z)
            a = (a + c) % q
        return (a, b)

    central = [comb(2 * k, k) ** 3 for k in range(p)]
    legendre = [(-1) ** k * comb(m, k) * comb(m + k, k) for k in range(m + 1)]
    sums = []
    for a, b in ((0, 1), (1, -1)):
        root = (a + 2, b)
        sq = mul(root, root)
        z = mul(mul(sq, sq), (pow(-4096, -1, q), 0))
        T = (2 - 3 * a, -3 * b)
        t = mul(T, (pow(16, -1, q), 0))
        assert mul(t, (1 - t[0], -t[1])) == mul(z, (16, 0))
        f = horner(t, legendre)
        value = horner(z, central)
        assert mul(f, f) == value
        if p % 7 in (3, 5, 6):
            assert all(x % p == 0 for x in f) and value == (0, 0)
        sums.append(value)
    for k in range(m // 2 + 1):
        left = comb(m, 2 * k) * comb(2 * k, k)
        right = (-1) ** m * comb(m, k) * (-4) ** k * comb(2 * m - 2 * k, m)
        assert (left - right) % p == 0
    diff = tuple((x - y) % q for x, y in zip(*sums))
    return diff, sums


def main(external):
    decl = correspondence(external)
    counts = Counter()
    stronger = []
    units = []
    for p in range(3, 502, 2):
        if any(p % d == 0 for d in range(2, isqrt(p) + 1)):
            continue
        values = literal(p)
        s = sum(values) % p**3
        assert s % p**2 == 0
        if p % 7 in (1, 2, 4):
            assert s == 0
            counts["split"] += 1
        elif p == 7:
            counts["ramified"] += 1
            exceptional = [x % 49 for x in values]
            assert exceptional == [0, 18, 29, 2, 0, 0, 0]
        else:
            counts["inert"] += 1
            if s:
                stronger.append((p, s))
        diff, sums = quadratic(p)
        assert diff == ((-s) % p**2, 2 * s % p**2)
        if any(x % p for x in sums[0]):
            units.append((p, sums[0]))
    assert sum(counts.values()) == 94 and stronger and units
    return dict(
        catalogue_sha256=SOURCE_HASH,
        declaration_sha256=decl,
        external_source_pins=PINS,
        primes_through=501,
        counts=counts,
        terms_at_seven_mod49=exceptional,
        first_inert_nonzero_mod_p_cubed=stronger[0],
        first_nonvanishing_individual_sum_mod_p_reported_mod_p_squared=units[0],
    )


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Enable Python assertions")
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--external",
        type=Path,
        help="Directory containing the pinned Challenge.lean and Solution.lean",
    )
    print(json.dumps(main(parser.parse_args().external), indent=2))
