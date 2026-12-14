"""Exact cube exclusions for five prime-degree upper connectors."""

from collections import Counter
from fractions import Fraction
from math import comb, lcm
import json


def shifted(poly, base):
    return [
        sum(poly[j] * comb(j, i) * base ** (j - i) for j in range(i, len(poly)))
        for i in range(len(poly))
    ]


def add(a, b, scale=1):
    size = max(len(a), len(b))
    out = [0] * size
    for i, coeff in enumerate(a):
        out[i] += coeff
    for i, coeff in enumerate(b):
        out[i] += scale * coeff
    return out


def multiply(a, b):
    out = [0] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            out[i + j] += x * y
    return out


def cube(a):
    return multiply(multiply(a, a), a)


def connector(p):
    # Q_p(X/2) from Q_1=1, Q_3=X-1 and the second-kind recurrence.
    previous, current = [1], [-1, 1]
    for _ in range(2, (p - 1) // 2 + 1):
        previous, current = current, add([0] + current, previous, -1)
    return current


def truncation(f, degree):
    reversed_root = [Fraction(1)]
    for j in range(1, degree + 1):
        current = cube(reversed_root)
        missing = f[-1 - j] - (current[j] if j < len(current) else 0)
        reversed_root.append(Fraction(missing, 3))
    return reversed_root[::-1]


def positivity_threshold(lower, upper, gminus):
    def proof_at(A):
        proofs = [shifted(poly, A) for poly in (lower, upper, gminus)]
        return all(min(poly) >= 0 and poly[0] > 0 for poly in proofs)

    low, high = 5, 6
    while not proof_at(high):
        low, high = high, 2 * high
    while high - low > 1:
        middle = (low + high) // 2
        if proof_at(middle):
            high = middle
        else:
            low = middle
    return high


def evaluate(f, x):
    result = 0
    for coeff in reversed(f):
        result = x * result + coeff
    return result


def cube_root(n):
    lo, hi = 0, 1 << ((n.bit_length() + 2) // 3)
    while hi - lo > 1:
        mid = (hi + lo) // 2
        if mid**3 <= n:
            lo = mid
        else:
            hi = mid
    return lo


def finite_check(f, threshold):
    moduli = (9, 7, 13, 19, 31, 37, 61, 81)
    residues = {m: {r**3 % m for r in range(m)} for m in moduli}
    allowed = {
        m: {r for r in range(m) if evaluate(f, r) % m in residues[m]} for m in moduli
    }
    counts = Counter()
    remaining = []
    for x in range(6, threshold, 4):
        fail = next((m for m in moduli if x % m not in allowed[m]), None)
        if fail is not None:
            counts[fail] += 1
        else:
            value = evaluate(f, x)
            root = cube_root(value)
            assert root**3 < value < (root + 1) ** 3
            remaining.append([x, value, root])
    return dict(
        checked=len(range(6, threshold, 4)),
        noncube_by_modulus=dict(sorted(counts.items())),
        remaining_lower_cube_roots=remaining,
    )


def certify(p):
    k = (p - 1) // 6
    f = connector(p)
    g = truncation(f, k)
    den = lcm(*(coeff.denominator for coeff in g))
    numerator = [int(den * coeff) for coeff in g]
    assert all(3 * den * coeff == 3 * n for coeff, n in zip(g, numerator, strict=True))
    assert den % 3 == 0 and numerator[0] % 3 and all(n % 3 == 0 for n in numerator[1:])
    assert len(f) == 3 * k + 1 and f[-1] == 1
    gminus = numerator.copy()
    gminus[0] -= 1
    gplus = numerator.copy()
    gplus[0] += 1
    scaled_f = [den**3 * coeff for coeff in f]
    lower = add(scaled_f, cube(gminus), -1)
    upper = add(cube(gplus), scaled_f, -1)
    threshold = positivity_threshold(lower, upper, gminus)
    shifts = [shifted(poly, threshold) for poly in (lower, upper, gminus)]
    return dict(
        prime=p,
        connector_coefficients_ascending=f,
        numerator_coefficients_ascending=numerator,
        denominator=den,
        threshold=threshold,
        separate_from_integers_modulus=3,
        shifted_nonnegative_coefficients=shifts,
        finite=finite_check(f, threshold),
    )


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Enable Python assertions")
    print(json.dumps([certify(p) for p in (7, 13, 19, 31, 37)], indent=2))
