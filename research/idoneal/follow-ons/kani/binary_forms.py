"""Enumerate the ordinary binary idoneal-valued forms in Kani's Problem 47."""

from math import gcd, isqrt
from pathlib import Path
from runpy import run_path


EULER = frozenset(
    run_path(str(Path(__file__).resolve().parents[2] / "check_finite.py"))["EULER"]
)


def first_obstruction(a, b, c):
    """A primitive vector of value outside Euler's list and at most |disc|."""
    determinant = 4 * a * c - b * b
    for x, y in ((1, 1), (-1, 1)):
        value = a + b * x + c
        if value <= determinant and value not in EULER:
            return x, y, value

    # Q(x,y) = Q(-x,-y). The two completed squares bound both coordinates.
    # At y = 0 the only primitive value is a, already in the candidate set.
    x_max = isqrt(4 * c)
    for y in range(1, isqrt(4 * a) + 1):
        for x in range(-x_max, x_max + 1):
            if gcd(x, y) == 1:
                value = a * x * x + b * x * y + c * y * y
                if value <= determinant and value not in EULER:
                    return x, y, value
    return None


def enumerate_forms():
    results = []
    candidates = 0
    for a in sorted(EULER):
        for c in sorted(EULER):
            if c < a:
                continue
            for b in range(a + 1):
                candidates += 1
                if first_obstruction(a, b, c) is None:
                    results.append((a, b, c))
    return candidates, sorted(results)


if __name__ == "__main__":
    count, forms = enumerate_forms()
    print(f"{count} candidates, {len(forms)} GL(2,Z) classes")
    print(f"{sum(gcd(*form) == 1 for form in forms)} primitive forms")
    print("a b c")
    for form in forms:
        print(*form)
