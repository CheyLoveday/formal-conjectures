#!/usr/bin/env python3
"""Generate all 4-full integers <= N and screen de Smit's c,a ABC table.

Only Python's standard library is used. Integer powers/products/comparisons
are exact. The generator uses n=x^4*y^5*z^6*w^7, with no coprimality
restriction on the bases. For every prime exponent e>=4 write e=4k+r,
0<=r<4. If r=0 use p in x with exponent k; if r>0 then k>=1 and
e=4(k-1)+(4+r), so use p in y,z,w for r=1,2,3 respectively and p in x
with exponent k-1. This constructs a tuple for every 4-full n, proving
completeness. Tuples need not be unique (4096=8^4=4^6), so a set performs
required deduplication.
"""
from __future__ import annotations

import argparse
import array
import bisect
import gzip
import json
import math
from pathlib import Path
import re
import sys
import time

LIMIT = 10**18
EXPECTED_ROWS = 14_482_065
ROW_RE = re.compile(rb"([0-9]+) ([0-9]+)\n\Z")


def powers_through(exponent: int, limit: int) -> list[int]:
    """Return [1**exponent, 2**exponent, ...] through limit, exactly."""
    ans = []
    base = 1
    while True:
        value = base**exponent
        if value > limit:
            return ans
        ans.append(value)
        base += 1


