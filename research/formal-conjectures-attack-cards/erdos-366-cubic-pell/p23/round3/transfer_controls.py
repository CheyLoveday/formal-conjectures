"""Regenerate the degree-23 transfer and marked local controls with Python 3."""

from itertools import count
from math import comb, isqrt, prod
import json


F = (1, -6, -15, 35, 35, -56, -28, 36, 9, -10, -1, 1)
DF = tuple(i * c for i, c in enumerate(F) if i)
D = 1657


def horner(coefficients, x, mod=None):
    value = 0
    for coefficient in reversed(coefficients):
        value = value * x + coefficient
        if mod is not None:
            value %= mod
    return value


def P(h, mod=None):
    return horner(F, 4 * h**3 - 2, mod)


def derivative(h, mod):
    return 12 * h * h * horner(DF, 4 * h**3 - 2, mod) % mod


def cheb(n, x, mod=None):
    a, b = 1, x
    for _ in range(n):
        a, b = b, 2 * x * b - a
        if mod is not None:
            a, b = a % mod, b % mod
    return a


def v(n, prime):
    assert n
    total = 0
    while n % prime == 0:
        total += 1
        n //= prime
    return total


def factors(n):
    result = []
    for p in range(2, isqrt(n) + 1):
        while n % p == 0:
            result.append(p)
            n //= p
    if n > 1:
        result.append(n)
    return result


def prime(n):
    return n > 1 and factors(n) == [n]


def character(x, p):
    c = pow(x % p, (p - 1) // 2, p)
    return -1 if c == p - 1 else c


def lift(h, p, exponent, target):
    assert (P(h, p) - target) % p == 0
    inv = pow(derivative(h, p), -1, p)
    mod = p
    for _ in range(1, exponent):
        error = (P(h, mod * p) - target) % (mod * p)
        assert error % mod == 0
        h = h - mod * (error // mod * inv % p)
        mod *= p
        h %= mod
        assert (P(h, mod) - target) % mod == 0
    return h


def crt(choices):
    m = prod(mod for mod, _ in choices)
    value = sum((m // mod) * pow(m // mod, -1, mod) * res for mod, res in choices) % m
    assert all((value - res) % mod == 0 for mod, res in choices)
    return value


def base_checks():
    assert [horner(F, x) for x in [-2, -1, 0, 1, 2]] == [-23, 1, 1, 1, 1]
    assert all(
        (coefficient - comb(11, i) * 2 ** (11 - i)) % 23 == 0
        for i, coefficient in enumerate(F)
    )
    assert all(horner(F, 2 * s, 24) == 1 for s in range(1, 25, 2))
    for s in range(2 * 23**2):
        q = horner(F, 2 * s, 23**2)
        assert (q % 23 == 0) == ((s + 1) % 23 == 0)
        if q % 23 == 0:
            assert q == 23**2 - 23
    for s in range(-20, 21):
        assert (s + 1) * horner(F, 2 * s) ** 2 == cheb(23, s) + 1
    kernels = {}
    for residue in [1, 505, 551]:
        rejected = {}
        for d in count(residue, 552):
            if d == 1:
                continue
            f = factors(d)
            if len(set(f)) == len(f) and all(p % 46 in (1, 45) for p in f):
                kernels[str(residue)] = {"first": d, "factors": f, "rejected": rejected}
                break
            rejected[str(d)] = f
    assert [kernels[str(r)]["first"] for r in [1, 505, 551]] == [1657, 1609, 1103]
    return kernels


def finite_nonsquare_checks():
    witnesses = {}
    for p in range(5, 1090):
        if not prime(p) or p == 23 or character(D, p) != -1:
            continue
        h = next(h for h in range(p) if character(P(h, p), p) == -1)
        assert (pow(h, 3, p) - 1) % p and character(P(h, p) * pow(D, -1, p), p) == 1
        witnesses[str(p)] = h
    assert len(witnesses) == 99
    return witnesses


def marked_panel():
    assert prime(D) and P(81, D) == 0 and derivative(81, D) != 0
    rows = []
    h_choices = []
    z_choices = []
    for p, k, h in [
        (2, 8, 2),
        (3, 4, 3),
        (5, 3, 5),
        (13, 2, 4),
        (23, 2, 24),
        (D, 4, 81),
    ]:
        mod = p**k
        if p == D:
            h = lift(h, p, k, D**3)
            z = D
        else:
            z = next(a for a in range(mod) if (D * a * a - P(h, mod)) % mod == 0)
        assert (D * z * z - P(h, mod)) % mod == 0
        h_choices.append((mod, h))
        z_choices.append((mod, z))
        rows.append({"prime": p, "power": k, "h_mod": h, "z_mod": z})
    h = crt(h_choices + [(49, 8)])
    z = crt(z_choices)
    S = 2 * h**3 - 1
    L, H = (S - 1) // 2, (S + 1) // 2
    Q = horner(F, 2 * S)
    lower = L * horner(F, -2 * S) ** 2
    upper = H * Q**2
    assert lower + 1 == upper and upper == (cheb(23, S) + 1) // 2
    assert v(H, 2) == 3 and v(L, 23) == 1 and v(lower, 23) == 3
    assert v(Q, D) == 3 and v(upper, D) == 6
    assert v(L, 7) == v(lower, 7) == 1
    assert Q != D * z * z
    for row in rows:
        p = row["prime"]
        assert (Q - D * z * z) % p ** row["power"] == 0
        a, b = v(lower, p), v(upper, p)
        assert a != 1 and b not in {1, 2}
        row.update({"lower_depth": a, "upper_depth": b})
    return {"h": h, "z": z, "hidden_lower_defect": 7, "rows": rows}


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Enable Python assertions")
    result = {
        "kernel_residues_mod_552": base_checks(),
        "small_inert_prime_witnesses": finite_nonsquare_checks(),
        "marked_crt_control": marked_panel(),
    }
    print(json.dumps(result, indent=2, sort_keys=True))
