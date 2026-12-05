#!/usr/bin/env python3
"""Exact scoped search for route D using X+iY=(u+iv)^4.

All arithmetic and acceptance decisions use Python integers. This searches
ONLY the Gaussian-norm family described in NOTES.md, not all 4-full triples.
"""
from __future__ import annotations

import argparse
import hashlib
import math
import time
from pathlib import Path

from sympy import factorint


def is4full_factor(n: int) -> bool:
    """Independent definition-based predicate, using complete factorization."""
    if n <= 0:
        return False
    return all(e >= 4 for e in factorint(n).values())


def odd4full_upto(limit: int) -> set[int]:
    """All odd 4-full n<=limit, via the proved x^4*y^5*z^6*w^7 cover."""
    out: set[int] = set()
    x = 1
    while x**4 <= limit:
        x4 = x**4
        y = 1
        while x4 * y**5 <= limit:
            x4y5 = x4 * y**5
            z = 1
            while x4y5 * z**6 <= limit:
                x4y5z6 = x4y5 * z**6
                w = 1
                while x4y5z6 * w**7 <= limit:
                    n = x4y5z6 * w**7
                    if n & 1:
                        out.add(n)
                    w += 1
                z += 1
            y += 1
        x += 1
    return out


def controls() -> None:
    for n in (1, 16, 81, 2**4 * 3**5):
        assert is4full_factor(n), n
    for n in (2, 4, 8, 2**4 * 3**3, 0, -16):
        assert not is4full_factor(n), n
    assert is4full_factor(16) and is4full_factor(81)
    assert not is4full_factor(97)

    # Compare the representation-based odd generator with the definition.
    for bound in (100, 1_000, 10_000):
        generated = odd4full_upto(bound)
        factored = {n for n in range(1, bound + 1, 2) if is4full_factor(n)}
        assert generated == factored, (bound, generated ^ factored)


def radical(factorization: dict[int, int]) -> int:
    return math.prod(factorization)


def fmt_factorization(factorization: dict[int, int]) -> str:
    if not factorization:
        return "1 (empty factorization)"
    return " * ".join(
        f"{p}^{e}" if e != 1 else str(p) for p, e in sorted(factorization.items())
    )


def report_witness(u: int, v: int, s: int, d: int) -> None:
    R = u**4 - 6 * u**2 * v**2 + v**4
    I = 4 * u * v * (u**2 - v**2)
    O, E = abs(R), abs(I)
    X, Y = max(O, E), min(O, E)
    a = (X - Y) ** 4
    b = 8 * X * Y * (X * X + Y * Y)
    c = (X + Y) ** 4
    fa, fb, fc = factorint(a), factorint(b), factorint(c)
    assert a + b == c
    assert a > 0 and b > 0 and a != b
    assert math.gcd(a, b) == 1
    assert all(is4full_factor(n) for n in (a, b, c))
    assert O * O + E * E == (u * u + v * v) ** 4
    rad = radical(fa) * radical(fb) * radical(fc)
    # Floating point is display only, never used for acceptance.
    q = math.log(c) / math.log(rad)
    print("WITNESS_FOUND")
    print(f"u={u} v={v} s={s} d={d}")
    print(f"R={R} I={I}")
    print(f"X={X} Y={Y}")
    print(f"a={a}\nb={b}\nc={c}")
    print(f"a+b-c={a+b-c} gcd(a,b)={math.gcd(a,b)} a!=b:{a!=b}")
    print(f"factor(a)={fmt_factorization(fa)}")
    print(f"factor(b)={fmt_factorization(fb)}")
    print(f"factor(c)={fmt_factorization(fc)}")
    print(f"rad(abc)={rad}")
    print(f"quality_float_display={q:.17g} quality>4/3:{q > 4/3}")


def search(limit: int) -> None:
    """Exhaust s,d odd 4-full, s>d>0, s<=limit, of the norm family."""
    start = time.monotonic()
    vals = sorted(odd4full_upto(limit))
    odd_set = set(vals)
    print(f"limit_s={limit} odd_4full_count={len(vals)}", flush=True)
    if limit <= 1_000_000:
        print(f"odd_4full_values={vals}", flush=True)
    else:
        print(f"odd_4full_min={vals[0]} odd_4full_max={vals[-1]}", flush=True)
    pairs = 0
    survivors_sd = 0
    survivors_uv = 0
    survivors_f1 = 0
    tested_f2 = 0
    for si, s in enumerate(vals):
        for d in vals[:si]:
            pairs += 1
            if math.gcd(s, d) != 1:
                continue
            survivors_sd += 1
            u = (s + d) // 2
            v = (s - d) // 2
            assert (u - v) & 1
            if math.gcd(u, v) != 1:
                raise AssertionError((s, d, u, v))
            if (u // (u & -u)) not in odd_set or (v // (v & -v)) not in odd_set:
                continue
            survivors_uv += 1
            f1 = abs(u * u - 2 * u * v - v * v)
            f2 = abs(u * u + 2 * u * v - v * v)
            if not is4full_factor(f1):
                continue
            survivors_f1 += 1
            tested_f2 += 1
            if not is4full_factor(f2):
                continue
            print(f"FULL_PARAM_HIT u={u} v={v} s={s} d={d} f1={f1} f2={f2}", flush=True)
            report_witness(u, v, s, d)
            raise SystemExit(0)
    elapsed = time.monotonic() - start
    print(
        "SEARCH_EXHAUSTED "
        f"s_limit={limit} unordered_s_d_pairs={pairs} coprime_s_d={survivors_sd} "
        f"uv_odd_parts_pass={survivors_uv} f1_pass={survivors_f1} "
        f"f2_tested={tested_f2} witnesses=0 elapsed_seconds={elapsed:.6f}",
        flush=True,
    )


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("limit", type=int, nargs="?", default=10_000)
    parser.add_argument("--controls-only", action="store_true")
    args = parser.parse_args()
    print(f"script_sha256={hashlib.sha256(Path(__file__).read_bytes()).hexdigest()}")
    controls()
    print("CONTROLS_PASS", flush=True)
    if not args.controls_only:
        search(args.limit)


if __name__ == "__main__":
    main()
