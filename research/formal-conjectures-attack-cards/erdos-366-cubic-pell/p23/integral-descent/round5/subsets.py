"""A real square start with two consecutive first-index obligations."""

import json
from itertools import combinations
from math import prod

from gaussian import prime


def T(s, n, modulus):
    a, b = 1, s % modulus
    for bit in bin(n)[2:]:
        middle = (2 * a * b - s) % modulus
        if bit == "1":
            a, b = middle, (2 * b * b - 1) % modulus
        else:
            a, b = (2 * a * a - 1) % modulus, middle
    return a


def depth(s, n, q):
    z = q**9
    h = (T(s, n, z) + 1) * pow(2, -1, z) % z
    assert h
    v = 0
    while h % q == 0:
        v += 1
        h //= q
    return v


def private_root(factors, q):
    d = prod(factors)
    assert prime(q) and (q - 1) % (4 * d) == 0 and pow(q, 20, 61) != 1
    for g in range(2, q):
        x = pow(g, (q - 1) // (4 * d), q)
        w = x * x % q
        if pow(w, d, q) != q - 1 or any(pow(w, d // p, q) == q - 1 for p in factors):
            continue
        u = (x - pow(x, -1, q)) * pow(2, -1, q) % q
        assert (w + pow(w, -1, q) - 2 - 4 * u * u) % q == 0
        for t in (u, u + q):
            if depth(1 + 2 * t * t, d, q) == 2:
                return t
    raise ValueError("No simple root")


def Q(s, n, modulus):
    def matrix(a, b):
        return tuple(
            (a[2 * i] * b[j] + a[2 * i + 1] * b[j + 2]) % modulus
            for i in range(2)
            for j in range(2)
        )

    a = (1, 0, 0, 1)
    b = (2 * s, -1, 1, 0)
    for bit in bin(n // 2)[2:]:
        a = matrix(a, a)
        if bit == "1":
            a = matrix(a, b)
    return (a[0] - a[2]) % modulus


def isolated(s, factors):
    # Compute the rational product with exact cancellation before reducing.
    ell = 61
    top = bottom = 1
    for count in range(len(factors) + 1):
        for subset in combinations(factors, count):
            n = prod(subset)
            v = Q(T(s, 5, ell), n, ell) * pow(Q(s, n, ell), -1, ell) % ell
            if (len(factors) - count) % 2:
                bottom = bottom * v % ell
            else:
                top = top * v % ell
    return top * pow(bottom, -1, ell) % ell


def main():
    assert pow(9, 5, 61) == 1 and pow(10, 20, 61) != 1
    assert (2 * 9 + 9 + pow(9, -1, 61)) % 61 == 0
    factors = [5, 13, 17]
    q, r = 4421, 39081641
    congruences = [(0, 2), (2, 61), (2, 25), (5, 13**2), (4, 17**2)]
    congruences += [
        (private_root(factors, q), q * q),
        (private_root(factors + [q], r), r * r),
    ]
    u, period = 0, 1
    for residue, n in congruences:
        u += period * ((residue - u) * pow(period, -1, n) % n)
        period *= n
    s = 1 + 2 * u * u
    assert Q(s, 5, 61) == 0
    first, second = isolated(s, [13, 17]), isolated(s, [13, 17, q])
    assert pow(first, 20, 61) != 1 and second == 1
    rows = []
    for primes, p in [(factors, q), (factors + [q], r)]:
        d = prod(primes)
        assert all(not depth(s, d // a, p) for a in primes)
        assert depth(s, d, p) == 2
        assert Q(s, d, p) == 0 and Q(s, d, p * p)
        rows.append([p, d, pow(p, 20, 61)])
    ds = [1, 1105, 1105 * q, 1105 * q * q]
    depths = [[depth(s, d, p) for p in factors + [q, r]] for d in ds]
    assert depths == [
        [1, 1, 1, 0, 0],
        [3, 3, 3, 2, 0],
        [3, 3, 3, 4, 2],
        [3, 3, 3, 6, 2],
    ]
    # A singleton need not have nonzero class without an extra congruence.
    assert Q(22, 5, 31) == 0 and pow(3, 10, 31) == pow(7, 10, 31) != 1
    assert pow(Q(-1, 7, 31) * pow(Q(22, 7, 31), -1, 31), 10, 31) == 1
    # At a left defect, the 23-connector carries the noncube class of -23.
    for h in range(9, 9 * 23 * 3 + 1, 9):
        assert Q(2 * h - 1, 23, 9) == (-23) % 9
    return dict(
        u=u,
        primes=factors + [q, r],
        degrees=ds,
        upper_depths=depths,
        isolated_residues_mod_61=[first, second],
        prime_first_index_cubic_label=rows,
    )


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Enable Python assertions")
    print(json.dumps(main(), indent=2))
