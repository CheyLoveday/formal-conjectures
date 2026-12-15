"""Exact small-index, constant and hostile-certificate checks."""

from fractions import Fraction
import json
from math import factorial, isqrt
from pathlib import Path
import subprocess
import sys


def value(n):
    return sum(factorial(i) ** factorial(n + 1 - i) for i in range(1, n + 1))


def prime(q):
    return q > 1 and all(q % i for i in range(2, isqrt(q) + 1))


def main(checker):
    assert value(4) == 5**3
    assert prime(23) and prime(661)
    assert value(5) % (23**2) == 11 * 23
    assert value(6) % (661**2) == 304 * 661
    assert sum(Fraction(1, factorial(i)) for i in range(6)) > Fraction(27, 10)
    assert Fraction(27, 10) ** 10 > 18000
    assert Fraction(252, 10) * Fraction(21, 2) ** 2 / 6000 < Fraction(357, 721)
    assert 6**3 < 2**8
    panel = Path(__file__).with_name("panel.tsv").read_bytes().splitlines()
    rows = [list(map(int, row.split())) for row in panel]
    assert rows[0] == [7, 29, 0] and rows[-1][0] == 5987
    cases = 0
    for p, q, count, *live in rows:
        if p > 11:
            break
        assert prime(q) and (q - 1) % p == 0
        powers = {x**p % q for x in range(q)}
        if p != 11 or q == 23:
            indices = list(range(7, p + 1))
        kept = []
        for n in indices:
            # Direct definition with unreduced exponents at small indices.
            r = (
                sum(pow(factorial(i), factorial(n + 1 - i), q) for i in range(1, n + 1))
                % q
            )
            if r in powers:
                kept.append(n)
            cases += 1
        assert count == len(live) and kept == live
        indices = kept
    assert cases == 8
    for q in (7, 13, 31):
        assert pow(value(4), (q - 1) // 3, q) == 1
    bad = {
        "missing_first_prime": panel[1:],
        "composite_modulus": [b"7 15 0"] + panel[1:],
        "missed_zero_length_terminal_row": panel[:-1],
        "unrecorded_survivor": [b"7 29 1 7"] + panel[1:],
        "extra_row": panel + [panel[-1]],
    }
    for name, data in bad.items():
        check = subprocess.run(
            [checker], input=b"\n".join(data) + b"\n", capture_output=True
        )
        assert check.returncode == 1 and check.stderr == b"invalid certificate\n", name
    return dict(
        values=[value(n) for n in (4, 5, 6)],
        simple_prime=[23, 661],
        literal_residue_checks=cases,
        rejected=list(bad),
    )


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Use Python assertions")
    print(json.dumps(main(sys.argv[1]), indent=2))
