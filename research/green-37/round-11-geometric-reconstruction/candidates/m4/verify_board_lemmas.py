#!/usr/bin/env python3
"""Independent oracle verification of board-claimed collision-rigidity and
posterior lemmas (m3/d4 f7; m9/d14 f9; m8/d1 f1/f8) on exact controls."""
from fractions import Fraction
import itertools
from oracle import Graph, Chain, LogVec
from checks import lv_sign_interval


def scalar_graph(dirs, avec):
    return Graph([((Fraction(a),), (Fraction(d),)) for d, a in zip(dirs, avec)])


def check_fibre_law_and_relations(ch, rho, name):
    """m3 f7 (1)-(4): fibre affine law, four relations, injectivity, distinctness."""
    rho = Fraction(rho)
    eta = (rho - ch.u) / ch.c
    groups = ch.output_groups(rho)
    ok = True
    npairs = 0
    for o, idxs in groups.items():
        z, y = o
        beta_o = (y[0] - z[0]) / ch.c
        for i, j in itertools.combinations(idxs, 2):
            npairs += 1
            A1, A2 = ch.rows[i]["A"], ch.rows[j]["A"]
            B1, B2 = ch.rows[i]["B"], ch.rows[j]["B"]
            C1, C2 = ch.rows[i]["C"], ch.rows[j]["C"]
            D1, D2 = ch.rows[i]["D"], ch.rows[j]["D"]
            # (3) D = eta*dA + beta_o on the fibre
            assert D1[0] == eta * A1[1][0] + beta_o
            assert D2[0] == eta * A2[1][0] + beta_o
            # differences (a,d) for A,B,C
            dA = (A1[0][0] - A2[0][0], A1[1][0] - A2[1][0])
            dB = (B1[0][0] - B2[0][0], B1[1][0] - B2[1][0])
            dC = (C1[0][0] - C2[0][0], C1[1][0] - C2[1][0])
            Delta = dA[1]
            # (1) a_A-a_A'=-r*Delta; D-D'=eta*Delta; U-U'=(s-r)*Delta
            assert dA[0] == -rho * Delta
            assert D1[0] - D2[0] == eta * Delta
            assert (ch.rows[i]["U"][0] - ch.rows[j]["U"][0]) == (ch.s - rho) * Delta
            # four universal linear relations among the 6 coordinates
            assert dA[0] + rho * dA[1] == 0
            assert dC[1] - eta * dA[1] == 0
            # relation (iii): dB[0]+s*dB[1] = (s-rho)*Delta
            assert dB[0] + ch.s * dB[1] == (ch.s - rho) * Delta
            # relation (iv): dC[0]+v*dC[1] = dB[0]+v*dB[1]
            assert dC[0] + ch.v * dC[1] == dB[0] + ch.v * dB[1]
            # (4) distinctness: all six coordinate vectors / walks distinct
            assert Delta != 0
            assert dA != (0, 0) and dB != (0, 0) and dC != (0, 0)
            if rho != ch.u:
                assert D1 != D2
    print(f"  [{name}] rho={rho} eta={eta}: fibre affine law, 4 relations, Delta!=0, "
          f"A/B/C/D injective on {npairs} colliding pairs: PASS")
    return True


def check_denominator_growth(ch, rho, name):
    """m3 f7 integer denominator growth for 1D integer scalar graphs."""
    rho = Fraction(rho)
    p_r, q_r = rho.numerator, rho.denominator
    eta = (rho - ch.u) / ch.c
    p_e, q_e = eta.numerator, eta.denominator
    from math import lcm
    Q = lcm(q_r, q_e)
    ok = True
    npairs = 0
    for o, idxs in ch.output_groups(rho).items():
        for i, j in itertools.combinations(idxs, 2):
            npairs += 1
            Delta = ch.rows[i]["A"][1][0] - ch.rows[j]["A"][1][0]
            assert Delta.denominator == 1
            assert Delta % q_r == 0, (Delta, q_r)
            assert Delta % q_e == 0, (Delta, q_e)
            assert Delta % Q == 0
            dD = ch.rows[i]["D"][0] - ch.rows[j]["D"][0]
            assert dD.denominator == 1
            assert dD % abs(p_e) == 0, (dD, p_e)
    print(f"  [{name}] rho={p_r}/{q_r}, eta={p_e}/{q_e}: q_r|Delta, q_eta|Delta, "
          f"Q={Q}|Delta, |p_eta| | (D-D') on {npairs} pairs: PASS")
    return True


