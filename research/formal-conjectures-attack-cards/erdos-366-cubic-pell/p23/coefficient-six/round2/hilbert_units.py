"""Exact arithmetic certificate for the two Hilbert-symbol units.

Elements use the basis 1, gamma, eta over Q[alpha], with
gamma**3 = 9*(alpha+2) and eta = gamma**2/3.
"""
from itertools import product
from json import dumps
from math import isqrt, prod

F = (1, -6, -15, 35, 35, -56, -28, 36, 9, -10, -1, 1)
Q = 8163464078754032316632794368121
N = 11
ZERO = (0,) * N
ONE = (1,) + (0,) * (N - 1)
ALPHA = (0, 1) + (0,) * (N - 2)
BETA = (2, 1) + (0,) * (N - 2)
IDENTITY = (ONE, ZERO, ZERO)
GAMMA = (ZERO, ONE, ZERO)

UNITS = (
    (
        (-100, 677, 661, -4201, 1335, 4328, -2029, -1562, 782, 185, -93),
        (-53, 351, 440, -2082, 270, 2100, -653, -733, 278, 84, -35),
        (-60, 418, 366, -2588, 1025, 2587, -1448, -903, 554, 104, -66),
    ),
    (
        (1687, 3505, -6776, -11981, 7023, 12339, -2211, -4771, -37, 599, 63),
        (716, 799, -3840, -1789, 5445, 1209, -2771, -371, 547, 42, -34),
        (883, 517, -6176, -772, 12561, 238, -10183, 43, 3387, -13, -386),
    ),
)


def evaluate(poly, alpha, modulus=None):
    out = 0
    for coefficient in reversed(poly):
        out = out * alpha + coefficient
        if modulus is not None:
            out %= modulus
    return out


def add(*terms, modulus=None):
    items = tuple(map(sum, zip(*terms, strict=True)))
    return items if modulus is None else tuple(x % modulus for x in items)


def scale(term, number):
    return tuple(number * entry for entry in term)


def kmul(left, right, modulus=None):
    out = [0] * (2 * N - 1)
    for (i, a), (j, b) in product(enumerate(left), enumerate(right)):
        out[i + j] += a * b
    for k in range(len(out) - 1, N - 1, -1):
        c = out[k]
        for j, value in enumerate(F[:-1]):
            out[k - N + j] -= c * value
    ans = tuple(out[:N])
    return ans if modulus is None else tuple(x % modulus for x in ans)


def lmul(left, right, modulus=None):
    a, b, c = left
    aa, bb, cc = right

    def m(x, y):
        return kmul(x, y, modulus)

    return (
        add(m(a, aa), m(scale(BETA, 3), add(m(b, cc), m(c, bb))), modulus=modulus),
        add(m(a, bb), m(b, aa), m(BETA, m(c, cc)), modulus=modulus),
        add(m(a, cc), m(c, aa), scale(m(b, bb), 3), modulus=modulus),
    )


def power(value, exponent, modulus, multiplication, identity):
    result = identity
    while exponent:
        if exponent & 1:
            result = multiplication(result, value, modulus)
        value = multiplication(value, value, modulus)
        exponent //= 2
    return result


def determinant(matrix):
    data = [list(r) for r in matrix]
    den = 1
    sign = 1
    for k in range(len(data) - 1):
        pivots = [r for r in range(k, len(data)) if data[r][k]]
        if not pivots:
            return 0
        pivot = pivots[0]
        if pivot != k:
            data[k], data[pivot] = data[pivot], data[k]
            sign = -sign
        c = data[k][k]
        for i in range(k + 1, len(data)):
            for j in range(k + 1, len(data)):
                value = c * data[i][j] - data[i][k] * data[k][j]
                assert value % den == 0
                data[i][j] = value // den
            data[i][k] = 0
        den = c
    return sign * data[-1][-1]


