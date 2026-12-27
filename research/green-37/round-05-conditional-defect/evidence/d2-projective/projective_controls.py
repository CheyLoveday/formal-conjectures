#!/usr/bin/env python3
"""Exact controls for projective_transfer.md.

These are symbolic/finite adverse controls, not a proof of the full-chain
conditional bound and not a full-premise counterexample.
"""
from fractions import Fraction
from itertools import product
import sympy as sp


def check(condition, message):
    if not condition:
        raise AssertionError(message)


def symbolic_checks():
    r, s, u, c, h = sp.symbols("r s u c h", nonzero=True)
    Z, S, D = sp.symbols("Z S D")
    alpha = (u - s) / (r - s)
    beta = (r - u) / (r - s)
    lam = c * (r - s) / (r - u)

    # Interpolation X = alpha*Z + beta*S and Y = X+cD give the W decomposition.
    X = alpha * Z + beta * S
    W = S + lam * D
    Y = X + c * D
    check(sp.simplify(Y - (alpha * Z + beta * W)) == 0,
          "projective Y decomposition")
    check(sp.simplify(alpha + beta - 1) == 0, "affine weights")
    check(sp.simplify(beta * lam - c) == 0, "lambda_r definition")
    check(sp.simplify((Y - alpha * Z) / beta - W) == 0,
          "bijective recovery of W from (Z,Y)")

    # Saturated old-cap defect, with F(h)=h^3-4h+2.
    a = 2 * h - 2
    b = 1 + 1 / (h - 1) - h
    F = h**3 - 4 * h + 2
    defect = sp.simplify(b - a / h)
    check(sp.simplify(defect + F / (h * (h - 1))) == 0,
          "b-a/h defect factorization")
    z0 = 1 / (h - 1)
    zeff = h + 1 - 2 / h
    check(sp.simplify(z0 - zeff - defect) == 0,
          "individual W-cap deficit equals conditional defect")

    # At the cubic, the defect vanishes after using h^3=4h-2.
    numerator = sp.expand(sp.cancel((b - a / h) * h * (h - 1)))
    check(numerator + F == 0, "polynomial form of defect")
    check(sp.rem(sp.Poly(numerator, h), sp.Poly(F, h)).as_expr() == 0,
          "cubic endpoint identity")

    # A below-cubic rational witness: the old cap is strictly too weak.
    hv = sp.Rational(5, 3)
    check(sp.simplify(defect.subs(h, hv)) == sp.Rational(1, 30),
          "h=5/3 defect")
    check(sp.simplify(b.subs(h, hv)) == sp.Rational(5, 6),
          "h=5/3 old cap")
    check(sp.simplify((a / h).subs(h, hv)) == sp.Rational(4, 5),
          "h=5/3 target cap")
    print("symbolic projective and defect identities: PASS")


def P(line, t):
    a, d = line
    return a + t * d


def affine_checks():
    # Finite rational graph control for iota(a,d)=(alpha*a-beta*d,d).
    alpha, beta = Fraction(-1), Fraction(7, 3)
    G = [(Fraction(a), Fraction(d)) for a, d in
         [(-2, 0), (3, 1), (4, 2), (-1, 5), (9, 8)]]
    check(len({d for _, d in G}) == len(G), "input graph directions")
    phi = lambda t: alpha * t + beta
    iota = lambda g: (alpha * g[0] - beta * g[1], g[1])
    Gi = [iota(g) for g in G]
    check(len(set(Gi)) == len(G), "iota injectivity")
    check([d for _, d in Gi] == [d for _, d in G], "direction preservation")

    ts = [Fraction(-3), Fraction(-1, 2), Fraction(0), Fraction(2),
          Fraction(11, 4)]
    for g, gi in zip(G, Gi):
        for t in ts:
            check(P(gi, phi(t)) == alpha * P(g, t),
                  "affine projection covariance")
    for t in ts:
        check(len({P(g, t) for g in G}) == len({P(gi, phi(t)) for gi in Gi}),
              "projection cardinality covariance")

    # Y covariance, including the reflection used to swap two parameters.
    X, D, c = Fraction(5, 2), Fraction(-4, 3), Fraction(3, 5)
    Y = X + c * D
    Yi = alpha * X + (alpha * c) * D
    check(Yi == alpha * Y, "affine Y covariance")
    u, r = Fraction(2), Fraction(9, 2)
    refl = lambda t: u + r - t
    check(refl(u) == r and refl(r) == u and refl(refl(u)) == u,
          "reflection swaps u and r")
    print("finite affine graph/chain covariance controls: PASS")


def nonaffine_pole_checks():
    # iota(a,d)=(alpha*a+beta*d,gamma*a+delta*d), with pole t0=delta/gamma.
    alpha, beta, gamma, delta = map(Fraction, (2, 1, 1, 3))
    Delta = alpha * delta - beta * gamma
    t0 = delta / gamma
    phi = lambda t: (alpha * t - beta) / (delta - gamma * t)
    iota = lambda g: (alpha * g[0] + beta * g[1],
                      gamma * g[0] + delta * g[1])
    G = [(Fraction(a), Fraction(d)) for a, d in
         [(-2, 0), (3, 1), (4, 2), (-1, 5), (9, 8)]]
    for g in G:
        gi = iota(g)
        check(gi[1] == gamma * P(g, t0), "pole formula for new direction")
        for t in [Fraction(-1), Fraction(0), Fraction(2), Fraction(4)]:
            expected = Delta / (delta - gamma * t) * P(g, t)
            check(P(gi, phi(t)) == expected, "Mobius projection covariance")
    check(len({iota(g)[1] for g in G}) == len(G),
          "injective pole projection gives direction uniqueness")

    # Two distinct-direction lines with the same P_{t0} collide after iota.
    g1, g2 = (Fraction(0), Fraction(1)), (Fraction(3), Fraction(0))
    check(g1[1] != g2[1] and P(g1, t0) == P(g2, t0),
          "meeting at the pole")
    check(iota(g1)[1] == iota(g2)[1],
          "non-injective pole projection destroys direction uniqueness")
    print("non-affine pole/injectivity controls: PASS")


def virtual_line_obstruction():
    # E=(X-uD,D): P_u(E)=X and P_{u+c}(E)=X+cD.
    u, c = Fraction(2), Fraction(3)
    X, X2, D = Fraction(5), Fraction(7), Fraction(-2)
    E = (X - u * D, D)
    E2 = (X2 - u * D, D)
    check(P(E, u) == X and P(E, u + c) == X + c * D,
          "virtual-line projection identities")
    check(E != E2 and E[1] == E2[1],
          "distinct X values with fixed D collide in direction")
    check(len({E[1], E2[1]}) == 1,
          "virtual family is not direction-unique")
    print("virtual-line direction-collision adverse control: PASS")


def main():
    symbolic_checks()
    affine_checks()
    nonaffine_pole_checks()
    virtual_line_obstruction()
    print("ALL SCOPED CONTROLS PASS")
    print("No full-premise counterexample or below-cubic universal proof is claimed.")


if __name__ == "__main__":
    main()
