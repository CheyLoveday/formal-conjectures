"""Compare the six multiplicity sequences with a census and check both minima directly."""
import argparse
import csv
from array import array
from math import isqrt
from pathlib import Path


COLUMNS = {
    "094376": "strict_min", "094377": "strict_max", "094378": "strict_count",
    "094379": "weak_min", "094380": "weak_max", "094381": "weak_count",
}


def seq_terms(path):
    data = []
    for line in path.read_text().splitlines():
        tag, _, body = line.split(maxsplit=2)
        if tag in ("%S", "%T", "%U"):
            data.extend(int(term) for term in body.strip(",").split(","))
        if tag == "%O":
            assert int(body.split(",")[0]) == 0, path
    return dict(enumerate(data))


def bfile_terms(path):
    rows = [tuple(map(int, line.split())) for line in path.read_text().splitlines()
            if line.strip() and not line.lstrip().startswith("#")]
    assert [k for k, _ in rows] == list(range(len(rows))), path
    return dict(rows)


def direct_minima(terms, strict):
    limit = max(terms.values())
    delta = int(strict)
    counts = array("I", [0]) * (limit + 1)
    for a in range(1, isqrt(limit // 3) + 1):
        for b in range(a + delta, isqrt(limit + a*a) - a + 1):
            step = a + b
            for n in range(a*b + step * (b + delta), limit + 1, step):
                counts[n] += 1
    # Looking from the first positive integer catches a claimed minimum
    # that is present at its reported index but has an earlier witness.
    first = {}
    for n in range(1, limit + 1):
        first.setdefault(counts[n], n)
    return {k: first.get(k) for k in terms}


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("census", type=Path)
    ap.add_argument("seq_directory", type=Path)
    ap.add_argument("bfile_directory", type=Path)
    ap.add_argument("--bfile-prefix", default="b")
    args = ap.parse_args()
    with args.census.open() as f:
        census = {int(row["k"]): row for row in csv.DictReader(f)}
    for seq, col in COLUMNS.items():
        seqdata = seq_terms(args.seq_directory / f"A{seq}.seq")
        bdata = bfile_terms(args.bfile_directory / f"{args.bfile_prefix}{seq}.txt")
        assert all(bdata[k] == v for k, v in seqdata.items()), seq
        for label, values in (("seq", seqdata), ("b-file", bdata)):
            overlap = sorted(values.keys() & census.keys())
            errors = [(k, values[k], census[k][col]) for k in overlap
                      if values[k] != int(census[k][col])]
            if errors:
                raise ArithmeticError((seq, label, errors))
            print(f"A{seq} {label}: all {len(overlap)} census entries agree (k={overlap[0]}..{overlap[-1]}).")
        if col.endswith("_min"):
            observed = direct_minima(bdata, col == "strict_min")
            errors = [(k, v, observed[k]) for k, v in bdata.items() if observed[k] != v]
            if errors:
                raise ArithmeticError((seq, "direct minima", errors))
            print(f"A{seq} direct: all {len(bdata)} minima agree through n={max(bdata.values())}.")


if __name__ == "__main__":
    main()
