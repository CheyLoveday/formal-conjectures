#!/usr/bin/env python3
"""Exact rational controls for the round-07 middle-incidence audit.

This is a finite ADVERSE CONTROL, not a full-premise counterexample and not an
asymptotic reservoir construction. It uses only the Python standard library.
"""

from argparse import ArgumentParser
from collections import Counter
from fractions import Fraction as Q


def P(line, t):
    """Davis's projection P_t(a,d)=a+t*d, with exact rational arithmetic."""
    a, d = line
    return a + Q(t) * d


def direction(line):
    return line[1]


def join(s, x, v, y):
    """The unique ambient line with P_s=x and P_v=y (s != v)."""
    s, v = Q(s), Q(v)
    d = (Q(y) - Q(x)) / (v - s)
    a = Q(x) - s * d
    return (a, d)


def make_lines(T, alpha, gamma):
    """The outer-viable/middle-failing family from middle_incidence.md."""
    alpha, gamma = Q(alpha), Q(gamma)
    B0 = (Q(0), Q(0))
    A = {t: (Q(t), alpha - Q(t) / 3) for t in [Q(0)] + list(T)}
    C = {Q(0): (-gamma, gamma)}
    C.update({t: (Q(0), gamma - Q(t) / 3) for t in T})
    return B0, A, C


def family_is_valid(T, alpha, gamma):
    B0, A, C = make_lines(T, alpha, gamma)
    G = [B0] + list(A.values()) + list(C.values())
    if len({direction(g) for g in G}) != len(G):
        return False
    for t in T:
        Bt = (Q(t), Q(gamma) - Q(4) * t / 3)
        if Bt in G:
            return False
    return True


def choose_parameters(T):
    candidates = [(10, 20)]
    candidates += ((a, g) for a in range(1, 160) for g in range(1, 160))
    for alpha, gamma in candidates:
        if family_is_valid(T, alpha, gamma):
            return alpha, gamma
    raise ValueError("no parameters found in the finite search range")


def legal_chains(G, s=Q(0), v=Q(1)):
    """Enumerate the support of the genuine three-line sampling law."""
    out = []
    for B in G:
        Afiber = [A for A in G if P(A, s) == P(B, s)]
        Cfiber = [C for C in G if P(C, v) == P(B, v)]
        for A in Afiber:
            for C in Cfiber:
                weight = Q(1, len(G) * len(Afiber) * len(Cfiber))
                out.append((A, B, C, weight))
    return out


def check_genuine_law(G, chains):
    assert sum((w for *_, w in chains), Q(0)) == 1
    for index in (0, 1, 2):
        masses = Counter()
        for chain in chains:
            masses[chain[index]] += chain[3]
        assert set(masses) == set(G)
        assert all(masses[g] == Q(1, len(G)) for g in G)
    for A, B, C, w in chains:
        af = sum(P(X, 0) == P(B, 0) for X in G)
        cf = sum(P(X, 1) == P(B, 1) for X in G)
        assert w == Q(1, len(G) * af * cf)


def run_middle_control(T):
    alpha, gamma = choose_parameters(T)
    T0 = set(T) | {Q(0)}
    assert alpha != 0 and gamma != 0
    assert Q(3 * alpha) not in T and Q(3 * gamma) not in T
    assert Q(3 * (alpha - gamma)) not in {t - s for t in T0 for s in T0}
    assert Q(gamma - alpha) not in T
    B0, A, C = make_lines(T, alpha, gamma)
    G = [B0] + list(A.values()) + list(C.values())
    chains = legal_chains(G)
    check_genuine_law(G, chains)

    s, u, v, r, c = Q(0), Q(2), Q(1), Q(3), Q(1)
    lam = c * (r - s) / (r - u)
    assert lam == 3
    Y = P(A[Q(0)], u) + c * direction(C[Q(0)])
    Z = P(A[Q(0)], r)
    W = P(B0, s) + lam * direction(C[Q(0)])
    assert (Y, Z, W) == (2 * Q(alpha) + Q(gamma), 3 * Q(alpha), 3 * Q(gamma))

    support_y = set()
    for a, b, cc, _ in chains:
        if P(a, u) + c * direction(cc) == Y:
            support_y.add(a)
    assert A[Q(0)] in support_y

    print(f"middle family: T={{{', '.join(str(t) for t in T)}}}")
    print(f"alpha={alpha}, gamma={gamma}, |G|={len(G)}, legal chains={len(chains)}")
    print(f"observations: Y={Y}, Z={Z}, W={W}, lambda={lam}")
    print("PASS: directions unique; genuine chain weights normalized; A,B,C marginals uniform")

    for t in T:
        At = join(r, Z, s, P(B0, s) + t)
        assert At == A[t]
        assert At in G
        Dt = direction(C[Q(0)]) - t / lam
        assert Dt == direction(C[t])
        assert P(At, u) + c * Dt == Y
        Cmatches = [g for g in G if direction(g) == Dt]
        assert Cmatches == [C[t]]
        Ct = Cmatches[0]
        Bt = join(s, P(B0, s) + t, v, P(Ct, v))
        assert Bt == (t, Q(gamma) - Q(4) * t / 3)
        assert Bt not in G
        assert P(At, s) == P(Bt, s)
        assert P(Bt, v) == P(Ct, v)
        assert P(Bt, s) + lam * Dt == W
        assert At not in support_y
        completions = [
            (a, b, cc) for a, b, cc, _ in chains
            if a == At and P(a, u) + c * direction(cc) == Y
        ]
        assert completions == []
        print(
            f"t={t}: A_t={At} in G, C_t={Ct} in G, "
            f"B_t={Bt} NOT in G; Y,Z,W fixed; A_t not in S_Y"
        )
    print(f"PASS: all {len(T)} prescribed nonzero shifts are outer-viable and middle-failing")
    print("SCOPE: finite adverse control only; q-maximality, outer caps, moving-height uniformity,")
    print("       asymptotic slope-roster growth and positive-exponent reservoirs are not modeled.")


def run_sign_control():
    A = (Q(3), Q(5))
    r, s, u, c, t = Q(2), Q(0), Q(1), Q(1), Q(4)
    Z, xi0 = P(A, r), P(A, s)
    At = join(r, Z, s, xi0 + t)
    assert At == (Q(7), Q(3))
    assert direction(At) == direction(A) - t / (r - s)
    assert direction(At) != direction(A) + t / (r - s)
    for ell in [Q(-1), Q(0), Q(1, 2), Q(1), Q(2), Q(3)]:
        assert P(At, ell) == P(A, ell) + (r - ell) * t / (r - s)

    D, lambda_ = Q(11), c * (r - s) / (r - u)
    Y = P(A, u) + c * D
    W = xi0 + lambda_ * D
    Dt = D - t / lambda_
    assert P(At, u) + c * Dt == Y
    assert xi0 + t + lambda_ * Dt == W
    print("sign control: A=(3,5), r=2, s=0, t=4 -> A_t=(7,3)")
    print("PASS: d(A_t)=d(A)-t/(r-s)=3; the mandated plus value 7 is false")
    print("PASS: interpolation at six parameters and exact Y,W invariance")


def main():
    parser = ArgumentParser()
    parser.add_argument(
        "--shifts", default="1,2",
        help="comma-separated nonzero integers (default: 1,2)",
    )
    args = parser.parse_args()
    T = [Q(int(x)) for x in args.shifts.split(",") if x.strip()]
    assert T and Q(0) not in T and len(set(T)) == len(T)
    run_sign_control()
    print()
    run_middle_control(T)


if __name__ == "__main__":
    main()
