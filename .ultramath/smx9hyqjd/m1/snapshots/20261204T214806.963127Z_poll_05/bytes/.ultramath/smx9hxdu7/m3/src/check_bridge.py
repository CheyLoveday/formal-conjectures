#!/usr/bin/env python3
"""Exact controls for the coupled Jacobian/square-cover bridge.

This is not a search and reports no coverage bound.  It deliberately includes
non-witnesses so that every valuation and coprimality guard is exercised.
"""
from fractions import Fraction
from math import gcd


def factorint(n):
    """Independent trial-division factorization of a positive exact integer."""
    if not isinstance(n, int) or n <= 0:
        raise ValueError(f"factorint expects a positive integer, got {n!r}")
    out = {}
    while n % 2 == 0:
        out[2] = out.get(2, 0) + 1
        n //= 2
    p = 3
    while p * p <= n:
        while n % p == 0:
            out[p] = out.get(p, 0) + 1
            n //= p
        p += 2
    if n > 1:
        out[n] = out.get(n, 0) + 1
    return out


def product(facs):
    ans = 1
    for p, e in facs.items():
        ans *= p**e
    return ans


def bad_valuation(n, r):
    if n <= 0:
        return ("nonpositive", n)
    for p, e in factorint(n).items():
        if e < r:
            return (p, e)
    return None


def full(n, r=4):
    return n > 0 and bad_valuation(n, r) is None


def odd4(n):
    """Every odd prime divisor occurs to exponent at least four."""
    return n > 0 and all(p == 2 or e >= 4 for p, e in factorint(n).items())


def powerful(n):
    return full(n, 2)


def fg_legs(f, g, S):
    assert f > 0 and g > f and S > 0 and f + g == S * S
    T = g - f
    H = f * f + 6 * f * g + g * g
    a = 16 * f * g * S**4
    b = T**4
    c = H * H
    # The raw polynomial identity is deliberately checked independently of
    # all hypotheses, including opposite parity and coprimality.
    assert a + b == c
    return {"f": f, "g": g, "S": S, "T": T, "H": H,
            "A": f * g, "a": a, "b": b, "c": c}


def fmt(n):
    facs = factorint(n)
    return f"{n}=" + "*".join(f"{p}^{e}" for p, e in facs.items())


def check_positive_predicates():
    for n in (16, 81, 2**4 * 3**5):
        assert full(n), n
    for n in (2, 4, 8, 2**4 * 3**3):
        assert not full(n), n
    assert powerful(72)       # 72 = 3^2 * 2^3 = m^2 n^3, m=3,n=2
    assert 3**2 * 2**3 == 72
    assert full(3**4 * 2**6)  # the corresponding square is 4-full
    assert not powerful(24)   # 3 has exponent 1
    assert not powerful(113)  # prime, not a powerful square root
    print("PASS predicate positive/adverse controls: 16,81,2^4*3^5; 2,4,8,2^4*3^3; 72/24/113")


def check_near_miss():
    q = fg_legs(1, 8, 3)
    assert q["H"] == 113
    assert (q["a"], q["b"], q["c"]) == (10368, 2401, 12769)
    assert q["S"] % 2 == 1 and q["T"] % 2 == 1
    assert (q["f"] - q["g"]) % 2 != 0
    assert gcd(q["f"], q["g"]) == 1
    assert gcd(q["A"], q["S"]) == gcd(q["T"], q["A"] * q["S"]) == 1
    assert odd4(q["A"])
    assert full(q["a"]) and full(q["b"]) and not full(q["c"])
    assert bad_valuation(q["c"], 4) == (113, 2)
    assert gcd(q["a"], q["b"]) == 1 and q["a"] != q["b"]
    assert factorint(q["a"]) == {2: 7, 3: 4}
    assert factorint(q["b"]) == {7: 4}
    assert factorint(q["c"]) == {113: 2}
    print("PASS coprime two-leg near miss: 10368+2401=12769; a=2^7*3^4, b=7^4, c=113^2")
    print("EXPECTED_REJECT sum valuation (113,2); H=113 is not powerful; no candidate emitted")

    dropped = q["a"] // 16
    assert dropped == 648 and dropped + q["b"] == 3049
    assert dropped + q["b"] != q["c"]
    print("PASS dropped-factor rejection: dropping 16 gives 648+2401=3049 != 12769")
    return q


