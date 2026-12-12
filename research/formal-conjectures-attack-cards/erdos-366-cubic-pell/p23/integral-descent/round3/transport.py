"""Check the one-step ideal transport at B=31 in ordinary integer arithmetic."""

from math import isqrt

B, u, p = 31, 7, 5
H, q = 1 + B * u**2, 7387201
S = 2 * H - 1


def q5(t):
    return 4 * t * t - 2 * t - 1


def multiply(pair, other):
    a, b = pair
    c, d = other
    return a * c - B * b * d, a * d + b * c


def main():
    forms = []
    for a in range(1, isqrt(B // 3) + 1):
        for b in range(1 - a, a + 1):
            c, remainder = divmod(b * b + B, 4 * a)
            if remainder or c < a or (c == a and b < 0):
                continue
            forms.append((a, b, c))
    assert forms == [(1, 1, 8), (2, -1, 4), (2, 1, 4)]
    assert H == 2**4 * 5 * 19 and S == 3039
    assert all(q % i for i in range(2, isqrt(q) + 1))
    assert q5(S) == p * q and H % q
    theta = (-4 * B * u**2 - 1, -2 * u)
    assert theta == (-6077, -14)
    assert theta[0] ** 2 + B * theta[1] ** 2 == q5(S)
    lifted = u * q5(-S)
    assert lifted == 258637127
    assert multiply((1, u), multiply(theta, theta)) == (1, lifted)
    assert 1 + B * lifted**2 == H * p**2 * q**2
    for ell, root in [(p, 2), (q, 2637852)]:
        assert (root**2 + B) % ell == 0
        assert (theta[0] + theta[1] * root) % ell == 0
        assert (theta[0] - theta[1] * root) % ell
        assert (1 + lifted * root) % ell == 0
        assert ((1 + u * root) % ell == 0) == (ell == p)
    print("B=31, H=1520, p=5, q=7387201, induced depths 3 and 2")


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Enable Python assertions")
    main()
