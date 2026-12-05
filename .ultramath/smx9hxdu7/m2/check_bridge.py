#!/usr/bin/env python3
"""Exact checks for the sixth-Gaussian/Pell bridge.

This is a deterministic transport/control script, not an exhaustive search.
All number-theoretic acceptance decisions use integer arithmetic. Sympy is
used only to obtain prime factorizations, which are checked by exact
reconstruction and independently by PARI/GP in factor_checks.gp.
"""
from __future__ import annotations

import json
import math
from typing import Dict, Tuple

from sympy import factorint, isprime

R = 4


def reconstruct(f: Dict[int, int]) -> int:
    n = 1
    for p, e in sorted(f.items()):
        assert isprime(p), (p, "not prime")
        assert isinstance(e, int) and e > 0
        n *= p ** e
    return n


def factors(n: int) -> Dict[int, int]:
    assert n > 0
    f = {int(p): int(e) for p, e in factorint(n).items()}
    assert reconstruct(f) == n
    return f


def fmt_factor(f: Dict[int, int]) -> str:
    if not f:
        return "1"
    return " * ".join(f"{p}^{e}" for p, e in sorted(f.items()))


def defects(n: int, r: int = R) -> list[Tuple[int, int]]:
    return [(p, e) for p, e in sorted(factors(n).items()) if e < r]


def full(n: int, r: int = R) -> bool:
    return n > 0 and not defects(n, r)


def rad(f: Dict[int, int]) -> int:
    return math.prod(f)


def gaussian_power(u: int, v: int, n: int) -> Tuple[int, int]:
    """Exact (u+i v)^n; no floating-point complex arithmetic."""
    x, y = 1, 0
    for _ in range(n):
        x, y = x * u - y * v, x * v + y * u
    return x, y


def quality(a: int, b: int, c: int) -> str:
    """Display-only ABC quality; decisions never use this floating value."""
    f = factors(a * b * c)
    return f"{math.log(c) / math.log(rad(f)):.12f}"


def report_abc(label: str, a: int, b: int, c: int) -> dict:
    assert c == a + b
    fa, fb, fc = factors(a), factors(b), factors(c)
    abc_f = factors(a * b * c)
    out = {
        "label": label,
        "a": str(a), "b": str(b), "c": str(c),
        "a_factorization": fmt_factor(fa),
        "b_factorization": fmt_factor(fb),
        "c_factorization": fmt_factor(fc),
        "a_defects": defects(a), "b_defects": defects(b), "c_defects": defects(c),
        "gcd_a_b": math.gcd(a, b), "distinct_a_b": a != b,
        "a_full": full(a), "b_full": full(b), "c_full": full(c),
        "rad_abc": str(rad(abc_f)),
        "rad4_le_abc": rad(abc_f) ** R <= a * b * c,
        "4abc_lt_c3": 4 * a * b * c < c ** 3,
        "quality_logc_lograd": quality(a, b, c),
    }
    print(json.dumps(out, indent=2))
    return out


def pell_branch(n: int) -> dict:
    """r+v*sqrt(3)=(2+sqrt(3))^n, u=r+2v, hence K=1."""
    assert n >= 1
    r, v = 1, 0
    for _ in range(n):
        r, v = 2 * r + 3 * v, r + 2 * v
    assert r * r - 3 * v * v == 1
    u = r + 2 * v
    z = u * u + v * v
    A = u * u - v * v
    K = u * u - 4 * u * v + v * v
    L = u * u + 4 * u * v + v * v
    RR = 3 * u * u - v * v
    S = u * u - 3 * v * v
    X = A * L
    Y = 2 * u * v * RR * S
    gx, gy = gaussian_power(u, v, 6)
    general_x = A * K * L
    assert K == 1
    assert (X, Y) == (gx, gy)
    assert general_x * general_x + Y * Y == z ** 6
    assert L == 2 * z - 1
    assert math.gcd(u, v) == 1
    assert (u - v) % 2 == 1
    assert X > 0 and Y > 0 and (X - Y) % 2 == 1
    assert math.gcd(X, Y) == 1
    assert math.gcd(X * Y, z) == 1
    assert X != Y
    M, m = max(X, Y), min(X, Y)
    a, b, c = (M - m) ** 4, 8 * X * Y * z ** 6, (M + m) ** 4
    assert c == a + b
    assert (M - m) % 2 == 1
    assert math.gcd(a, b) == 1
    assert a != b
    v2b = factors(b).get(2, 0)
    assert v2b == 4 + factors(u * v).get(2, 0)
    odd_condition = (
        all(e >= 4 for p, e in factors(X).items() if p != 2)
        and all(e >= 4 for p, e in factors(u * v * RR * S).items() if p != 2)
    )
    assert odd_condition == all(e >= 4 for p, e in factors(b).items() if p != 2)
    return {"n": n, "r": r, "v": v, "u": u, "z": z,
            "A": A, "K": K, "L": L, "R": RR, "S": S,
            "X": X, "Y": Y, "a": a, "b": b, "c": c,
            "odd_condition": odd_condition}


