#!/usr/bin/env python3
"""Exact controls for the cube/Pell Pythagorean transfer reparametrization.

This is not a range search and makes no completeness or nonexistence claim.
All predicates used for acceptance are exact integer factorization checks.
"""
from __future__ import annotations

import argparse
from math import gcd, prod
import sympy as sp


def factor(n: int) -> dict[int, int]:
    assert n > 0
    return {int(p): int(e) for p, e in sp.factorint(n).items()}


def fmt_factor(n: int) -> str:
    f = factor(n)
    return " * ".join(f"{p}^{e}" for p, e in sorted(f.items())) if f else "1"


def powerful(n: int) -> bool:
    """Every prime occurring in n occurs with exponent at least two."""
    return n > 0 and all(e >= 2 for e in factor(n).values())


def k_full(n: int, k: int = 4) -> bool:
    return n > 0 and all(e >= k for e in factor(n).values())


def radical(n: int) -> int:
    return prod(factor(n))


def cube_square_representation(n: int) -> tuple[int, int]:
    """Return f,x with n=f^3*x^2, exactly when n is powerful.

    For p-adic exponent e=2k use x-exponent k; for e=2k+3 use
    f-exponent 1 and x-exponent k.
    """
    fac = factor(n)
    assert powerful(n)
    f = 1
    x = 1
    for p, e in fac.items():
        if e % 2:
            assert e >= 3
            f *= p
            x *= p ** ((e - 3) // 2)
        else:
            x *= p ** (e // 2)
    assert n == f**3 * x**2
    return f, x


def raw_parameters(m: int, n: int, *, require_guards: bool = True) -> dict[str, int]:
    """Construct the transfer data; the residual powerful gates are separate."""
    if require_guards and not (0 < m < n and m % 2 == n % 2 == 1 and gcd(m, n) == 1):
        raise ValueError("need 0<m<n, odd m,n, and gcd(m,n)=1")
    if (n**3 + m**3) % 2 or (n**3 - m**3) % 2:
        raise ValueError("parity defect: R and S are not integers")
    R = (n**3 + m**3) // 2
    S = (n**3 - m**3) // 2
    assert R > S > 0
    A = R**2 + S**2
    W = R**2 - S**2
    D = R**4 - S**4
    E2 = 4 * R**4 * S**4  # the square of the Pythagorean even leg E=2R^2S^2
    C = R**4 + S**4
    assert A * 2 == m**6 + n**6
    assert W == (m * n)**3
    assert D == A * W
    assert C * 8 == m**12 + 6 * m**6 * n**6 + n**12
    assert D**2 + E2 == C**2
    return {
        "m": m, "n": n, "R": R, "S": S,
        "seed_a": S**4, "seed_b": R**4,
        "A": A, "W": W, "D": D, "E2": E2, "C": C,
        "a": E2, "b": D**2, "c": C**2,
    }


def valid_witness(t: dict[str, int]) -> bool:
    a, b, c = t["a"], t["b"], t["c"]
    return (
        a > 0 and b > 0 and a != b and gcd(a, b) == 1 and a + b == c
        and k_full(a) and k_full(b) and k_full(c)
    )


def report_candidate(m: int, n: int) -> None:
    t = raw_parameters(m, n)
    print(f"CANDIDATE PARAMETERS m={m}, n={n}")
    for key in ("R", "S", "A", "W", "D", "E2", "C"):
        print(f"{key}={t[key]} = {fmt_factor(t[key])}")
    print(f"primitive guards: gcd(R,S)={gcd(t['R'], t['S'])}, "
          f"R parity={t['R'] % 2}, S parity={t['S'] % 2}")
    print(f"E2 is 4-full: {k_full(t['E2'])}")
    print(f"A powerful: {powerful(t['A'])}; C powerful: {powerful(t['C'])}")
    print(f"D powerful iff A powerful: {powerful(t['D']) == powerful(t['A'])}")
    print(f"exact witness identity: {t['a']}+{t['b']}={t['c']}: "
          f"{t['a'] + t['b'] == t['c']}")
    print(f"gcd(a,b)={gcd(t['a'], t['b'])}; distinct={t['a'] != t['b']}")
    print(f"FULL VALID WITNESS: {valid_witness(t)}")
    if valid_witness(t):
        r = radical(t["a"] * t["b"] * t["c"])
        assert r**4 <= t["a"] * t["b"] * t["c"]
        assert 4 * t["a"] * t["b"] < t["c"]**3
        print(f"rad(abc)={r}; quality={sp.log(t['c']).evalf()/sp.log(r).evalf()}")
    else:
        print("rad/quality branch: NOT_RUN (no valid candidate)")


def controls() -> None:
    print("CONTROL: cube-square representation of powerful integers")
    for value, expected in ((1, (1, 1)), (16, (1, 4)), (72, (2, 3)),
                            (2**6 * 3**4 * 5**5, (5, 2**3 * 3**2 * 5))):
        got = cube_square_representation(value)
        assert got == expected, (value, got, expected)
        f, x = got
        assert value == f**3 * x**2
        print(f"  PASS {value}={f}^3*{x}^2")
    assert not powerful(12)
    print("  PASS adverse 12=2^2*3 is not powerful")

    print("CONTROL: two 4-full legs whose sum fails")
    a, b, c = 16, 81, 97
    assert a + b == c and gcd(a, b) == 1 and a != b
    assert k_full(a) and k_full(b) and not k_full(c)
    print(f"  PASS {a}={fmt_factor(a)}, {b}={fmt_factor(b)}, "
          f"but {c}={fmt_factor(c)}")

    print("CONTROL: positive sum/fullness predicate, with coprime defect")
    k = 6
    a, b = k**4, 2 * k**4
    c = a + b
    assert c == 3 * k**4 and k_full(a) and k_full(b) and k_full(c)
    assert a != b and gcd(a, b) == k**4 != 1
    assert not (gcd(a, b) == 1 and k_full(a) and k_full(b) and k_full(c))
    print(f"  PASS {a}+{b}={c}; all 4-full, but gcd={gcd(a,b)}")

    print("CONTROL: partial primitive transfer and dropped-factor defect")
    t = raw_parameters(1, 3)
    assert (t["R"], t["S"], t["A"], t["W"]) == (14, 13, 365, 27)
    assert gcd(t["R"], t["S"]) == 1 and (t["R"] - t["S"]) % 2 == 1
    assert k_full(t["E2"])
    assert t["E2"] == 2**6 * 7**4 * 13**4
    assert t["D"]**2 + t["E2"] == t["C"]**2
    assert t["D"] == t["A"] * t["W"]
    assert powerful(t["W"]) and not powerful(t["A"]) and not powerful(t["D"])
    assert factor(t["D"])[5] == factor(t["D"])[73] == 1
    print(f"  PASS E2={t['E2']}={fmt_factor(t['E2'])} is 4-full")
    print(f"  PASS W={t['W']} is powerful but dropping A={t['A']} fails: "
          f"D={t['D']}={fmt_factor(t['D'])}")
    print(f"  C={t['C']}={fmt_factor(t['C'])}; valid_witness={valid_witness(t)}")

    print("CONTROL: parity defect")
    try:
        raw_parameters(1, 2)
    except ValueError as exc:
        assert "need" in str(exc) or "parity" in str(exc)
        print(f"  PASS rejected (1,2): {exc}; unguarded halves would be 9/2,7/2")
    else:
        raise AssertionError("opposite-parity inputs were not rejected")

    print("CONTROL: coprime defect")
    try:
        raw_parameters(3, 9)
    except ValueError as exc:
        print(f"  PASS rejected (3,9): {exc}")
    else:
        raise AssertionError("noncoprime inputs were not rejected")
    t_bad = raw_parameters(3, 9, require_guards=False)
    assert (t_bad["R"], t_bad["S"]) == (378, 351)
    assert gcd(t_bad["R"], t_bad["S"]) == 27
    assert gcd(t_bad["a"], t_bad["b"]) != 1
    print(f"  PASS raw R,S=(378,351) have gcd=27; final gcd={gcd(t_bad['a'],t_bad['b'])}")

    print("ALL CONTROLS PASSED; no full r=4 witness is asserted")


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("--candidate", nargs=2, type=int, metavar=("M", "N"))
    parser.add_argument("--controls-only", action="store_true")
    args = parser.parse_args()
    if args.candidate:
        report_candidate(*args.candidate)
    else:
        controls()
    if not args.controls_only and not args.candidate:
        report_candidate(1, 3)


if __name__ == "__main__":
    main()
