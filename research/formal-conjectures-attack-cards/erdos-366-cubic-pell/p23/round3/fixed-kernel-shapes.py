"""Verify the cubic and quadratic coefficient bounds for q = F(646)."""

from functools import cache
from math import gcd, isqrt, prod
import json

F = (1, -6, -15, 35, 35, -56, -28, 36, 9, -10, -1, 1)
Q = 8163464078754032316632794368121
SHORT_PANEL = (47, 137, 139, 229, 277)
BOUND = 1492801


def evaluate(coefficients, x, modulus=0):
    y = 0
    for c in reversed(coefficients):
        y = y * x + c
        if modulus:
            y %= modulus
    return y


def prime(p):
    return p >= 2 and all(p % d for d in range(2, isqrt(p) + 1))


def certify_q():
    factors = {
        2: 3,
        3: 1,
        5: 1,
        7: 1,
        13: 1,
        17: 1,
        19: 1,
        23: 1,
        43: 1,
        47: 1,
        647: 1,
        683: 1,
        2927: 1,
        19031: 1,
        2022767: 1,
    }
    assert Q == evaluate(F, 646) and prod(p**m for p, m in factors.items()) == Q - 1
    assert all(prime(p) for p in factors)
    assert pow(11, Q - 1, Q) == 1
    assert all(gcd(pow(11, (Q - 1) // p, Q) - 1, Q) == 1 for p in factors)
    # For every prime divisor r of Q, the order of 11 mod r is Q-1.
    # Thus r is at least Q, proving that Q is prime.
    return {"q": Q, "lucas_base": 11, "q_minus_one": factors}


@cache
def roots(p):
    rs = [r for r in range(p) if evaluate(F, r, p) == 0]
    assert len(set(rs)) == 11
    assert sorted((2 - r * r) % p for r in rs) == rs
    return rs


@cache
def on_cover(p, j):
    rs = roots(p)
    conjugate = rs[:]
    for _ in range(j):
        conjugate = [(2 - r * r) % p for r in conjugate]
    denominator = [(646 - r) % p for r in conjugate]
    assert all(denominator)
    squares = {k * k % p for k in range(p)}
    # Multiplication by the denominator gives the same quadratic
    # character as division by it. The zero numerator is admissible.
    return {
        x
        for x in range(p)
        if all((x - r) * d % p in squares for r, d in zip(rs, denominator))
    }


@cache
def on_cube(p, c):
    return {(4 * c * h**3 - 2) % p for h in range(p)}


def c_sieve():
    cs = [c for c in range(1, 24) if all(c % d**3 for d in range(2, c + 1))]
    assert len(cs) == 21
    pairs = [(c, j) for c in cs for j in range(11)]
    stages = []
    for p in SHORT_PANEL:
        pairs = [(c, j) for c, j in pairs if on_cube(p, c) & on_cover(p, j)]
        stages.append({"p": p, "remaining_pairs": pairs[:]})
    assert [len(stage["remaining_pairs"]) for stage in stages] == [42, 21, 5, 2, 1]
    assert pairs == [(6, 0)]
    return stages


def b_sieve():
    panel = [p for p in range(2, 1000) if p % 46 in (1, 45) and prime(p)]
    forced = {}
    for p in panel:
        xs = on_cube(p, 6) & on_cover(p, 0)
        assert xs == {646 % p}
        forced[p] = next(iter(xs))
    # At q the chosen generator 646-alpha vanishes only in the component
    # alpha -> 646. Exhibit all roots using the Frobenius generator.
    rs = [646]
    for _ in range(10):
        rs.append((2 - rs[-1] ** 2) % Q)
    assert len(set(rs)) == 11 and (2 - rs[-1] ** 2) % Q == rs[0]
    assert all(evaluate(F, r, Q) == 0 for r in rs)
    assert [r for r in rs if (646 - r) % Q == 0] == [646]
    forced[Q] = 646

    squarefree = bytearray(b"\x01") * (BOUND + 1)
    for d in range(2, isqrt(BOUND) + 1):
        if prime(d):
            step = d * d
            squarefree[step::step] = bytes(BOUND // step)
    bs = [b for b in range(1, BOUND + 1, 24) if b % 23 and squarefree[b]]
    before = len(bs)
    stages = []
    for p in (*panel, Q):
        # When p is one of these primes the forced numerator is 644.
        # Thus b*u^2 = 7 mod p with both sides nonzero.
        assert (forced[p] - 2) % p == 644 % p and 644 % p
        bs = [b for b in bs if pow(7 * b % p, (p - 1) // 2, p) == 1]
        stages.append({"p": p, "count": len(bs), "least": min(bs)})
    assert stages[-2]["least"] == 729457 and bs == [BOUND]
    # At every prime dividing b, 6*h^3 = 1 mod p. Check the first coefficient
    # that passes the entire auxiliary panel against this separate condition.
    assert prime(BOUND) and BOUND % 3 == 1
    obstruction = pow(6, (BOUND - 1) // 3, BOUND)
    assert obstruction == 54380
    return {
        "bound": BOUND,
        "eligible_before_prime_characters": before,
        "forced_X_mod_p": forced,
        "prime_character_stages": stages,
        "last_coefficient_prime": True,
        "six_cubic_character_at_last": obstruction,
    }


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run without Python optimization")
    result = {
        "primality": certify_q(),
        "c_stages": c_sieve(),
        "b_sieve": b_sieve(),
        "represented_control": {
            "X": 646,
            "S": 323,
            "H": 162,
            "h": 3,
            "L": 161,
            "b": 7,
            "u": 1,
        },
    }
    assert 646 == 4 * 6 * 3**3 - 2 == 4 * 23 * 7 + 2
    print(json.dumps(result, indent=2))
