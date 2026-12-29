#!/usr/bin/env python3
"""Artifact verifier: exact witnesses, old-cap arithmetic, chord determinants,
scalar embedding of the 216-line control, and final summary."""
from fractions import Fraction
import itertools
import sympy as sp

from oracle import Graph, Chain, LogVec, vadd, vsub, vmul, int_logvec
from checks import lv_sign_interval, frac_log2_pos


def scalar_graph(dirs, avec):
    return Graph([((Fraction(a),), (Fraction(d),)) for d, a in zip(dirs, avec)])


def verify_old_cap_algebra():
    h = sp.symbols("h", positive=True)
    delta = 1 + 1 / (h - 1) - h - (2 * h - 2) / h
    F = h**3 - 4 * h + 2
    expr = sp.simplify(delta + F / (h * (h - 1)))
    assert expr == 0, expr
    # R(h)=2(h-1)^2/h = (2h-2) - (2h-2)/h ; at h=5/3
    h0 = sp.Rational(5, 3)
    vals = {
        "h": h0,
        "R(h)": sp.simplify(2 * (h0 - 1) ** 2 / h0),
        "a=2h-2": sp.simplify(2 * h0 - 2),
        "z0=1/(h-1)": sp.simplify(1 / (h0 - 1)),
        "b_old=1+z0-h": sp.simplify(1 + 1 / (h0 - 1) - h0),
        "a/h": sp.simplify((2 * h0 - 2) / h0),
        "delta": sp.simplify(delta.subs(h, h0)),
        "target_h+a/h": sp.simplify(h0 + (2 * h0 - 2) / h0),
        "old_cap_1+z0": sp.simplify(1 + 1 / (h0 - 1)),
        "a/h - R": sp.simplify((2 * h0 - 2) / h0 - 2 * (h0 - 1) ** 2 / h0),
        "b_old - a/h": sp.simplify(1 + 1 / (h0 - 1) - h0 - (2 * h0 - 2) / h0),
    }
    print("\n### Old-cap algebra (sympy exact)")
    for k, v in vals.items():
        print(f"  {k} = {v}  ({float(v):.10f})")
    # corrected identity check: true I(Z;U|W) vs false H(Z,W)-h; difference = H(U)-H(W)
    # verified on G3 below.
    return True


def verify_witnesses():
    print("\n### Minimal witness verification")
    ok = True
    # W3a: collision at rho != u with D != D'
    G = scalar_graph([-3, -2, -1], [-2, 1, -2])
    ch = Chain(G, 0, 1, 2, 1)
    groups = ch.output_groups(3)
    pairs = []
    for o, idxs in groups.items():
        for i, j in itertools.combinations(idxs, 2):
            ri, rj = ch.rows[i], ch.rows[j]
            dA = vsub(ri["A"][1], rj["A"][1])
            dD = vsub(ri["D"], rj["D"])
            assert dD == vmul((Fraction(3) - ch.u) / ch.c, dA)
            assert ri["D"] != rj["D"] and ri["U"] != rj["U"]
            pairs.append((ri, rj))
    assert len(pairs) == 1
    print(f"  W3a (3 lines): off-diagonal O_3 collision with D!=D', U!=U'  [pairs={len(pairs)}] PASS")
    # W3b: collision at O_u with D == D'
    G = scalar_graph([-3, -2, -1], [0, -2, -2])
    ch = Chain(G, 0, 1, 2, 1)
    groups = ch.output_groups(2)   # O_u
    cnt = 0
    for o, idxs in groups.items():
        for i, j in itertools.combinations(idxs, 2):
            ri, rj = ch.rows[i], ch.rows[j]
            assert ri["D"] == rj["D"] and ri["U"] != rj["U"]
            cnt += 1
    assert cnt == 2
    print(f"  W3b (3 lines): off-diagonal O_u collisions all with D=D', U!=U'  [pairs={cnt}] PASS")
    # W5: combined nondegenerate witness
    G = scalar_graph([-2, -1, 0, 1, 2], [0, -2, -2, 2, -1])
    ch = Chain(G, 0, 1, 2, 1)
    assert max(ch.deg_s.values()) >= 2 and max(ch.deg_v.values()) >= 2
    H = ch.Hfun
    HU, HW, HY, HA = H(lambda w: w["U"]), H(lambda w: ch.W(w, 3)), H(lambda w: w["Y"]), H(lambda w: w["A"])
    Z = lambda w: ch.Z(w, 3)
    W = lambda w: ch.W(w, 3)
    HZW = ch.Htuple((Z, W))
    I_ZUW = ch.Icond(Z, lambda w: w["U"], W)
    I_ZU = ch.I(Z, lambda w: w["U"])
    K = ch.I(Z, W)
    assert I_ZUW == I_ZU - K
    assert I_ZUW == HZW - HW - HA + HU
    false_val = HZW - HA
    assert I_ZUW != false_val and (I_ZUW - false_val) == HU - HW
    assert HU != HW and HY != HW
    # corrected f10 forms
    J = ch.Icond(lambda w: w["U"], lambda w: w["Y"], Z)
    assert ch.I(Z, lambda w: w["Y"]) == K + HY - HW
    assert J + K == ch.I(lambda w: w["A"], lambda w: w["Y"]) - HY + HW
    print("  W5 (5 lines, both s/v fiber max=2): all corrected identities and false-identity "
          "refutations PASS")
    print(f"     H(Z,W)={HZW.approx():.6f}; I(Z;U|W)={I_ZUW.approx():.6f}; "
          f"false H(Z,W)-H(A)={false_val.approx():.6f}; diff=H(U)-H(W)={(HU-HW).approx():.6f}")
    print(f"     H(Y)-H(W)={(HY-HW).approx():.6f} (refutes f10 forms K=I(Z;Y), J+K=I(A;Y))")
    # cross-check K_r != I(Z;Y), J+K != I(A;Y)
    assert K != ch.I(Z, lambda w: w["Y"]) and (J + K) != ch.I(lambda w: w["A"], lambda w: w["Y"])
    return ok


