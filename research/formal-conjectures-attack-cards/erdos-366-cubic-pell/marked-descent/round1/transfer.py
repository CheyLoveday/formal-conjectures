"""Recheck the two controls directly at the final trace."""
import json
from math import gcd, isqrt, prod


def trace(x):
    a, b = 1, x
    for _ in range(22):
        a, b = b, 2 * x * b - a
    return b


def depth(n, p):
    assert n > 0 and p > 1
    e = 0
    while n % p == 0:
        n //= p
        e += 1
    return e


def check(h, failure):
    H = 6 * h**3
    L = H - 1
    assert h % 6 == 0 and depth(L, 23) == 1
    final = (trace(2 * H - 1) + 1) // 2
    F = isqrt(final // H)
    G = isqrt((final - 1) // L)
    assert H * F**2 == final and L * G**2 == final - 1
    assert gcd(H, F) == 1 and gcd(L, G) == 23
    assert depth(final - 1, 23) == 3
    assert all(failure % d for d in range(2, isqrt(failure) + 1))
    assert depth(final - 1, failure) == depth(L, failure) == 1
    assert depth(F, 47) == 2 and depth(final, 47) == 4
    assert F % 9 == 47**2 % 9 == 4
    return dict(h=h, H=H, F47=depth(F, 47), F137=depth(F, 137),
                lower_failure=failure, final_lower_depth=depth(final - 1, failure),
                final_upper_47=depth(final, 47), final_upper_137=depth(final, 137))


if __name__ == "__main__":
    assert __debug__
    rows = [check(6543204, 388234843), check(7983627804498836910420, 29)]
    assert rows[0]["H"] - 1 == prod([7, 7, 23, 388234843, 3841529803])
    assert rows[1]["F137"] == 1 and rows[1]["final_upper_137"] == 2
    print(json.dumps(rows, indent=2))
