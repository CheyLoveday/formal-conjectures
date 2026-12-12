"""Independent finite-order controls for rank, simple lifting and propagation."""

import json
from math import gcd
from gaussian import prime, chi, orientation


def connector_mod(u, d, n, B=1):
    s = (1 + 2 * B * u**2) % n
    a, b = 0, 1
    for _ in range(d // 2):
        a, b = b, (2 * s * b - a) % n
    return (b - a) % n


def roots(B, q, d):
    assert prime(q) and d > 1 and d % 2 and (q - 1) % (8 * B * d) == 0
    phi = sum(gcd(i, d) == 1 for i in range(1, d + 1))
    traces = set()
    for w in range(2, q - 1):
        if pow(w, d, q) == q - 1 and all(
            pow(w, i, q) != q - 1 for i in range(1, d) if d % i == 0
        ):
            traces.add((w + pow(w, -1, q)) % q)
    assert len(traces) * 2 == phi
    residues = {u for u in range(q) if (2 + 4 * B * u**2) % q in traces}
    by_divisors = {
        u
        for u in range(q)
        if connector_mod(u, d, q, B) == 0
        and all(connector_mod(u, i, q, B) for i in range(1, d) if d % i == 0)
    }
    assert residues == by_divisors and len(residues) == phi
    return residues


def panel(B, q, indices):
    seen = set()
    rows = []
    for d in indices:
        xs = roots(B, q, d)
        assert not (seen & xs)
        seen.update(xs)
        at_depth_one = 0
        for x in xs:
            lifted = [
                x + i * q for i in range(q) if connector_mod(x + i * q, d, q**2, B) == 0
            ]
            assert len(lifted) == 1
            at_depth_one += q - len(lifted)
        assert at_depth_one == len(xs) * (q - 1)
        rows.append([d, len(xs), at_depth_one])
    return dict(B=B, q=q, degree_roots_simple_lifts=rows)


def upper_depth(u, d, q):
    # Work modulo q^9, rejecting any depth that cannot be certified exactly.
    n = q**9
    v = (1 + u * u) * connector_mod(u, d, n) ** 2 % n
    assert v
    k = 0
    while v % q == 0:
        k += 1
        v //= q
    return k


def chain():
    # 5 forces 41. The new ranks 41 and 5*41 give two different primes.
    u, modulus = 0, 22
    pairs = [(1, 5), (5, 41), (41, 2953), (205, 13121)]
    for d, q in pairs:
        x = 2 if d == 1 else min(roots(1, q, d))
        assert upper_depth(x, d, q) == (1 if d == 1 else 2)
        u += ((x - u) * pow(modulus, -1, q * q) % (q * q)) * modulus
        modulus *= q * q
        sqrt_neg_one = next(a for a in range(q) if (1 + a * a) % q == 0)
        assert chi(*orientation(q, sqrt_neg_one)) != (1, 0)
    degrees = [1, 5, 205, 205 * 41]
    depths = [[upper_depth(u, m, q) for _, q in pairs] for m in degrees]
    assert depths == [[1, 0, 0, 0], [3, 2, 0, 0], [3, 4, 2, 2], [3, 6, 2, 2]]
    assert u % 22 == 0
    return dict(
        u=u, first_indices_and_primes=pairs, degrees=degrees, upper_depths=depths
    )


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Enable Python assertions")
    # Q_3(5)=9. A prime in the connector need not have exponent one.
    assert connector_mod(1, 3, 27, 2) == 9
    print(
        json.dumps(
            {
                "panels": [
                    panel(1, 241, [3, 5, 15]),
                    panel(2, 241, [3, 5, 15]),
                    panel(3, 601, [5, 25]),
                ],
                "chain": chain(),
            },
            indent=2,
        )
    )