def scalar_embedding_G3():
    """Find an integer linear functional L(x,y)=p*x+q*y injective on the finite union
    of direction and projection value vectors of the 216-line control, so that the
    scalar embedded graph has identical chain and entropy profiles; then verify the
    chord determinant on colliding pairs."""
    print("\n### Scalar integer-functional embedding of the 216-line control")
    U_VALUES = list(range(6))
    V_VALUES = [4 ** j for j in range(36)]
    lines = [((u % 3, 0), (-u, v)) for u in U_VALUES for v in V_VALUES]
    s, v, u, c, r, t = 0, 1, 2, 2, 1, -2
    G_orig = Graph([((Fraction(a0), Fraction(a1)), (Fraction(d0), Fraction(d1)))
                    for (a0, a1), (d0, d1) in lines])
    ch_o = Chain(G_orig, s, v, u, c)
    # collect every vector value occurring in any variable on any legal walk
    vals = set()
    for w in ch_o.rows:
        for key in ("A", "B", "C"):
            vals.add(w[key][0])
            vals.add(w[key][1])
        for key in ("U", "V", "Y"):
            vals.add(w[key])
        vals.add(w["D"])
        vals.add(w["X"])
        for tt in (r, t):
            vals.add(ch_o.Z(w, tt))
            vals.add(ch_o.W(w, tt))
    pi = sorted(vals, key=str)
    # find integer (p,q) injective on this finite set
    pq = None
    for q in range(1, 7):
        for p in range(-100, 101):
            if p == 0 and q == 0:
                continue
            imgs = [p * x[0] + q * x[1] for x in pi]
            if len(set(imgs)) == len(imgs):
                pq = (p, q)
                break
        if pq:
            break
    assert pq is not None
    p, q = pq
    L = lambda vec: Fraction(p) * vec[0] + Fraction(q) * vec[1]
    dirs_scalar = [L((-u, v)) for u in U_VALUES for v in V_VALUES]
    assert len(set(dirs_scalar)) == 216
    scalar_lines = []
    for a, d in lines:
        assert L(vadd(a, vmul(Fraction(3, 7), d))) == (
            vadd((L(a),), vmul(Fraction(3, 7), (L(d),)))[0])
        scalar_lines.append(((L(a),), (L(d),)))
    G_scalar = Graph(scalar_lines)
    ch_s = Chain(G_scalar, s, v, u, c)
    assert len(ch_o.rows) == len(ch_s.rows) == 46656
    for rho in (r, t):
        assert ch_o.Hfun(lambda w: ch_o.Z(w, rho)) == ch_s.Hfun(lambda w: ch_s.Z(w, rho))
        assert ch_o.Hfun(lambda w: ch_o.W(w, rho)) == ch_s.Hfun(lambda w: ch_s.W(w, rho))
    assert ch_o.Hfun(lambda w: w["Y"]) == ch_s.Hfun(lambda w: w["Y"])
    assert ch_o.Hfun(lambda w: w["U"]) == ch_s.Hfun(lambda w: w["U"])
    assert (ch_o.Htuple((lambda w: ch_o.Z(w, r), lambda w: ch_o.W(w, r)))
            == ch_s.Htuple((lambda w: ch_s.Z(w, r), lambda w: ch_s.W(w, r))))
    print(f"  L(x,y)={p}x+{q}y injective on all direction/projection value vectors; "
          f"scalar graph has 216 lines, 46656 walks and identical exact entropy profiles. PASS")

    # chord-slope determinant check on colliding pairs of the scalar graph at rho=r=1
    ch = ch_s
    rho = Fraction(r)
    groups = ch.output_groups(rho)
    n_pairs = 0
    for o, idxs in groups.items():
        for i, j in itertools.combinations(idxs, 2):
            ri, rj = ch.rows[i], ch.rows[j]
            alpha, a_alpha = ri["A"][1][0], ri["A"][0][0]
            alpha2, a_alpha2 = rj["A"][1][0], rj["A"][0][0]
            # chord slope equals -rho  <=>  a(alpha)-a(alpha') = -rho (alpha-alpha')
            assert a_alpha - a_alpha2 == -rho * (alpha - alpha2)
            # equivalent determinant det[[a_diff, alpha_diff], [-rho, 1]] = 0
            det = (a_alpha - a_alpha2) * 1 - (alpha - alpha2) * (-rho)
            assert det == 0
            gamma, gamma2 = ri["D"][0], rj["D"][0]
            assert gamma - gamma2 == (rho - ch.u) * (alpha - alpha2) / ch.c
            n_pairs += 1
    print(f"  chord determinant a(alpha)-a(alpha') = -rho(alpha-alpha') and "
          f"D-shift hold on all {n_pairs} colliding pairs at rho={rho}. PASS")

    # vector chord identity directly in Q^2 on the original graph
    ch0 = ch_o
    groups0 = ch0.output_groups(rho)
    n0 = 0
    for o, idxs in groups0.items():
        for i, j in itertools.combinations(idxs, 2):
            ri, rj = ch0.rows[i], ch0.rows[j]
            dA = vsub(ri["A"][1], rj["A"][1])
            aA = vsub(ri["A"][0], rj["A"][0])
            assert aA == vmul(-rho, dA)   # vector chord identity (A(alpha)-A(alpha')=-rho(alpha-alpha'))
            n0 += 1
    print(f"  vector chord identity A(alpha)-A(alpha')=-rho(alpha-alpha') in Q^2 holds on "
          f"all {n0} colliding pairs at rho={rho}. PASS")
    return True