def check_m9_identities(ch, rho, name):
    rho = Fraction(rho)
    if rho == ch.u:
        return True  # W_u undefined; m9 identities are stated for r != s,u
    Z = lambda w: ch.Z(w, rho)
    W = lambda w: ch.W(w, rho)
    U = lambda w: w["U"]
    D = lambda w: w["D"]
    Y = lambda w: w["Y"]
    A = lambda w: w["A"]
    H = ch.Hfun
    Ht = ch.Htuple
    lhs1 = Ht((Z, W))
    rhs1 = H(Z) + (Ht((D, U)) - H(U)) + ch.Icond(U, W, Z)
    ok1 = (lhs1 == rhs1)
    lhs2 = ch.Icond(U, Y, Z) + ch.I(Z, W)
    rhs2 = H(W) - (Ht((D, U)) - H(U))
    ok2 = (lhs2 == rhs2)
    # extra diagnostic (NOT claimed by m9): H(A|Y) vs H(D|U)
    diag = (Ht((A, Y)) - H(Y) == Ht((D, U)) - H(U))
    print(f"  [{name}] rho={rho}: H(Z,W)=H(Z)+H(D|U)+I(U;W|Z) {ok1}; "
          f"J+K=H(W)-H(D|U) {ok2}  (extra H(A|Y)=H(D|U): {diag})")
    return ok1 and ok2


def transformed_w3a(r_new):
    """Scale W3a (integer collision at r0=3) to integer graph with rational
    collision slope r_new, preserving the genuine chain combinatorics."""
    from oracle import Fraction as _F  # noqa
    lam = Fraction(r_new) / 3
    # a''=L*lam*a, d''=L*d with L clearing denominators
    from math import lcm
    L = lcm(lam.denominator, 1)
    a_base = [-2, 1, -2]
    d_base = [-3, -2, -1]
    a2 = [L * lam * a for a in a_base]
    d2 = [L * d for d in d_base]
    graph = Graph([((Fraction(a),), (Fraction(d),)) for a, d in zip(a2, d2)])
    params = dict(s=lam * 0, v=lam * 1, u=lam * 2, c=lam * 1)
    return graph, params


def check_m8_T(ch, rho, name):
    """m8 f1/f8: T_r identities and T^2 <= E[C] <= T <= T^{(J)}."""
    from incidence import Jlabel, legal_mass_report
    from collections import defaultdict
    rep = legal_mass_report(ch, rho, name)
    T = rep["T"]
    TJ = sum(rep["T_J"].values())
    rho = Fraction(rho)
    keyf = (lambda w: ch.OU(w)) if rho == ch.u else (lambda w: ch.O(w, rho))
    allg = defaultdict(list)
    for i, w in enumerate(ch.rows):
        allg[keyf(w)].append(i)
    EC = Fraction(0)
    for o, idxs in allg.items():
        tot = sum(ch.rows[i]["w"] for i in idxs)
        p = Fraction(tot, ch.D)
        C_o = sum(Fraction(ch.rows[i]["w"], tot) ** 2 for i in idxs)
        EC += p * C_o
    ok = (T * T <= EC <= T <= TJ)
    # also T = sum_o max w exact already in rep; T = sum_o p_o max pi identity
    print(f"  [{name}] rho={rho}: T={T}, E[C]={EC}, T_J={TJ}; T^2<=E[C]<=T<=T_J: {ok}")
    return ok


if __name__ == "__main__":
    ok = True
    W5 = scalar_graph([-2, -1, 0, 1, 2], [0, -2, -2, 2, -1])
    G2 = scalar_graph(range(-3, 4), [d * d for d in range(-3, 4)])
    # 1. rational-slope integer graphs: scaled W3a with collision at r=5/2, 7/3
    for r_new in (Fraction(5, 2), Fraction(7, 3)):
        graph, prm = transformed_w3a(r_new)
        ch = Chain(graph, prm["s"], prm["v"], prm["u"], prm["c"])
        # count colliding pairs at r_new
        npairs = sum(len(v) * (len(v) - 1) // 2
                     for v in ch.output_groups(r_new).values())
        print(f"  [scaled W3a r={r_new}] params s={prm['s']} v={prm['v']} "
              f"u={prm['u']} c={prm['c']} walks={len(ch.rows)} pairs={npairs}")
        assert npairs > 0
        ok &= check_fibre_law_and_relations(ch, r_new, f"scaled W3a r={r_new}")
        ok &= check_denominator_growth(ch, r_new, f"scaled W3a r={r_new}")
        ok &= check_m9_identities(ch, r_new, f"scaled W3a r={r_new}")
    # 2. m9 identities and m8 T chains on controls
    for G, params, rhos, nm in [
        (W5, (0, 1, 2, 1), [3, -1, 2], "W5"),
        (G2, (0, 1, 2, 1), [3, -1, 2], "G2"),
    ]:
        ch = Chain(G, *params)
        for rho in rhos:
            ok &= check_m9_identities(ch, rho, nm)
            ok &= check_m8_T(ch, rho, nm)
    # 3. G3
    U_VALUES = list(range(6)); V_VALUES = [4 ** j for j in range(36)]
    lines = [((Fraction(u % 3), Fraction(0)), (Fraction(-u), Fraction(v)))
             for u in U_VALUES for v in V_VALUES]
    G3 = Graph(lines); ch3 = Chain(G3, 0, 1, 2, 2)
    for rho in [1, -2]:
        ok &= check_m9_identities(ch3, rho, "G3")
        ok &= check_m8_T(ch3, rho, "G3")
    print("\nBOARD LEMMA ORACLE VERIFICATION:", "ALL PASS" if ok else "FAIL")
    raise SystemExit(0 if ok else 1)