def generate_full4(limit: int = LIMIT) -> tuple[set[int], int]:
    """Return (set, number of generated representations); set deduplicates."""
    xp = powers_through(4, limit)
    yp = powers_through(5, limit)
    zp = powers_through(6, limit)
    wp = powers_through(7, limit)
    values: set[int] = set()
    representations = 0
    for x, x4 in enumerate(xp, 1):
        ny = bisect.bisect_right(yp, limit // x4)
        for y in range(1, ny + 1):
            nxy = x4 * yp[y - 1]
            nz = bisect.bisect_right(zp, limit // nxy)
            for z in range(1, nz + 1):
                nxyz = nxy * zp[z - 1]
                nw = bisect.bisect_right(wp, limit // nxyz)
                for w in range(1, nw + 1):
                    n = nxyz * wp[w - 1]
                    assert 1 <= n <= limit
                    values.add(n)
                    representations += 1
    assert representations >= len(values)
    return values, representations


def factor_is_full(n: int, k: int = 4) -> bool:
    """Independent direct-factorization predicate (positive integers only)."""
    if n < 1:
        return False
    m = n
    p = 2
    while p * p <= m:
        if m % p == 0:
            exponent = 0
            while m % p == 0:
                m //= p
                exponent += 1
            if exponent < k:
                return False
        p = 3 if p == 2 else p + 2
    if m > 1 and k > 1:
        return False
    return True


def full4_by_factor_sieve(limit: int) -> set[int]:
    """Independent enumeration from least-prime-factor valuations."""
    spf = list(range(limit + 1))
    if limit >= 1:
        spf[1] = 1
    for p in range(2, math.isqrt(limit) + 1):
        if spf[p] == p:
            for m in range(p * p, limit + 1, p):
                if spf[m] == m:
                    spf[m] = p
    ans = set()
    for original in range(1, limit + 1):
        m = original
        good = True
        while m > 1:
            p = spf[m]
            exponent = 0
            while m % p == 0:
                m //= p
                exponent += 1
            if exponent < 4:
                good = False
                break
        if good:
            ans.add(original)
    return ans


def self_test() -> None:
    positive = [1, 16, 81, 2**4 * 3**5]
    adverse = [2, 4, 8, 2**4 * 3**3]
    assert all(factor_is_full(n) for n in positive)
    assert not any(factor_is_full(n) for n in adverse)
    assert factor_is_full(16) and factor_is_full(81)
    assert not factor_is_full(16 + 81)
    generated, representations = generate_full4(200_000)
    independent = full4_by_factor_sieve(200_000)
    assert generated == independent
    # Duplicate-generator control: 4096 has both 8^4 and 4^6 representations.
    assert representations > len(generated)
    for n in sorted(independent):
        assert factor_is_full(n)
    # Every integer below 200001 outside the generated set is also rejected.
    for n in range(1, 200_001):
        assert (n in generated) == factor_is_full(n)
    print(json.dumps({
        "self_test": "PASS",
        "factor_generator_bound": 200_000,
        "factor_generator_count": len(generated),
        "positive_controls": positive,
        "adverse_controls": adverse,
        "two_passing_legs_failing_sum": [16, 81, 97],
    }, sort_keys=True))


def save_binary(values: set[int], path: Path) -> None:
    arr = array.array("Q", sorted(values))
    if sys.byteorder != "little":
        arr.byteswap()
    with path.open("wb") as f:
        arr.tofile(f)
    assert path.stat().st_size == 8 * len(values)


def load_binary(path: Path) -> set[int]:
    if path.stat().st_size % 8:
        raise ValueError("binary set file has a truncated uint64")
    arr = array.array("Q")
    with path.open("rb") as f:
        arr.fromfile(f, path.stat().st_size // 8)
    if sys.byteorder != "little":
        arr.byteswap()
    assert all(arr[i] < arr[i + 1] for i in range(len(arr) - 1))
    return set(arr)


def factor(n: int) -> dict[int, int]:
    """Exact trial-division factorization; only used for hits and controls."""
    ans: dict[int, int] = {}
    p = 2
    while p * p <= n:
        while n % p == 0:
            ans[p] = ans.get(p, 0) + 1
            n //= p
        p = 3 if p == 2 else p + 2
    if n > 1:
        ans[n] = ans.get(n, 0) + 1
    return ans


def decimal_quality(c: int, radical: int) -> str:
    # Diagnostic only; acceptance is always the exact predicate above.
    import decimal
    with decimal.localcontext() as ctx:
        ctx.prec = 50
        q = decimal.Decimal(c).ln() / decimal.Decimal(radical).ln()
        return str(q)


def describe_hit(a: int, b: int, c: int) -> dict:
    assert a > 0 and b > 0 and a != b and a + b == c and math.gcd(a, b) == 1
    fac_a, fac_b, fac_c = factor(a), factor(b), factor(c)
    assert all(e >= 4 for e in fac_a.values())
    assert all(e >= 4 for e in fac_b.values())
    assert all(e >= 4 for e in fac_c.values())
    merged = fac_a | fac_b | fac_c
    # Legs are pairwise coprime, so disjoint factorizations merge without loss.
    assert len(merged) == len(fac_a) + len(fac_b) + len(fac_c)
    rad = math.prod(merged)
    assert rad**4 <= a * b * c
    assert 4 * a * b * c < c**3
    return {
        "a": a, "b": b, "c": c,
        "gcd_a_b": math.gcd(a, b),
        "distinct": a != b,
        "factorizations": {"a": fac_a, "b": fac_b, "c": fac_c},
        "rad_abc": rad,
        "quality_decimal_diagnostic": decimal_quality(c, rad),
        "quality_exact_inequality": "rad(abc)^4 <= abc and 4*abc < c^3",
    }


def parse_rows(path: Path, limit: int):
    """Strict c,a parser, including row order and all ABC row invariants."""
    previous_c = 0
    previous_pair = None
    with gzip.open(path, "rb") as stream:
        for line_number, line in enumerate(stream, 1):
            match = ROW_RE.fullmatch(line)
            if match is None:
                raise ValueError(f"invalid/blank/unterminated row {line_number}: {line[:100]!r}")
            c = int(match.group(1))
            a = int(match.group(2))
            b = c - a
            if not (0 < a < b < c < limit):
                raise ValueError(f"bad c,a domain at row {line_number}: {c} {a}")
            if c < previous_c:
                raise ValueError(f"c order failure at row {line_number}")
            if (c, a) == previous_pair:
                raise ValueError(f"duplicate row at {line_number}")
            if math.gcd(a, b) != 1:
                raise ValueError(f"gcd failure at row {line_number}")
            previous_c, previous_pair = c, (c, a)
            yield line_number, c, a, b


def screen(gzip_path: Path, set_path: Path, output_path: Path) -> None:
    full4 = load_binary(set_path)
    started = time.monotonic()
    rows = 0
    c_full_rows = 0
    exactly_two_legs_rows = 0
    max_c = 0
    last_pair = None
    hits = []
    for rows, c, a, b in parse_rows(gzip_path, LIMIT):
        max_c = c
        last_pair = (c, a)
        if c not in full4:
            continue
        c_full_rows += 1
        afull = a in full4
        bfull = b in full4
        if afull + bfull == 1:
            exactly_two_legs_rows += 1
        if afull and bfull:
            hit = describe_hit(min(a, b), max(a, b), c)
            hits.append(hit)
            print("WITNESS " + json.dumps(hit, sort_keys=True), flush=True)
    assert rows == EXPECTED_ROWS, (rows, EXPECTED_ROWS)
    report = {
        "source": str(gzip_path),
        "set": str(set_path),
        "set_count": len(full4),
        "rows": rows,
        "expected_rows": EXPECTED_ROWS,
        "row_format": "exact ASCII decimal c,a; 0<a<b<c<10^18; nondecreasing c; gcd(a,b)=1",
        "max_c": max_c,
        "last_pair_c_a": last_pair,
        "c_full_rows": c_full_rows,
        "exactly_two_of_three_legs_full_rows": exactly_two_legs_rows,
        "witness_count": len(hits),
        "witnesses": hits,
        "elapsed_seconds": time.monotonic() - started,
    }
    output_path.write_text(json.dumps(report, indent=2, sort_keys=True) + "\n")
    print(json.dumps(report, indent=2, sort_keys=True))


def main() -> None:
    parser = argparse.ArgumentParser()
    sub = parser.add_subparsers(dest="command", required=True)
    sub.add_parser("self-test")
    gen = sub.add_parser("generate")
    gen.add_argument("--limit", type=int, default=LIMIT)
    gen.add_argument("--output", type=Path, default=Path("full4_u64le.bin"))
    scr = sub.add_parser("screen")
    scr.add_argument("--gzip", type=Path, default=Path("abctriples_below_1018.gz"))
    scr.add_argument("--set", type=Path, default=Path("full4_u64le.bin"))
    scr.add_argument("--output", type=Path, default=Path("screen_report.json"))
    args = parser.parse_args()
    if args.command == "self-test":
        self_test()
    elif args.command == "generate":
        started = time.monotonic()
        values, representations = generate_full4(args.limit)
        save_binary(values, args.output)
        print(json.dumps({
            "limit": args.limit, "count": len(values),
            "representations": representations,
            "binary_bytes": args.output.stat().st_size,
            "elapsed_seconds": time.monotonic() - started,
        }, sort_keys=True))
    elif args.command == "screen":
        screen(args.gzip, args.set, args.output)


if __name__ == "__main__":
    main()
