#!/usr/bin/env python3
"""Exact legal-walk mass T_r, same-J weights and Round-10 necessary-reservoir checks."""
from __future__ import annotations

from collections import defaultdict
from fractions import Fraction
from math import gcd

from oracle import LogVec, entropy_weights, int_logvec, vadd, vsub, vmul
from checks import frac_log2_pos, lv_sign_interval


def interval_of_logvec(lv: LogVec, dps=80):
    from mpmath import iv
    iv.dps = dps
    total = iv.mpf(0)
    for p, c in lv.c.items():
        total = total + iv.mpf(c.numerator) / iv.mpf(c.denominator) * (iv.log(p) / iv.log(2))
    return total


def interval_of_two_neg_log(lv: LogVec, dps=80):
    """interval for 2^(-lv)."""
    from mpmath import iv
    iv.dps = dps
    x = interval_of_logvec(lv, dps)
    return iv.exp(-x * iv.log(2))


def exact_ge_rat_vs_2neg(r: Fraction, lv: LogVec, dps=100):
    """Certify r >= 2^{-lv} (r>=0).  Returns (True/False, certified)."""
    from mpmath import iv
    iv.dps = dps
    lo, hi = iv.mpf(r.numerator) / iv.mpf(r.denominator), None
    val = interval_of_two_neg_log(lv, dps)
    if r <= 0:
        return False, True
    rat = iv.mpf(r.numerator) / iv.mpf(r.denominator)
    if rat.a >= val.b:
        return True, True
    if rat.b < val.a:
        return False, True
    return None, False


def exact_le_rat_vs_2neg(r: Fraction, lv: LogVec, dps=100):
    """Certify r <= 2^{-lv}."""
    from mpmath import iv
    iv.dps = dps
    val = interval_of_two_neg_log(lv, dps)
    rat = iv.mpf(r.numerator) / iv.mpf(r.denominator)
    if rat.b <= val.a:
        return True, True
    if rat.a > val.b:
        return False, True
    return None, False


def Jlabel(ch, w):
    """Dyadic endpoint-degree bin pair J=(floor log2 deg_s(U), floor log2 deg_v(V))."""
    return (ch.deg_s[w["U"]].bit_length() - 1,
            ch.deg_v[w["V"]].bit_length() - 1)


def legal_mass_report(ch, rho, name=""):
    """Compute exact T_rho, same-J T, L histograms, entropy checks."""
    rho = Fraction(rho)
    groups = ch.output_groups(rho)
    # For T_r we need ALL outputs, including singleton fibers (posterior max=1)
    allg = defaultdict(list)
    for i, w in enumerate(ch.rows):
        if rho == ch.u:
            key = ch.OU(w)
        else:
            key = ch.O(w, rho)
        allg[key].append(i)

    # T_r = sum_o max_xi p(xi) = (1/D) * sum_o max_{i in o} w_i
    T_num = 0
    Tj = defaultdict(int)   # per J value: sum max weights among same-J in output
    Jvals = sorted({Jlabel(ch, ch.rows[i]) for ids in allg.values() for i in ids})
    for o, idxs in allg.items():
        T_num += max(ch.rows[i]["w"] for i in idxs)
        for j in Jvals:
            sub = [i for i in idxs if Jlabel(ch, ch.rows[i]) == j]
            if sub:
                Tj[j] += max(ch.rows[i]["w"] for i in sub)
    T = Fraction(T_num, ch.D)
    Tj = {j: Fraction(Tj[j], ch.D) for j in sorted(Tj)}

    # H(U|O_r) = H(U,O_r)-H(O_r) exact LogVec
    U = lambda w: w["U"]
    Y = lambda w: w["Y"]
    if rho == ch.u:
        keyf = lambda w: ch.OU(w)
    else:
        keyf = lambda w: ch.O(w, rho)
    H_UO = ch.Hfun(lambda w: (keyf(w), w["U"]))
    H_O = ch.Hfun(keyf)
    H_U_given_O = H_UO - H_O
    # certify T_r >= 2^{-H(U|O_r)} (m1 basic inequality)
    # Scope: m1 uses r not in {s,u}; at rho=s the set O_s=(U,Y) already contains U
    # and the bound H(Xi|O_s)=H(U|O_s) fails, so at rho=s the check is not claimed.
    if rho != ch.s:
        ok_ge, cert = exact_ge_rat_vs_2neg(T, H_U_given_O)
    else:
        ok_ge, cert = None, False
    # E log L_o and H(Xi|O_r)
    E_logL = LogVec()
    for o, idxs in allg.items():
        wsum = sum(ch.rows[i]["w"] for i in idxs)
        E_logL = E_logL + int_logvec(len(idxs)).scale(Fraction(wsum, ch.D))
    walk = lambda w: (w["A"], w["B"], w["C"])
    H_walk_given_O = ch.Hfun(lambda w: (keyf(w), walk(w))) - H_O
    # same-J conditional entropy H(U|O_r,J)
    H_UOJ = ch.Hfun(lambda w: (keyf(w), Jlabel(ch, w), w["U"]))
    H_OJ = ch.Hfun(lambda w: (keyf(w), Jlabel(ch, w)))
    H_U_given_OJ = H_UOJ - H_OJ
    if rho != ch.s:
        ok_ge_J, cert_J = exact_ge_rat_vs_2neg(sum(Tj.values()), H_U_given_OJ)
    else:
        ok_ge_J, cert_J = None, False

    out = {
        "name": name, "rho": rho, "colors": len(allg), "fibers": len(groups),
        "T": T, "T_J": Tj, "H(U|O)": H_U_given_O, "H(Xi|O)": H_walk_given_O,
        "E log L": E_logL, "m1_T_ge_2neg": (ok_ge, cert),
        "m1_TJ_ge_2neg": (ok_ge_J, cert_J), "Jvals": sorted(Jvals),
    }
    return out


