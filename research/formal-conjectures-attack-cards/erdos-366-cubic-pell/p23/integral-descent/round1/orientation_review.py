"""Check both orientations by containment in the ideals over 12."""

import json
from math import comb

B = 84824271791
C = (1 + B) // 4


def mul(z, w):
    """Power basis (1, omega), with omega^2 = omega-C."""
    x, y = z
    u, v = w
    return x * u - C * y * v, x * v + y * u + y * v


def orientation(r, a, t, beta):
    # J=(12,omega-r), I=(a,omega-t). I inverse is conjugate(I)/a.
    assert r in (0, 4) and (r * r - r + C) % 12 == 0
    assert (t * t - t + C) % a == 0
    u, v = beta
    assert u * u + u * v + C * v * v == 12 * a**3
    qform = [a, 1 - 2 * t, (t * t - t + C) // a]
    products, trace, ycoef = [], [], []
    for i in range(4):
        assert u % (a**i) == v % (a**i) == 0
        x, y = u // (a**i), v // (a**i)
        assert (x + r * y) % 12 == 0
        products.append((x, y))
        trace.append(comb(3, i) * (2 * x + y))
        ycoef.append(comb(3, i) * y)
        u, v = mul((u, v), (1 - t, -1))
    # Norm and trace in the ring imply the homogeneous polynomial identity.
    # Check at seven distinct values of X/Y to certify all seven coefficients.
    for z in range(-3, 4):
        T = sum(c * z ** (3 - i) for i, c in enumerate(trace))
        U = sum(c * z ** (3 - i) for i, c in enumerate(ycoef))
        K = sum(c * z ** (2 - i) for i, c in enumerate(qform))
        assert T * T + B * U * U == 48 * K**3
    return dict(
        root_mod_12=r,
        I=[a, t],
        beta=beta,
        products=products,
        trace=trace,
        u=ycoef,
        half_h=qform,
    )


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Enable Python assertions")
    same = orientation(0, 1209, 0, (0, 1))
    other = orientation(4, 79630, 2532, (75819908, 121))
    assert same["trace"][0] == same["u"][0] == 1
    assert same["half_h"][0] * 2 == 2418
    try:
        orientation(0, 79630, 2532, (75819908, 121))
    except AssertionError:
        pass
    else:
        raise ValueError("Accepted wrong orientation")
    print(json.dumps([same, other], indent=2))
