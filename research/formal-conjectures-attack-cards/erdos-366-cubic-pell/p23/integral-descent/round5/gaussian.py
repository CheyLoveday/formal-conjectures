"""Integer controls for Gaussian characters and odd-degree propagation."""

from math import isqrt, prod
import json


def prime(p):
    return p >= 2 and all(p % d for d in range(2, isqrt(p) + 1))


def mul(x, y):
    a, b = x
    c, d = y
    return (a * c - b * d) % 11, (a * d + b * c) % 11


def chi(a, b):
    # (alpha / conjugate(alpha))^4 = alpha^8 / norm(alpha)^4.
    x = a, b
    for _ in range(3):
        x = mul(x, x)
    return mul(x, (pow(a * a + b * b, -4, 11), 0))


def orientation(q, u):
    assert prime(q) and q % 4 == 1 and (1 + u * u) % q == 0
    for a in range(1, isqrt(q) + 1):
        b = isqrt(q - a * a)
        if a * a + b * b == q:
            if (a + u * b) % q:
                b = -b
            assert (a + u * b) % q == (u * a - b) % q == 0
            assert (a - u * b) % q
            return a, b
    raise AssertionError(q)


def trace(s, m):
    left, right = 1, s
    for _ in range(m):
        left, right = right, 2 * s * right - left
    return left


def connector(s, m):
    assert m >= 1 and m % 2
    left, right = 0, 1
    for _ in range(m // 2):
        left, right = right, 2 * s * right - left
    return right - left


def depth(a, p):
    assert a > 0
    e = 0
    while a % p == 0:
        a //= p
        e += 1
    return e


def fundamental(s):
    for d in range(2, s.bit_length() + 1):
        lo, hi = 1, s
        while hi - lo > 1:
            mid = (hi + lo) // 2
            if trace(mid, d) < s:
                lo = mid
            else:
                hi = mid
        if trace(hi, d) == s:
            return False
    return True


def check(u, cutoff, selected, e, m, terminals):
    H = 1 + u * u
    S = 2 * H - 1
    assert e in (1, 4) and m % 2 and cutoff >= 11 and fundamental(S)
    assert all(prime(p) and p <= cutoff and p % 4 == 1 for p in selected)
    assert all(pow(p, 3, 7) == 6 for p in selected)  # auxiliary prime 7
    assert all(
        u % q == 0 for q in range(2, cutoff + 1) if prime(q) and q not in selected
    )
    assert chi(1, u) == (1, 0)
    product = (1, 0)
    for p in selected:
        assert depth(H, p) == e
        c = chi(*orientation(p, u))
        assert c != (1, 0)
        product = mul(product, c)
    assert product != (1, 0)
    first = {}
    for j in range(1, m + 1, 2):
        v = u * connector(-S, j)
        upper = H * connector(S, j) ** 2
        assert (trace(S, j) + 1) // 2 == 1 + v**2 == upper
        small = []
        for p in range(2, cutoff + 1):
            if not prime(p):
                continue
            k = depth(upper, p)
            assert k == (e + 2 * depth(j, p) if p in selected else 0)
            if k in (1, 2):
                small.append(p)
        assert (not small) == (e == 4 or j % prod(selected) == 0)
        for q in terminals:
            if upper % q == 0:
                first.setdefault(q, j)
    assert not small
    assert first == terminals and len(first) == 1 + sum(depth(m, p) for p in selected)
    assert sorted(first.values()) == sorted(
        [1] + [p**i for p in selected for i in range(1, depth(m, p) + 1)]
    )
    witness = []
    for q, r in terminals.items():
        assert q > cutoff and m % q and m % r == 0
        a, b = orientation(q, v)
        assert chi(a, b) != (1, 0)
        assert q % (2 * r) in (1, 2 * r - 1)
        k = depth(upper, q)
        # Genuine failures of the full mark beyond the declared cutoff.
        assert k == (1 if r == 1 else 2)
        witness.append([q, r, k, a, b])
    if (u, m) == (462, 5):
        assert H == 5 * 42689
        assert prime(3555785461) and connector(S, m) == 5 * 41 * 3555785461
    return {
        "u": u,
        "H": H,
        "cutoff": cutoff,
        "selected": selected,
        "initial_depth": e,
        "odd_degree": m,
        "samples_q_firstIndex_upperDepth_a_b": witness,
    }


def main():
    assert chi(2, -1) == (5, 8)
    assert chi(5, 6) == (1, 0) and prime(5**2 + 6**2)
    assert not fundamental(trace(3, 3))
    for a in range(11):
        for b in range(11):
            if not (a or b):
                continue
            c = chi(a, b)
            assert mul(c, mul(c, c)) == (1, 0)
            assert (c == (1, 0)) == (a * b * (a**2 - b**2) % 11 == 0)
    return [
        check(462, 11, [5], 1, 5, {42689: 1, 41: 5}),
        check(2772, 11, [5], 1, 25, {29: 1, 349: 5, 1049: 25}),
        check(43428, 13, [5, 13], 1, 65, {41: 1, 24281: 5, 389: 13}),
        check(1356432, 11, [5], 4, 1, {3413: 1}),
    ]


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Enable Python assertions")
    print(json.dumps(main(), indent=2))
