#!/usr/bin/env python3
"""Print exact details of minimal witnesses W3a,W3b,W3c and the combined W5 witness."""
from fractions import Fraction
from oracle import Graph, Chain
from checks import lv_sign_interval


def scalar_graph(dirs, avec):
    return Graph([((Fraction(a),), (Fraction(d),)) for d, a in zip(dirs, avec)])


def detail(name, dirs, avec, s, v, u, c, rho):
    G = scalar_graph(dirs, avec)
    ch = Chain(G, s, v, u, c)
    print(f"\n### {name}: dirs={dirs}, a={avec}, s={s},v={v},u={u},c={c},rho={rho}")
    print(f"  |G|={G.N}, walks={len(ch.rows)}, deg_s={sorted(ch.deg_s.values())}, deg_v={sorted(ch.deg_v.values())}")
    for rho_ in (rho, u):
        groups = ch.output_groups(rho_)
        stats = ch.posterior_stats(groups)
        n = 0
        print(f"  outputs at rho={rho_}: nontrivial fibers={len(groups)}")
        for st in stats:
            idxs = st["idxs"]
            print(f"   o={st['o']} L={len(idxs)} p_o={st['p_o']} C_o={st['coll']} maxatom={st['maxatom']}")
            for i, j in [(idxs[a], idxs[b]) for a in range(len(idxs)) for b in range(a + 1, len(idxs))]:
                ri, rj = ch.rows[i], ch.rows[j]
                print(f"     pair: A={ri['A']} vs {rj['A']}; D={ri['D']} vs {rj['D']}; U={ri['U']} vs {rj['U']}")
                n += 1
        print(f"   total off-diagonal pairs={n}")
    HU = ch.Hfun(lambda w: w["U"])
    HW = ch.Hfun(lambda w: ch.W(w, rho))
    HY = ch.Hfun(lambda w: w["Y"])
    H_ZW = ch.Htuple((lambda w: ch.Z(w, rho), lambda w: ch.W(w, rho)))
    H_A = ch.Hfun(lambda w: w["A"])
    I_ZUW = ch.Icond(lambda w: ch.Z(w, rho), lambda w: w["U"], lambda w: ch.W(w, rho))
    I_ZU = ch.I(lambda w: ch.Z(w, rho), lambda w: w["U"])
    K = ch.I(lambda w: ch.Z(w, rho), lambda w: ch.W(w, rho))
    print(f"  H(U)={HU.approx():.6f} H(W_r)={HW.approx():.6f} H(Y)={HY.approx():.6f} H(A)={H_A.approx():.6f}")
    print(f"  H(Z_r,W_r)={H_ZW.approx():.6f}; I(Z_r;U|W_r)={I_ZUW.approx():.6f}; I(Z_r;U)={I_ZU.approx():.6f}; K_r={K.approx():.6f}")
    print(f"  H(U)-H(W_r)={(HU-HW).approx():.6f}; H(Y)-H(W_r)={(HY-HW).approx():.6f}")
    # verify exact identity differences
    from oracle import LogVec
    assert I_ZUW == I_ZU - K
    print("  exact identity I(Z;U|W)=I(Z;U)-K_r: PASS")


if __name__ == "__main__":
    detail("W3a_coll_r", [-3, -2, -1], [-2, 1, -2], 0, 1, 2, 1, 3)
    detail("W3b_coll_u", [-3, -2, -1], [0, -2, -2], 0, 1, 2, 1, 3)
    detail("W3c_entropy", [-3, -2, -1], [-2, -2, -2], 0, 1, 2, 1, 3)
    detail("W5_combined", [-2, -1, 0, 1, 2], [0, -2, -2, 2, -1], 0, 1, 2, 1, 3)
