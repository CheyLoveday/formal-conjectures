"""Reproduce the comparisons, not a priority or proof checker. No fetched code is run."""
import argparse
from fractions import Fraction as Q
import hashlib
import json
from math import comb
from pathlib import Path
import subprocess

ROOT = Path(__file__).resolve().parent
PORTFOLIO = ROOT.parent / "closure-portfolio-2026-12-15"
SOURCES = json.loads((ROOT / "source-pins.json").read_bytes())


def digest(data):
    return hashlib.sha256(data).hexdigest()


def sources():
    for name, spec in SOURCES.items():
        raw = subprocess.check_output(["curl", "-fsSL", spec["url"]])
        assert len(raw) == spec["bytes"] and digest(raw) == spec["sha256"], name
        if name == 'r9-inputs':
            assert [tuple(map(int, row.split())) for row in raw.splitlines()] == SAMPLES
        print("source OK", name, flush=True)


def compare(r):
    cap = Q(r, r-1)
    d = r*r - r + 1
    beta = 1 + Q(r*r + 1, r*d)
    assert beta == Q(r**3+r+1, r**3-r*r+r)
    triple = 1 + beta/r
    explicit = 1 + Q(1, r) + Q(1, r*r)
    assert beta > explicit and triple == beta + Q(1, r*r*d)
    assert cap - triple == Q(1, (r-1)*r*r*d)
    best = r*d
    for a in range(1, r+1):
        if r % a == 0:
            D = (r*r-a*(r-1))*(a*(r-1)+1)
            assert D - r*d == (a-1)*(r-a)*(r-1)**2
            g = 1 + a*(r-1)
            assert D == a*g*(1+r*(r//a-1))
            assert r*(a+(r-a+1)*g)+1 == Q(r*D-1, r-1)
            best = max(best, D)
    pair_f = cap-Q(1, (r-1)*best)
    assert beta <= pair_f < triple <= 1+pair_f/r < cap
    return dict(r=r, andrei_C_L2=str(explicit), gupta_andrei_D=str(beta),
                three_from_D=str(triple), best_F_parameter_D=best,
                pair_from_F=str(pair_f), three_from_F=str(1+pair_f/r), ceiling=str(cap))


# Andrei's four inputs, linked and pinned in source-pins.json. No primality
# assumption is needed for the finite full-part lower bounds below.
SAMPLES = [
    (7, 209235053994588),
    (17, 741714034397574132),
    (29, 118752432337372053528),
    (100000000000000000129, 4920216274853567124514552458098159027052943318616981231200397599046266342232973184462992774321357955477870762344958478395078340300638260108502101676548618576920464766987963670579762576489),
]


def r9(ell, x):
    # Evaluate S by direct integration of the binomial expansion.
    def S(y):
        return sum(Q(comb(8, i)*(-y)**i, 3*i+1) for i in range(9))
    g = x*S(x**3)/S(1)
    assert g.denominator == 1
    g = int(g)
    z = 1-g**3
    m, remainder = divmod(5*z*z - 19*z + 95, 81)
    assert not remainder and g % 81 == 0
    n = -z*m**9
    left, right = (ell*(x**3-1)*m)**9, (g//81)**9
    assert left > 1 and right > 1 and n % left == (n+1) % right == 0
    # Test the two substitutions modulo the actual guaranteed ninth powers.
    assert pow(2*n+1, 9, left) == 1 and pow(2*n+1, 9, right) == right-1
    return dict(parameter=ell, n_bits=n.bit_length(), lower_bound_pair_bits=(left*right).bit_length())


def main():
    assert digest((PORTFOLIO / "inputs/367.lean").read_bytes()) == SOURCES['catalogue']['sha256']
    for filename in ("proofs/e367/proof.md", "consequences/ramanujan.md", "consequences/refinement.md"):
        rows = (PORTFOLIO / "SHA256SUMS").read_text().splitlines()
        assert digest((PORTFOLIO/filename).read_bytes())+'  '+filename in rows
    table = [compare(r) for r in (7, 9, 11, 15, 21)]
    assert table[0]["three_from_D"] == "2458/2107"
    assert table[1]["three_from_F"] == "14428/12825"
    doc = (ROOT / "README.md").read_text()
    expected = []
    for row, a in zip((table[1], table[3], table[4]), (3, 5, 7)):
        r = row["r"]
        assert row["best_F_parameter_D"] == (r*r-a*(r-1))*(a*(r-1)+1)
        values = [row[key] for key in ("three_from_D", "pair_from_F", "three_from_F")]
        expected.append(f"| {r} | {a} | " + " | ".join(f"${v}$" for v in values) + " |")
    assert [s for s in doc.splitlines() if s.startswith("| ") and s[2].isdigit()] == expected
    for r in range(7, 102, 2):
        compare(r)
        for x in range(1, 101):
            t = x+1
            for c in (-1, 0):
                assert ((2*t-1)**r+(2*c+1)**r) % (t+c) == 0
    # A reversed sign and a missing parity assumption both fail.
    assert (7**7 + 1) % 3 and (7**8 + 1) % 4
    # D is not monotone, even though the future minimum is.
    def D(x):
        return sum(x/2 < p <= x for p in [2, 3, 5, 7, 11, 13])
    assert (D(5), D(6)) == (2, 1)
    print(json.dumps(dict(odd_exponents_through=101, table=table,
                          r9_divisibility=[r9(*s) for s in SAMPLES]), indent=2))


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit("Enable assertions")
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--sources', action='store_true')
    if parser.parse_args().sources:
        sources()
    else:
        main()
