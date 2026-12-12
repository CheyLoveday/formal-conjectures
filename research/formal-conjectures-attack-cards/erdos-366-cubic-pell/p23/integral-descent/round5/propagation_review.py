"""Direct Chebyshev traces and norm checks for repeated and mixed degrees."""

import json
from math import gcd, isqrt


def upper(S, n):
    a, b = 1, S
    for _ in range(n):
        a, b = b, 2 * S * b - a
    return (a + 1) // 2


def val(n, p):
    assert n > 0
    e = 0
    while n % p == 0:
        n //= p
        e += 1
    return e


def detected(B, p):
    assert all(p % j for j in range(2, isqrt(p) + 1))
    assert pow(-B, (p - 1) // 2, p) == 1
    assert all(
        isqrt(4 * p - B * y * y) ** 2 != 4 * p - B * y * y
        for y in range(1 + isqrt(4 * p // B))
    )


def case(B, u, m, steps):
    assert B in (31, 59)
    forms = []
    for a in range(1, isqrt(B // 3) + 1):
        for b in range(1 - a, a + 1):
            c, r = divmod(B + b * b, 4 * a)
            if r == 0 and (a < c or (a == c and b >= 0)):
                forms.append([a, b, c])
    assert len(forms) == 3
    H = 1 + B * u * u
    S = 2 * H - 1
    layers = {}
    for d in range(3, m + 1, 2):
        if m % d:
            continue
        n, r = divmod(upper(S, d), H)
        assert r == 0 and isqrt(n) ** 2 == n
        n = isqrt(n)
        for e, z in layers.items():
            if d % e == 0:
                assert n % z == 0
                n //= z
        layers[d] = n
    table = []
    for d, p, q in steps:
        detected(B, p)
        detected(B, q)
        assert gcd(2 * B * u, p * q) == 1
        assert val(layers[d], p) == 1 and val(layers[d], q) == 1
        a, b = 1, 0
        # Powers of w modulo w^2-2 S w+1 in the quadratic residue algebra.
        for j in range(1, d + 1):
            a, b = (-b) % q, (a + 2 * S * b) % q
            assert ((a, b) == (q - 1, 0)) == (j == d)
        assert (q - 1) % (2 * d) == 0 or (q + 1) % (2 * d) == 0
        depth = val(upper(S, m), q)
        assert depth == 2 + 2 * val(m, q)
        table.append([d, p, q, depth])
    if B == 59 and u == 2:
        assert val(layers[3], 3) == 3 and val(layers[9], 3) == 1
    return dict(
        B=B,
        u=u,
        H=H,
        m=m,
        forms=forms,
        layers=layers,
        degree_inherited_private_final_depth=table,
    )


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Enable Python assertions")
    print(
        json.dumps(
            [
                case(31, 2, 25, [(5, 5, 59), (25, 5, 101)]),
                case(59, 8, 15, [(3, 3, 5), (15, 5, 3541)]),
                case(59, 2, 9, [(9, 3, 359)]),
            ],
            indent=2,
        )
    )