def verify_P3_false_vs_true_G3():
    """Exact G3 differences for false identities and corrected values."""
    print("\n### G3 (216-line) corrected vs false identity values")
    U_VALUES = list(range(6))
    V_VALUES = [4 ** j for j in range(36)]
    lines = [((Fraction(u % 3), Fraction(0)), (Fraction(-u), Fraction(v)))
             for u in U_VALUES for v in V_VALUES]
    G = Graph(lines)
    ch = Chain(G, 0, 1, 2, 2)
    r = Fraction(1)
    Z = lambda w: ch.Z(w, r)
    W = lambda w: ch.W(w, r)
    H = ch.Hfun
    Ht = ch.Htuple
    HU, HW, HY, HA = H(lambda w: w["U"]), H(W), H(lambda w: w["Y"]), H(lambda w: w["A"])
    HZW = Ht((Z, W))
    I_ZUW = ch.Icond(Z, lambda w: w["U"], W)
    I_ZU = ch.I(Z, lambda w: w["U"])
    K = ch.I(Z, W)
    J = ch.Icond(lambda w: w["U"], lambda w: w["Y"], Z)
    assert I_ZUW == I_ZU - K == HZW - HW - HA + HU
    false_val = HZW - HA
    assert I_ZUW != false_val and I_ZUW - false_val == HU - HW
    assert K == LogVec.zero()
    assert K != ch.I(Z, lambda w: w["Y"])
    assert J + K != ch.I(lambda w: w["A"], lambda w: w["Y"])
    print(f"  H(A)={HA.approx():.9f}, H(U)={HU.approx():.9f}, H(W_r)={HW.approx():.9f}, "
          f"H(Y)={HY.approx():.9f}, H(Z_r,W_r)={HZW.approx():.9f}")
    print(f"  K_r=I(Z_r;W_r)={K.approx():.9f} (=0 exactly)")
    print(f"  I(Z_r;U|W_r)={I_ZUW.approx():.9f} = I(Z_r;U)-K_r = {I_ZU.approx():.9f}")
    print(f"  false H(Z_r,W_r)-H(A)={false_val.approx():.9f}; "
          f"difference H(U)-H(W_r)={(HU-HW).approx():.9f}")
    print(f"  I(Z_r;Y)={ch.I(Z, lambda w: w['Y']).approx():.9f} != K_r; "
          f"I(A;Y)={ch.I(lambda w: w['A'], lambda w: w['Y']).approx():.9f} != J_r+K_r")
    # note on m9 unsubmitted identity H(Z,W)=h-1+Q(s;r,v): test normalized by log2 N
    # Q(s;r,v)=H(Z_r,V); h=H(A)/log2 N with M:=|G|, N=216 gives one candidate numeric.
    import math
    Qrv = Ht((Z, lambda w: w["V"]))
    logM = math.log2(G.N)
    lhs = HZW.approx() / logM
    rhs = (HA.approx() - logM + Qrv.approx()) / logM
    print(f"  (m9-style test with M=|G|: H(Z,W)/logM={lhs:.6f} vs h-1+Q/logM={rhs:.6f}; "
          f"difference {lhs-rhs:.6f} != 0)")
    return True


if __name__ == "__main__":
    ok = True
    ok &= verify_old_cap_algebra()
    ok &= verify_witnesses()
    ok &= scalar_embedding_G3()
    ok &= verify_P3_false_vs_true_G3()
    print("\nARTIFACT VERIFIER:", "ALL PASS" if ok else "FAIL")
    raise SystemExit(0 if ok else 1)
