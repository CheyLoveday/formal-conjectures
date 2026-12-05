#!/usr/bin/env python3
"""Independent full scan of de Smit c,a rows using the Phase 1 generator.

All mathematical decisions use exact integers.  The source's universal
completeness assertion is external to this computation and is not proved here.
"""
from __future__ import annotations
import argparse
import array
import gzip
import hashlib
import importlib.util
import json
import math
from pathlib import Path
import re
import sys
import time
sys.dont_write_bytecode = True
ROOT = Path(__file__).resolve().parents[1]
spec = importlib.util.spec_from_file_location("own_phase1", ROOT / "phase1/precheck.py")
own = importlib.util.module_from_spec(spec)
spec.loader.exec_module(own)
ROW = re.compile(rb"([0-9]+) ([0-9]+)\n\Z")


def powers(exponent: int, limit: int) -> list[int]:
    ans = []
    base = 1
    while (value := base**exponent) <= limit:
        ans.append(value)
        base += 1
    return ans


def generate(limit: int) -> tuple[set[int], int]:
    """Same proven x^4*y^5*z^6*w^7 coverage, newly optimized for streaming."""
    xp, yp, zp, wp = (powers(e, limit) for e in (4, 5, 6, 7))
    values = set()
    representations = 0
    for x4 in xp:
        for y5 in yp:
            if y5 > limit // x4:
                break
            xy = x4 * y5
            for z6 in zp:
                if z6 > limit // xy:
                    break
                xyz = xy * z6
                for w7 in wp:
                    if w7 > limit // xyz:
                        break
                    values.add(xyz * w7)
                    representations += 1
    return values, representations


def describe_hit(a: int, b: int, c: int) -> dict:
    fa, fb, fc = own.factor_trial(a), own.factor_trial(b), own.factor_trial(c)
    assert c == a + b and a != b and math.gcd(a, b) == 1
    assert all(e >= 4 for f in (fa, fb, fc) for e in f.values())
    assert not (set(fa) & set(fb)) and not (set(fa) & set(fc)) and not (set(fb) & set(fc))
    rad = math.prod(set(fa) | set(fb) | set(fc))
    assert rad**4 <= a*b*c and 4*rad**4 < c**3 and rad < c
    return {"a": a, "b": b, "c": c, "gcd_a_b": math.gcd(a, b),
            "factorizations": {"a": fa, "b": fb, "c": fc},
            "rad_abc": rad, "quality_gt_4_3_exact": c**3 > rad**4}


def scan(path: Path, limit: int, expected_rows: int, output: Path) -> None:
    started = time.monotonic()
    full4, representations = generate(limit)
    generated_seconds = time.monotonic() - started
    assert len(full4) <= representations
    assert 1 in full4 and 16 in full4 and 512 in full4
    assert all(n > 0 and n <= limit for n in full4)
    content_hash = hashlib.sha256()
    decompressed_bytes = 0
    rows = 0
    max_c = 0
    first_pair = None
    last_pair = None
    previous_c = 0
    previous_pair = (0, 0)
    pair_order_violations = 0
    current_c = None
    current_a_values = set()
    c_full_rows = 0
    exactly_two_legs_rows = 0
    hits = []
    with gzip.open(path, "rb") as stream:
        for line_number, line in enumerate(stream, 1):
            content_hash.update(line)
            decompressed_bytes += len(line)
            m = ROW.fullmatch(line)
            if m is None:
                raise ValueError(f"bad/blank/truncated row {line_number}: {line[:100]!r}")
            c, a = int(m.group(1)), int(m.group(2))
            b = c - a
            if not (0 < a < b < c < limit):
                raise ValueError(f"domain failure at {line_number}: {c} {a}")
            if math.gcd(a, b) != 1:
                raise ValueError(f"gcd failure at {line_number}: {c} {a}")
            if c < previous_c:
                raise ValueError(f"decreasing c at {line_number}")
            if (c, a) < previous_pair:
                pair_order_violations += 1
            if c != current_c:
                current_c = c
                current_a_values = set()
            if a in current_a_values:
                raise ValueError(f"duplicate (c,a), including nonadjacent, at {line_number}")
            current_a_values.add(a)
            previous_c, previous_pair = c, (c, a)
            if first_pair is None:
                first_pair = (c, a)
            last_pair = (c, a)
            max_c = c
            rows = line_number
            if c not in full4:
                continue
            c_full_rows += 1
            afull, bfull = a in full4, b in full4
            if afull + bfull == 1:
                exactly_two_legs_rows += 1
            if afull and bfull:
                hit = describe_hit(a, b, c)
                hits.append(hit)
                print("WITNESS " + json.dumps(hit, sort_keys=True), flush=True)
    assert rows == expected_rows, (rows, expected_rows)
    report = {
        "schema": "erdos939-r4-independent-catalogue-v1",
        "source_gzip": str(path),
        "source_gzip_sha256": "8d40b46d6962aa14b2f4723eafcbaa68644a786a5b35db0d706a22ce51fd912c",
        "decompressed_sha256": content_hash.hexdigest(),
        "decompressed_bytes": decompressed_bytes,
        "strict_c_bound_exclusive": limit,
        "generator": "all positive x^4*y^5*z^6*w^7 <= bound; set deduplication",
        "full4_count": len(full4),
        "generator_representations": representations,
        "rows": rows,
        "expected_rows_from_source_description": expected_rows,
        "first_c_a": first_pair,
        "last_c_a": last_pair,
        "max_c": max_c,
        "c_nondecreasing_and_gcd_domain_checks": "PASS",
        "duplicate_c_a_any_distance_within_c_group": 0,
        "lexicographic_pair_order_violations_diagnostic": pair_order_violations,
        "c_full_rows": c_full_rows,
        "exactly_two_of_three_legs_full_rows": exactly_two_legs_rows,
        "witness_count": len(hits),
        "witnesses": hits,
        "generation_seconds_diagnostic": generated_seconds,
        "total_seconds_diagnostic": time.monotonic() - started,
        "scope": "Exact scan of every row of this byte stream. Universal catalogue completeness remains a cited source assertion, not a theorem proved by this scan.",
        "status": "PASS" if not hits else "WITNESS_REQUIRES_INDEPENDENT_REPLAY"
    }
    output.write_text(json.dumps(report, indent=2, sort_keys=True) + "\n", encoding="utf-8")
    print(json.dumps(report, indent=2, sort_keys=True))


def main() -> None:
    p = argparse.ArgumentParser()
    p.add_argument("--gzip", type=Path, required=True)
    p.add_argument("--limit", type=int, default=10**18)
    p.add_argument("--expected-rows", type=int, default=14_482_065)
    p.add_argument("--output", type=Path, required=True)
    args = p.parse_args()
    scan(args.gzip, args.limit, args.expected_rows, args.output)

if __name__ == "__main__":
    main()