def check_parity_defect():
    q = fg_legs(1, 3, 2)
    assert (q["a"], q["b"], q["c"]) == (768, 16, 784)
    assert (q["f"] - q["g"]) % 2 == 0  # defective: same parity
    assert q["a"] % 2 == q["b"] % 2 == 0
    assert gcd(q["a"], q["b"]) == 16
    assert not odd4(q["A"])
    print("PASS parity/coprime defect rejection: 768+16=784, both summands even, gcd=16")


def jac_forward(A, U, V):
    assert U and V * V == A * U**4 + 1
    X = 2 * (V + 1) / U**2
    Z = 4 * (V + 1) / U**3
    assert Z * Z == X**3 - 4 * A * X
    return X, Z


def jac_inverse(A, X, Z):
    assert Z and Z * Z == X**3 - 4 * A * X
    U = 2 * X / Z
    V = Fraction(X * X + 4 * A, X * X - 4 * A)
    assert V * V == A * U**4 + 1
    return U, V


def check_jacobian(q):
    A = q["A"]
    U = Fraction(2 * q["S"], q["T"])
    V = Fraction(q["H"], q["T"] ** 2)
    X, Z = jac_forward(A, U, V)
    assert (X, Z) == (q["S"] ** 2, q["S"] * q["T"])
    assert jac_inverse(A, X, Z) == (U, V)
    assert (A, U, V, X, Z) == (8, Fraction(6, 7), Fraction(113, 49), 9, 21)
    assert Z * Z == X**3 - 4 * A * X == 441
    print("PASS exact Jacobian round trip: A=8, (U,V)=(6/7,113/49) <-> (X,Z)=(9,21)")
    print("PASS descended point relation: 21^2=9^3-4*8*9; X=S^2=9,Z=ST=21")


def check_square_cover():
    m, n, S = 35, 12, 37
    assert m * m + n * n == S * S
    assert gcd(m, n) == 1 and (m - n) % 2 != 0
    T = m * m - 2 * m * n - n * n
    F = m * m + 2 * m * n - n * n
    assert (T, F) == (241, 1921) and T > 0
    f, g = n * (m + n), m * (m - n)
    assert (f, g) == (564, 805)
    assert g - f == T and f + g == S * S
    assert gcd(f, g) == 1 and (f - g) % 2 != 0
    assert f * g == m * n * (m * m - n * n)
    q = fg_legs(f, g, S)
    assert q["H"] == F * F
    a = 16 * m * n * (m * m - n * n) * S**4
    b, c = T**4, F**4
    assert (a, b, c) == (q["a"], q["b"], q["c"])
    assert a + b == c
    assert gcd(a, b) == 1 and a != b
    assert full(c)  # a fourth power, even though the first leg fails
    assert factorint(F) == {17: 1, 113: 1}
    assert factorint(c) == {17: 4, 113: 4}
    assert not odd4(f * g)
    assert bad_valuation(a, 4) == (3, 1)
    assert factorint(f * g) == {2: 2, 3: 1, 5: 1, 7: 1, 23: 1, 47: 1}
    print("PASS square-cover identity at (m,n,S)=(35,12,37): T=241,F=1921")
    print(f"PASS fourth-power sum factorization: {fmt(c)}")
    print("EXPECTED_REJECT first leg: Odd4(mn(m^2-n^2)) fails; earliest bad valuation (3,1); no candidate emitted")


def main():
    check_positive_predicates()
    q = check_near_miss()
    check_parity_defect()
    check_jacobian(q)
    check_square_cover()
    print("RAD_QUALITY NOT_RUN: no witness candidate")
    print("TARGET_LEAN_NONEMPTY NOT_RUN: no witness candidate")
    print("ALL_CHECKS_PASSED; witness_count=0; no search/completeness claim")


if __name__ == "__main__":
    main()
