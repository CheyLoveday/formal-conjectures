"""Reduced-form counts and parity controls for the power obstruction."""

from math import gcd, isqrt
import json


def class_number(D):
    return sum(
        rem == 0 and c >= a and (c > a or b >= 0) and gcd(a, b, c) == 1
        for a in range(1, isqrt(-D // 3) + 1)
        for b in range(1 - a, a + 1)
        for c, rem in [divmod(b * b - D, 4 * a)]
    )


def main():
    expected = {23: (3, 3), 26: (6, 6), 38: (6, 6), 59: (3, 9), 83: (3, 9), 107: (3, 9)}
    for B, pair in expected.items():
        D = -B if B % 4 == 3 else -4 * B
        assert (class_number(D), class_number(-4 * B)) == pair
    for B in (59, 83, 107):
        assert B % 8 == 3 and B > 27 and (-B) % 3 == 1
        assert 27 != isqrt(27) ** 2
    assert 27 - 1 == 26 and 343 - 1 == 38 * 3**2 and 64 - 1 == 7 * 3**2
    return {
        "maximal_and_order_class_numbers": expected,
        "odd_controls": [[26, 1, 27], [38, 3, 343]],
        "even_control": [7, 3, 64],
    }


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Enable Python assertions")
    print(json.dumps(main(), indent=2))
