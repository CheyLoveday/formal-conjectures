#!/usr/bin/env python3
"""Arbitrary-precision final tests for native Gaussian preliminary survivors."""
import argparse
import math
from pathlib import Path
from gaussian_search import is4full_factor, odd4full_upto, report_witness


def main():
    p = argparse.ArgumentParser()
    p.add_argument("survivor_file")
    p.add_argument("bound", type=int)
    args = p.parse_args()
    text = Path(args.survivor_file).read_text(encoding="utf-8")
    rows = [line for line in text.splitlines() if line.strip()]
    # Catch blank lines explicitly: native output is one complete row per line,
    # so a blank line is malformed rather than silently ignored.
    assert all(line.strip() for line in text.splitlines()), "blank survivor row"
    odd_set = odd4full_upto(args.bound)
    full_hits = 0
    for row in rows:
        fields = row.split()
        assert len(fields) == 4, row
        u, v, s, d = map(int, fields)
        assert u > v > 0 and s == u + v and d == u - v
        assert s <= args.bound and d <= args.bound
        assert math.gcd(u, v) == 1 and (u - v) & 1
        assert all(n in odd_set for n in (s, d))
        assert all(is4full_factor(n // (n & -n)) for n in (u, v))
        f1 = abs(u*u - 2*u*v - v*v)
        f2 = abs(u*u + 2*u*v - v*v)
        if is4full_factor(f1) and is4full_factor(f2):
            full_hits += 1
            report_witness(u, v, s, d)
    print(f"SURVIVOR_POSTPROCESS_COMPLETE rows={len(rows)} full_hits={full_hits}")


if __name__ == "__main__":
    main()
