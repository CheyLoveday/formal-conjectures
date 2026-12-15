"""Check the reciprocal and anti-reciprocal quartic screens over the integers."""

from collections import defaultdict
from fractions import Fraction


def middle(eta):
    # Monomials are indexed by exponents of t, u, v.
    factors = [(4, 0, 0, 1), (3, 1, 0, 1), (1, 1, 0, eta), (0, 0, 0, eta)]
    if eta == 1:
        factors.append((2, 0, 1, 1))
    poly = {(0, 0, 0): 1}
    for _ in range(6):
        result = defaultdict(int)
        for (i, j, k), coeff in poly.items():
            for a, b, c, mult in factors:
                result[i + a, j + b, k + c] += coeff * mult
        poly = result
    assert all(j % 2 == 0 for i, j, k in poly if i == 12)
    # Return a dictionary indexed by exponents of v, z=u^2.
    return {(k, j // 2): coeff for (i, j, k), coeff in poly.items() if i == 12}


def main():
    negative = middle(-1)
    assert negative == {(0, 3): -20, (0, 2): -150, (0, 1): -180, (0, 0): -20}
    for w in (-2, -1, Fraction(-1, 2), Fraction(1, 2), 1, 2):
        assert sum(c * w**j for (i, j), c in negative.items()) != 0

    positive = middle(1)
    assert positive == {
        (6, 0): 1,
        (4, 1): 30, (4, 0): 30,
        (3, 1): 120,
        (2, 2): 90, (2, 1): 360, (2, 0): 90,
        (1, 2): 240, (1, 1): 360,
        (0, 3): 20, (0, 2): 210, (0, 1): 180, (0, 0): 20,
    }
    for (i, j), c in positive.items():
        assert i + 2 * j <= 6
        assert (c % 5 != 0) == (i == 6)
    residues = [
        sum((c // 5) * z**j for (i, j), c in positive.items() if i == 0) % 5
        for z in range(5)
    ]
    assert residues == [4, 1, 1, 3, 1]
    print("Middle coefficients verified. No rational roots for the negative sign.")
    print("Positive sign, residues after division by 5:", residues)


if __name__ == "__main__":
    main()
