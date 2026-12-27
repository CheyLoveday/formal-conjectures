# Exact controls for the transport in REPORT.md

from fractions import Fraction
from math import gcd
from itertools import product


def lcm(a, b):
    return a // gcd(a, b) * b


def transport_control():
    # Deliberately include negative slopes and nonintegral rational slopes.
    slopes = [Fraction(-3), Fraction(-2), Fraction(-1, 2),
              Fraction(0), Fraction(1, 3), Fraction(2), Fraction(5)]
    q = 1
    for r in slopes:
        u = r / (1 + r)
        q = lcm(q, u.denominator)
    tau = {r: q * r / (1 + r) for r in slopes}
    assert all(x.denominator == 1 for x in tau.values())
    m = 2
    while any(abs(x) >= m * q for x in tau.values()):
        m += 1
    k = 2 * m * q
    checks = 0
    for r, a, d in product(slopes, (-7, 0, 11), range(1, 14)):
        x = a + m * q * d
        y = a + (m + 1) * q * d
        assert x - y == -q * d
        j = m * q + tau[r]
        assert j.denominator == 1 and 0 <= j < k
        assert 0 <= m * q < k and 0 <= (m + 1) * q < k
        lhs = Fraction(x) + r * y
        rhs = (1 + r) * (a + j * d)
        assert lhs == rhs
        # Slope coordinates: t=1/(1+r), p_t=tX+(1-t)Y.
        t = 1 / (1 + r)
        for xx, yy in ((-4, 9), (3, 5)):
            assert t * xx + (1 - t) * yy == t * (xx + r * yy)
        checks += 1
    return len(slopes), q, m, k, checks


def averaging_control():
    # Adverse control: varying tensor scales cannot beat the best component.
    exponents = [Fraction(8, 5), Fraction(7, 4), Fraction(9, 5)]
    weights = [Fraction(2), Fraction(5), Fraction(3)]
    mean = sum(e * w for e, w in zip(exponents, weights)) / sum(weights)
    assert min(exponents) <= mean <= max(exponents)
    assert mean == Fraction(347, 200)
    # Constant certificates remain constant under every weighted average.
    beta = Fraction(167, 100)
    for ws in ((1, 1), (2, 7), (11, 3)):
        assert sum(beta * w for w in ws) / sum(ws) == beta
    return mean


def main():
    ns, q, m, k, checks = transport_control()
    print(f"PASS transport: {checks} slope/start/step cases; Q={q}, M={m}, K={k}")
    print(f"PASS slope-coordinate identities: {2 * checks} additional cases")
    print(f"PASS averaging adverse control: sample mean={averaging_control()}")
    alpha = 1.675130870566646
    print(f"control only: 1/alpha={1/alpha:.15f}; alpha^3-4alpha+2={alpha**3-4*alpha+2:.3e}")
    print("These are exact transport/algebra controls, not a universal proof of Theorem S.")


if __name__ == "__main__":
    main()
