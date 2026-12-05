"""Exact controls for the Erdős #393 counting argument."""
from fractions import Fraction
from itertools import combinations
from math import factorial, isqrt, prod


def floor_root(value, degree):
    upper = 1 << ((value.bit_length() + degree - 1) // degree)
    while True:
        step = ((degree - 1) * upper + value // upper ** (degree - 1)) // degree
        if step >= upper:
            assert upper**degree <= value < (upper + 1)**degree
            return upper
        upper = step


def width_patterns(max_width):
    for width in range(1, max_width + 1):
        for size in range(width):
            for internal in combinations(range(1, width), size):
                yield (0, *internal, width)


def check_factorizations():
    patterns = list(width_patterns(6))
    assert len(patterns) == 63
    minimum_widths = {}
    width_one = []
    controls = {7: (70, (0, 2)), 8: (32, (0, 3, 4))}
    factorial_value = 1
    for index in range(2, 1001):
        factorial_value *= index
        roots = {degree: floor_root(factorial_value, degree) for degree in range(2, 8)}
        witnesses = set()
        for offsets in patterns:
            width = offsets[-1]
            root = roots[len(offsets)]
            for start in range(max(1, root - width + 1), root + 1):
                if prod(start + offset for offset in offsets) == factorial_value:
                    witnesses.add((start, offsets))
        if witnesses:
            minimum_widths[index] = min(offsets[-1] for _, offsets in witnesses)
        if index in controls:
            assert controls[index] in witnesses
        discriminant = 4 * factorial_value + 1
        square = isqrt(discriminant) ** 2 == discriminant
        assert square == (minimum_widths.get(index) == 1)
        if square:
            width_one.append(index)
    assert width_one == [2, 3]
    assert minimum_widths == {2: 1, 3: 1, 4: 2, 5: 2, 6: 2, 7: 2, 8: 4, 9: 6, 11: 6}
    assert 27 * factorial(8) == 103**3 - 39 * 103 - 70
    # The degree-three solution at n=4 gives scaled centre 9.
    # With n=6 and shift 2, the proposed approximant cubes to 9³·6².
    assert prod(range(2, 5)) == factorial(4) and prod(range(8, 11)) == factorial(6)
    wrong_shift_cube = 9**3 * 6**2
    assert floor_root(wrong_shift_cube, 3) ** 3 != wrong_shift_cube
    print("Checked 63 patterns for 2 <= n <= 1000. Width one:", width_one)
    print("Indices with width at most six and their minimum widths:", minimum_widths)


def check_coefficients_and_margins():
    for degree in range(2, 25):
        coefficient = Fraction(1)
        for order in range(1, 51):
            coefficient *= Fraction(1 + degree * (order - 1), degree * order)
            assert (coefficient * degree ** (2 * order)).denominator == 1
    assert (2**2 * Fraction(3, 8)).denominator == 2

    theta, g, a = Fraction(1, 5), Fraction(3, 10), Fraction(21, 10)
    input_entropy = 3 * (g + theta / 2 - g**2 / (2 * (1 - theta)))
    output_entropy = 2 * g + 4 * theta - (3 - a) ** 2 / 2
    assert (input_entropy, output_entropy) == (Fraction(33, 32), Fraction(199, 200))
    assert input_entropy - output_entropy == Fraction(29, 800)
    degree_cost = 4 * Fraction(1, 4) ** 5
    assert degree_cost == Fraction(1, 256)
    scale = Fraction(19, 20)
    assert -1 + (1 + degree_cost) * scale == -Fraction(237, 5120)
    assert Fraction(101, 100) + (1 + degree_cost - a) * scale == -Fraction(801, 25600)
    print("Exact Taylor, entropy, and integer-contradiction controls passed.")


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run without -O so the checks execute.")
    check_coefficients_and_margins()
    check_factorizations()