def round10_reservoir_check(ch, rho, delta=Fraction(1, 10)):
    """Independent check of Round-10 m1 Theorem 1 on every output fiber.

    w = H(U|O_r); choose T = w + delta, tau = T - delta/2 = w + delta/2.
    G = {o: H_o <= tau}.  Check:
      Pr(G) >= delta/(2T-delta),
      for o in G: C_o >= 2^{-tau}, maxatom >= 2^{-tau},
      transversal mass sum_{o in G} p_o maxatom_o >= 2^{-tau} Pr(G).
    All comparisons certified with mpmath interval arithmetic (dps=100).
    """
    from mpmath import iv
    iv.dps = 100
    rho = Fraction(rho)
    if rho == ch.s:
        return {"skipped": True, "rho": rho,
                "reason": "O_s=(U,Y); (U,O_s) does not recover the walk and H(U|O_s)=0"}
    if rho == ch.u:
        keyf = lambda w: ch.OU(w)
    else:
        keyf = lambda w: ch.O(w, rho)
    allg = defaultdict(list)
    for i, w in enumerate(ch.rows):
        allg[keyf(w)].append(i)
    H_UO = ch.Hfun(lambda w: (keyf(w), w["U"]))
    H_O = ch.Hfun(keyf)
    wlv = H_UO - H_O            # H(U|O_r)
    d = Fraction(delta)
    tau = wlv + LogVec({})     # placeholder
    tau = wlv + int_logvec(2).scale(d / 2)   # w + delta/2  (LogVec; delta bits = (delta)*log2 2)
    # T = w + delta
    Tlv = wlv + int_logvec(2).scale(d)
    # classify outputs by H_o <= tau
    G_mass_num = 0
    good = []
    for o, idxs in allg.items():
        tot = sum(ch.rows[i]["w"] for i in idxs)
        intw = {i: ch.rows[i]["w"] for i in idxs}
        H_o = entropy_weights(intw, tot)   # posterior entropy uses same weights/tot
        # compare H_o <= tau via interval sign of tau - H_o
        diff = tau - H_o
        sgn = lv_sign_interval(diff, dps=100)
        if sgn is not None and sgn >= 0:
            G_mass_num += tot
            good.append((o, idxs, tot))
    PrG = Fraction(G_mass_num, ch.D)
    # RHS1 = delta/(2T - delta) where T=w+delta (real).  Compare PrG >= delta/(2w+delta).
    # equivalently PrG*(2w+delta) - delta >= 0; w=wlv.
    wint = interval_of_logvec(wlv, 100)
    dl = iv.mpf(d.numerator) / iv.mpf(d.denominator)
    if PrG == 1:
        sw = lv_sign_interval(wlv, dps=100)
        mass_bound_cert = (sw is not None and sw >= 0)
        lhs1 = iv.mpf([0, 0])
        if sw is not None and sw > 0:
            lhs1 = 2 * wint
    elif PrG == 0:
        mass_bound_cert = False
        lhs1 = iv.mpf([-1, -1])
    else:
        lhs1 = iv.mpf(PrG.numerator) / iv.mpf(PrG.denominator) * (2 * wint + dl) - dl
        mass_bound_cert = (lhs1.a >= 0)
    # Each good fiber: C_o >= 2^{-tau}, maxatom >= 2^{-tau}
    ok_coll = True
    ok_max = True
    trans_mass = Fraction(0)
    for o, idxs, tot in good:
        weights = {i: Fraction(ch.rows[i]["w"], tot) for i in idxs}
        C_o = sum(p * p for p in weights.values())
        maxatom = max(weights.values())
        ge1, cert1 = exact_ge_rat_vs_2neg(C_o, tau, 100)
        ge2, cert2 = exact_ge_rat_vs_2neg(maxatom, tau, 100)
        if not (ge1 and cert1):
            ok_coll = False
        if not (ge2 and cert2):
            ok_max = False
        p_o = Fraction(tot, ch.D)
        trans_mass += p_o * maxatom
    # transversal bound: trans_mass >= 2^{-tau} PrG
    # compare trans_mass / PrG >= 2^{-tau} (exact rational vs 2^{-tau})
    if PrG > 0:
        ratio = trans_mass / PrG
        ge3, cert3 = exact_ge_rat_vs_2neg(ratio, tau, 100)
    else:
        ge3, cert3 = False, False
    return {
        "rho": rho, "delta": d, "PrG": PrG,
        "mass_bound": (mass_bound_cert, float(lhs1.a), float(lhs1.b)),
        "all_collision_ge": ok_coll, "all_maxatom_ge": ok_max,
        "transversal_ge": (ge3, cert3), "n_good": len(good),
        "n_fibers": len(allg),
    }
