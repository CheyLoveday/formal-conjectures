"""Verify the cubic norm-one unit and its lower-half Hilbert controls."""

import json
from math import isqrt, prod


def unit(residue, prime):
    return (1 - 6 * residue + 3 * residue**2) % prime


def character(residue, prime):
    outcome = pow(residue, (prime - 1) // 2, prime)
    assert outcome in (1, prime - 1)
    return 1 if outcome == 1 else -1


def primes(values):
    for p in values:
        assert p >= 2 and all(p % d for d in range(2, isqrt(p) + 1))


def jacobi(a, n):
    assert n > 0 and n % 2
    result = 1
    a %= n
    while a:
        while a % 2 == 0:
            a //= 2
            if n % 8 in (3, 5):
                result = -result
        if a % 4 == n % 4 == 3:
            result = -result
        a, n = n % a, a
    return result if n == 1 else 0


def elementary_controls():
    # Compare ascending coefficients on the two sides of each identity.
    L = (-1, 0, 0, 6)
    G = (3, -6, 1)
    A = (-109, 198)
    u, v = A
    assert (
        tuple(
            (36 * G[j] if j < 3 else 0)
            + (6 * G[j - 1] if j else 0)
            + (A[j] if j < 2 else 0)
            for j in range(4)
        )
        == L
    )
    assert (u * u - 970 * u + 1, 2 * u * v - 970 * v, v * v) == tuple(
        198**2 * c for c in G
    )
    js = {h: jacobi(h * h - 6 * h + 3, 6 * h**3 - 1) for h in (2, 4, 6, 2418)}
    assert js == {2: 1, 4: 1, 6: 1, 2418: 1}
    # h=3 is an adverse check of dropping evenness.
    assert jacobi(-6, 161) == -1
    return {"even_h_controls": js, "odd_adverse_h_3": -1}


def replay():
    a, b, c = 1, -6, 3
    norm = a**3 + 6 * b**3 + 36 * c**3 - 18 * a * b * c
    assert norm == 1
    primes((7, 23, 47, 526858831))
    assert 6 * 2**3 - 1 == 47 and pow(2, -1, 47) == 24
    assert unit(24, 47) == 34 and character(34, 47) == 1
    assert [h for h in range(23) if (6 * h**3 - 1) % 23 == 0] == [3]
    assert pow(3, -1, 23) == 8 and unit(8, 23) == 7
    assert character(7, 23) == -1
    h = 2418
    L = 6 * h**3 - 1
    factors = (7, 23, 526858831)
    assert L == prod(factors)
    rows = []
    for p in factors:
        root = pow(h, -1, p)
        assert root**3 % p == 6
        residue = unit(root, p)
        rows.append(
            {
                "prime": p,
                "root": root,
                "unit_residue": residue,
                "quadratic_sign": character(residue, p),
            }
        )
    assert [r["quadratic_sign"] for r in rows] == [1, -1, -1]
    return {
        "unit_absolute_norm": norm,
        "dyadic_reference_prime": 47,
        "dyadic_reference_unit_residue": 34,
        "unit_residue_at_23": 7,
        "quadratic_sign_at_23": -1,
        "matched_h": h,
        "L": L,
        "lower_signs": rows,
        "elementary_jacobi_checks": elementary_controls(),
    }


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Enable Python assertions")
    print(json.dumps(replay(), indent=2))
