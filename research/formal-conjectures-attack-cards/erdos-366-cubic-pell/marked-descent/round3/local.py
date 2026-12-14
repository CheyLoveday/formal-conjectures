"""Sixth-power local repairs on one lower and eight upper primes."""

from math import prod
import json

P = 97369
Q = (
    139,
    6899,
    779563,
    2759311,
    76307377,
    87197164517,
    6752602584505221497,
    321589626715598018969,
)
H0 = 72


def connector(x):
    a, b = 0, 1
    for _ in range(11):
        a, b = b, x * b - a
    return b - a


def values(h):
    H = 6 * h**3
    L = H - 1
    F = connector(4 * H - 2)
    G = connector(2 - 4 * H)
    return (h, H, L, F, G, L * G**2, H * F**2)


def depth(x, p):
    assert x
    k = 0
    while x % p == 0:
        x //= p
        k += 1
    return k


def lift(f, x, p, n):
    assert f(x) % p == 0
    derivative = ((f(x + p) - f(x)) // p) % p
    r = pow(derivative, -1, p)
    M = p
    for _ in range(n - 1):
        x = (x - (f(x) // M) * r * M) % (M * p)
        M *= p
        assert f(x) % M == 0
    return x


def row(p):
    base = values(H0)
    k = 2 if p == P else 3
    assert depth(base[k], p) == 1
    h = lift(lambda u: values(u)[k] - p**6 * base[k], H0, p, 13)
    new = values(h)
    assert new[-1] == new[-2] + 1
    depths = [depth(z, p) for z in new]
    assert depths[k] == 7
    assert depths[5:] == ([7, 0] if k == 2 else [0, 14])
    units = []
    for a, b, e in zip(base, new, depths, strict=True):
        r = depth(a, p)
        assert e >= r and (e - r) % 6 == 0
        m = p**6
        z = b // (p**e) * pow(a // (p**r), -1, m) % m
        assert z % p == 1
        root = lift(lambda t: t**6 - z, 1, p, 6)
        assert (b - pow(p, (e - r)) * a * root**6) % (p ** (e + 6)) == 0
        units.append(root)
    return [p, h, depths, units]


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("enable assertions")
    ref = values(H0)
    assert ref[2] == 23 * P and ref[3] == prod(Q) and ref[-2] + 1 == ref[-1]
    rows = [row(p) for p in (P, *Q)]
    # Approximate all selected local points, then force a failure outside the panel.
    h = H0
    M = 2**10 * 3**10 * 23**5
    for p, x, n in [(p, r, 13) for p, r, *_ in rows] + [(7, 3, 2)]:
        h += M * ((x - h) * pow(M, -1, p**n) % p**n)
        M *= p**n
    assert h % 6 == 0
    assert all(h % p**13 == r for p, r, *_ in rows)
    assert depth(6 * h**3 - 1, 23) == 1
    assert depth(6 * h**3 - 1, 7) == 1
    assert connector((2 - 24 * pow(h, 3, 7)) % 7) % 7 != 0
    print(
        json.dumps(
            dict(
                h0=H0,
                b=P,
                c=P**2,
                columns=["h", "H", "L", "F", "G", "N", "N+1"],
                reference=ref,
                rows_p_h_depths_unit_roots=rows,
                crt_h=h,
                forced_external_defect=7,
            ),
            indent=2,
        )
    )