def norm(unit):
    a, b, c = unit

    def cube(x):
        return kmul(x, kmul(x, x))

    relative = add(
        cube(a),
        kmul(scale(BETA, 9), cube(b)),
        kmul(scale(kmul(BETA, BETA), 3), cube(c)),
        kmul(scale(BETA, -9), kmul(kmul(a, b), c)),
    )
    images = [relative]
    for _ in range(N - 1):
        images.append(kmul(ALPHA, images[-1]))
    return determinant(images)


def trace2(a):
    columns = [a]
    for _ in range(N - 1):
        columns.append(kmul(ALPHA, columns[-1], 2))
    return sum(col[i] for i, col in enumerate(columns)) % 2


def fingerprint(unit):
    powers = power(unit, 2**22 - 1, 4, lmul, IDENTITY)
    components = [add(part, scale(base, -1), modulus=4) for part, base in zip(powers, IDENTITY, strict=True)]
    assert all(value % 2 == 0 for component in components for value in component)
    return tuple(tuple(value // 2 for value in component) for component in components)


def q_test():
    factors = (2, 3, 5, 7, 13, 17, 19, 23, 43, 47, 647, 683, 2927, 19031, 2022767)
    assert all(all(p % d for d in range(2, isqrt(p) + 1)) for p in factors)
    assert 4 * prod(factors) == Q - 1 and Q == evaluate(F, 646)
    assert pow(11, Q - 1, Q) == 1
    assert all(pow(11, (Q - 1) // p, Q) != 1 for p in factors)
    zeta = pow(11, (Q - 1) // 3, Q)
    roots = [18 * pow(zeta, i, Q) % Q for i in range(3)]
    assert len(set(roots)) == 3 and all(pow(root, 3, Q) == 9 * 648 for root in roots)
    return roots


def split_fingerprint_test():
    # F mod 2 is squarefree and irreducible of prime degree 11. Every
    # irreducible factor has degree dividing 11, and there is no linear factor.
    assert evaluate(F, 0, 2) == evaluate(F, 1, 2) == 1
    assert power(ALPHA, 2**11, 2, kmul, ONE) == ALPHA
    assert power(GAMMA, 2**22 - 1, 4, lmul, IDENTITY) != IDENTITY
    inverse = power(GAMMA, 2**22 - 2, 2, lmul, IDENTITY)
    assert lmul(GAMMA, inverse, 2) == IDENTITY
    return inverse


def local_bits(unit, inverse, roots):
    tr = trace2(lmul(inverse, fingerprint(unit), 2)[0])
    coefficients = [evaluate(p, 646, Q) for p in unit]
    vals = [
        (coefficients[0] + coefficients[1] * root
         + coefficients[2] * pow(root, 2, Q) * pow(3, -1, Q)) % Q
        for root in roots
    ]
    char = [pow(value, (Q - 1) // 2, Q) for value in vals]
    assert all(value in (1, Q - 1) for value in char)
    bits = [int(value == Q - 1) for value in char]
    masks = [bits[0] ^ bit for bit in bits]
    return {
        "norm": norm(unit),
        "dyadic_hilbert_bit": tr,
        "residues_at_q": vals,
        "quadratic_nonsquare_bits_at_q": bits,
        "relative_hilbert_bits_at_q": masks,
        "excluded_q_root_indices": [i for i, bit in enumerate(masks) if bit != tr],
    }


def main():
    roots = q_test()
    inverse = split_fingerprint_test()
    rows = [local_bits(unit, inverse, roots) for unit in UNITS]
    assert [r["norm"] for r in rows] == [1, 1]
    assert [r["dyadic_hilbert_bit"] for r in rows] == [1, 1]
    assert [r["quadratic_nonsquare_bits_at_q"] for r in rows] == [[1, 1, 0], [1, 0, 1]]
    assert set().union(*(set(row["excluded_q_root_indices"]) for row in rows)) == {0, 1, 2}
    print(dumps({"q": Q, "gamma_roots_at_alpha_646": roots, "units": rows}, indent=2))


if __name__ == "__main__":
    main()