def main() -> None:
    print("=== Deterministic sixth-Gaussian/Pell transport ===")
    d = pell_branch(1)
    print(json.dumps({k: str(v) if isinstance(v, int) else v
                      for k, v in d.items() if k not in {"a", "b", "c"}}, indent=2))
    assert (d["r"], d["v"], d["u"]) == (2, 1, 4)
    assert d["X"] == 495 and factors(d["X"]) == {3: 2, 5: 1, 11: 1}
    assert d["Y"] == 4888 and factors(d["Y"]) == {2: 3, 13: 1, 47: 1}
    assert d["z"] == 17
    near = report_abc("pell_n1_two_power_legs_middle_defective",
                      d["a"], d["b"], d["c"])
    assert near["a_full"] and near["c_full"] and not near["b_full"]
    assert near["gcd_a_b"] == 1 and near["distinct_a_b"]
    assert near["a_factorization"] == "23^4 * 191^4"
    assert near["c_factorization"] == "7^4 * 769^4"
    assert near["b_factorization"] == "2^6 * 3^2 * 5^1 * 11^1 * 13^1 * 17^6 * 47^1"
    assert near["b_defects"] == [(3, 2), (5, 1), (11, 1), (13, 1), (47, 1)]
    assert not d["odd_condition"]

    print("=== Dropped-factor control: omit Z^6 from b ===")
    b_dropped = 8 * d["X"] * d["Y"]
    assert d["a"] + b_dropped != d["c"]
    print(json.dumps({"a": str(d["a"]), "b_dropped": str(b_dropped),
                      "c": str(d["c"]),
                      "c_minus_a_minus_b_dropped": str(d["c"] - d["a"] - b_dropped),
                      "identity_passes": d["a"] + b_dropped == d["c"]}, indent=2))

    print("=== Fullness-positive but parity/coprime-adverse common scaling ===")
    Xs, Ys = 20, 10
    Ns = Xs * Xs + Ys * Ys
    aa, bb, cc = (Xs - Ys) ** 4, 8 * Xs * Ys * Ns, (Xs + Ys) ** 4
    scaled = report_abc("common_scale_full_but_not_coprime", aa, bb, cc)
    assert aa == 10000 and bb == 800000 and cc == 810000
    assert scaled["a_full"] and scaled["b_full"] and scaled["c_full"]
    assert scaled["gcd_a_b"] == 10000
    assert Xs % 2 == 0 and Ys % 2 == 0 and math.gcd(Xs, Ys) == 10
    assert scaled["b_factorization"] == "2^8 * 5^5"

    print("=== Two-leg near miss whose sum fails ===")
    sum_fail = report_abc("two_full_legs_but_sum_97_fails", 16, 81, 97)
    assert sum_fail["a_full"] and sum_fail["b_full"] and not sum_fail["c_full"]
    assert sum_fail["gcd_a_b"] == 1 and sum_fail["distinct_a_b"]
    assert sum_fail["c_defects"] == [(97, 1)]

    print("=== Checker unit controls ===")
    assert full(1)
    assert full(2**4 * 3**5 * 5**8)
    assert not full(2**3 * 3**5)
    assert defects(2**3 * 3**4 * 5**2) == [(2, 3), (5, 2)]
    print(json.dumps({"vacuous_one": full(1),
                      "positive_full_product": True,
                      "valuation_1_2_3_rejection": True}, indent=2))
    print("ALL_ASSERTIONS_PASSED")
    print("NO_WITNESS: the required odd-prime condition is unresolved, not disproved.")


if __name__ == "__main__":
    main()
