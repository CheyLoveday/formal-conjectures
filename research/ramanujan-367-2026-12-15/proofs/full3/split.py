"""Projective residue test at 3 for the quartic two-pole obstruction."""
from itertools import product
import json


def mul(f, g):
    # Gaussian integer polynomials, ascending coefficients, reduced modulo 9.
    out = [(0, 0)] * (len(f) + len(g) - 1)
    for r, (a, b) in enumerate(f):
        for s, (c, d) in enumerate(g):
            x, y = out[r+s]
            out[r+s] = ((x+a*c-b*d) % 9, (y+a*d+b*c) % 9)
    return out


def neg(a):
    return (-a[0], -a[1])


def central(a, b, c):
    one = (1, 0)
    q = mul(mul([one, neg(a)], [neg(b), one]),
            mul([neg(one), one], [neg(c), one]))
    q3 = mul(mul(q, q), q)
    return mul(q3, q3)[12]


def verify():
    residues = list(product(range(3), repeat=2))
    zero = (0, 0)
    one = (1, 0)
    # T(T-1)^2 and (T-1)^4 give binomial coefficients 924 and 2704156.
    assert central(zero, zero, one) == (924 % 9, 0)
    assert central(one, one, one) == (2704156 % 9, 0)
    assert central(zero, zero, zero) == (1, 0)  # T^2 (T-1)
    counts = [0, 0, 0]
    for a, b, c in product(residues, repeat=3):
        u, v = central(a, b, c)
        counts[0] += 1
        counts[1] += (u % 3 == v % 3 == 0)
        counts[2] += (u == v == 0)
    assert counts[0] == 729 and counts[1] > 0 and counts[2] == 0
    return dict(triples=counts[0], zero_mod_3=counts[1], zero_mod_9=counts[2])


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Enable assertions")
    print(json.dumps(verify(), indent=2))
