"""Exact checks for the unramified cubic obstruction and marked local example."""

import json
from math import isqrt


def prime(p):
    return p > 1 and all(p % i for i in range(2, isqrt(p) + 1))


def polynomial(c, t):
    return t**3 + 5 * t + c


def Q(d, h):
    """Q_d(S) at S=12 h^3-1."""
    a, b = 0, 1
    for _ in range(d // 2):
        a, b = b, (24 * h**3 - 2) * b - a
    return b - a


def first_degree(p, h):
    """Order via z^2-Xz+1, testing all possible odd d0 with z^d0=-1."""
    X = 24 * h**3 - 2
    assert (X**2 - 4) % p
    a, b = 1, 0
    for i in range(1, p + 2):
        a, b = -b % p, (a + b * X) % p
        if (a, b) == (p - 1, 0):
            return i if i % 2 else None
        if (a, b) == (1, 0):
            return None
    raise ValueError("Invalid order")


def unit_case(B, p):
    # h=4 at p=5 preserves the obstruction to trace degree 3.
    h, u = next(
        (h, u)
        for h in ([4] if p == 5 else range(1, p))
        for u in range(1, p)
        if (6 * h**3 - 1 - B * u**2) % p == 0
    )
    d = first_degree(p, h)
    assert all(
        (Q(j, h) % p == 0) == (d is not None and j % d == 0)
        for j in range(1, 3 * (p + 1), 2)
    )
    h0 = h
    if d:
        lifts = [h + i * p for i in range(p) if Q(d, h + i * p) % p**2 == 0]
        (h,) = lifts
        assert Q(d, h0) % p == 0
        assert all(Q(j * d, h) % p**2 == 0 for j in (1, 3, 5))
    # Hensel lifting the same u residue after the adjustment.
    us = [
        u + i * p for i in range(p) if (6 * h**3 - 1 - B * (u + i * p) ** 2) % p**2 == 0
    ]
    assert len(us) == 1
    return [p, h0, u, d, h, us[0]]


def root_case(B, p, u):
    """Simple cube lift, with four p-adic digits retained."""
    h = next(j for j in range(1, p) if (6 * j**3 - 1 - B * u**2) % p == 0)
    root = h
    for i in range(1, 4):
        shift = (6 * h**3 - 1 - B * u**2) // p**i
        h += p**i * (-shift * pow(18 * h**2, -1, p) % p)
    assert (6 * h**3 - 1 - B * u**2) % p**4 == 0
    assert Q(23, h) % p == 1
    L = 6 * h**3 - 1
    v = next(j for j in range(4) if L % p ** (j + 1))
    assert v == (2 if p == 7 else 1 if u == 1 else 3)
    return [p, u, root, h, v]


def main():
    c = 213
    B = 4 * 5**3 + 27 * c**2
    b = 53281
    assert B == 23 * b and prime(23) and prime(b) and b != 23
    assert c % 6 == 3 and B % 24 == 23
    assert [polynomial(c, x) % 2 for x in range(2)] == [1, 1]
    assert [polynomial(c, x) % 3 for x in range(3)] == [0, 0, 0]
    assert c % 5 and c % 23 in (6, 17)
    step = 2 * 3 * 5 * 23**2
    assert step == 15870 and B % 23**2
    assert (6 * 4**3 - 1 - B) % 8 == 0
    assert (6 * 3**3 - 1 - B) % 3 == 0
    assert (12 * 4**3 - 1) % 5 == 2
    assert {(4 * x**3 - 3 * x) % 5 for x in range(5)} == {0, 1, 4}
    small = [p for p in range(5, 101) if prime(p) and p not in (7, 23)]
    rows = [unit_case(B, p) for p in small]
    assert rows[0][:4] == [5, 4, 1, None]
    cube_rows = [root_case(B, p, u) for p, u in [(7, 7), (23, 1), (23, 23), (b, b)]]
    # A genuine simple connector zero must be repaired somewhere in the tests.
    assert any(d and Q(d, h) % p**2 for p, h, _, d, _, _ in rows)
    return {
        "C": c,
        "progression_step": step,
        "B": B,
        "b": b,
        "cube_lifts_p_u_h1_h4_lower_depth": cube_rows,
        "unit_lifts_p_h1_u1_d0_h2_u2": rows,
    }


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Enable Python assertions")
    print(json.dumps(main(), indent=2))
