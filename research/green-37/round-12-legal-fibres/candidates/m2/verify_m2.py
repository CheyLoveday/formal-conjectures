#!/usr/bin/env python3
"""Deterministic controls for the m2 near-kernel/pencil stability report.

All graph/probability data are exact Fractions. Entropies are evaluated with
high-precision sympy if available, otherwise float64; inequalities whose
margins are certified symbolically/rational are marked. Float diagnostics are
never used as asymptotic certificates.
"""
import math, sys, hashlib
from collections import Counter, defaultdict
from fractions import Fraction
from m2_engine import Chain
from stability import (exact_Qr, exact_kernel_and_projector, numeric_Qr,
                       numeric_spectrum, pencil_matrices, exact_nullspace, Qr_log_float)

try:
    import sympy as sp
    def ln_frac(fr):
        return float(sp.log(sp.Rational(fr.numerator, fr.denominator)).evalf(40))
    HAVE_SP = True
except Exception:
    HAVE_SP = False
    def ln_frac(fr):
        return math.log(float(fr))


def log_stats(ch):
    """Natural-log entropy diagnostics (used with QNS in nats)."""
    pZ = ch.dist(lambda st: st['Z'])
    pW = ch.dist(lambda st: st['W'])
    pZW = ch.dist(lambda st: (st['Z'], st['W']))
    pU = ch.dist(lambda st: st['U'])
    pUW = ch.dist(lambda st: (st['U'], st['W']))
    def H(d):
        return -sum(float(p) * ln_frac(p) for p in d.values() if p > 0)
    HZ, HW, HZW, HU, HUW = map(H, (pZ, pW, pZW, pU, pUW))
    return dict(HZ=HZ, HW=HW, HZW=HZW, HU=HU, HUW=HUW,
                K=HZ + HW - HZW, IUW=HU + HW - HUW)


def matched_lines(k, n):
    L = n + 1
    lines = []
    for j in range(k):
        U = j * L
        for z in range(1, n + 1):
            lines.append((U, z - U))
    return lines


def product_stats(ch1, ch2):
    def joint(ch):
        d = Counter()
        for st in ch.states:
            d[(st['Z'], st['W'], st['U'])] += st['w']
        return d, ch.DEN
    d1, den1 = joint(ch1)
    d2, den2 = joint(ch2)
    out = Counter()
    for (z1, w1, u1), c1 in d1.items():
        for (z2, w2, u2), c2 in d2.items():
            out[((z1, z2), (w1, w2), (u1, u2))] += c1 * c2
    def dist(key):
        c = Counter()
        for s, val in out.items():
            c[key(s)] += val
        return {k: Fraction(v, den1 * den2) for k, v in c.items()}
    def H(d):
        return -sum(float(p) * math.log(float(p)) for p in d.values() if p > 0)
    pZ = dist(lambda s: s[0]); pW = dist(lambda s: s[1])
    pZW = dist(lambda s: (s[0], s[1])); pU = dist(lambda s: s[2])
    pUW = dist(lambda s: (s[2], s[1])); pUZ = dist(lambda s: (s[2], s[0]))
    HZ, HW, HZW, HU, HUW, HUZ = map(H, (pZ, pW, pZW, pU, pUW, pUZ))
    return dict(HZ=HZ, HW=HW, HZW=HZW, HU=HU, HUW=HUW, HUZ=HUZ,
                K=HZ + HW - HZW, IUW=HU + HW - HUW, IUZ=HU + HZ - HUZ)


def check_recoveries(ch):
    """Exact recovery checks on all states (legal support; direction uniqueness)."""
    byUO = defaultdict(set); byUW = defaultdict(set); byWY = defaultdict(set)
    for st in ch.states:
        keyUO = (st['U'], st['Z'], st['Y'])
        byUO[keyUO].add((st['A'], st['B'], st['C']))
        keyUW = (st['U'], st['W'])
        byUW[keyUW].add((st['B'], st['C']))
        keyWY = (st['W'], st['Y'])
        byWY[keyWY].add(st['Z'])
    ok1 = all(len(v) == 1 for v in byUO.values())
    ok2 = all(len(v) == 1 for v in byUW.values())
    ok3 = all(len(v) == 1 for v in byWY.values())
    return ok1 and ok2 and ok3


def exact_independence_ZW(ch):
    pZ = ch.dist(lambda st: st['Z'])
    pW = ch.dist(lambda st: st['W'])
    pZW = ch.dist(lambda st: (st['Z'], st['W']))
    return all(pZW.get((z, w), Fraction(0)) == pZ[z] * pW[w]
               for z in pZ for w in pW)


def divergence_checks(ch):
    """Check D(q_w||p_Z) <= chi^2(q_w||p_Z) and
    D(q_w||p_Z) >= (p_W(w)/2) chi^2(q_w||p_Z) on every occurring w."""
    pZ = ch.dist(lambda st: st['Z'])
    pW = ch.dist(lambda st: st['W'])
    pZW = ch.dist(lambda st: (st['Z'], st['W']))
    min_up = 1e9; min_low = 1e9; min_log = 1e9
    for w, pw in pW.items():
        q = {z: pZW.get((z, w), Fraction(0)) / pw for z in pZ}
        D = sum(q[z] * math.log(float(q[z] / pZ[z])) for z in pZ if q[z] > 0)
        chi2 = sum((q[z] - pZ[z]) ** 2 / pZ[z] for z in pZ if pZ[z] > 0)
        min_up = min(min_up, chi2 - D)
        min_low = min(min_low, D - float(pw) * chi2 / 2.0)
        if pw < 1:
            min_log = min(min_log, D - float(pw) * math.log(1.0 / float(pw)) * chi2 / 2.0)
    return min_up, min_low, min_log


def main():
    out = []
    def P(*args):
        s = ' '.join(str(a) for a in args)
        print(s); out.append(s)

    P("M2 VERIFICATION BEGIN")
    P("Have sympy high precision:", HAVE_SP)

    # ---- 1. Matched-pencil exact K=0 / nontrivial kernel control ---------
    k, n = 6, 4
    ch_m = Chain(matched_lines(k, n), 0, 1, 3, -2, 1)
    assert check_recoveries(ch_m)
    assert exact_independence_ZW(ch_m)
    Qm, kdim_m, _ = exact_Qr(ch_m)
    dev_m = ch_m.exact_balance_deviation()
    maxdev = max(abs(x) for w in dev_m for x in dev_m[w].values())
    assert Qm == 0 and maxdev == 0
    P(f"CONTROL matched-pencil k={k} n={n}: N={ch_m.N}, K_nats={log_stats(ch_m)['K']:.6f}, "
      f"kernel_dim={kdim_m}, Q_r={Qm}, max_balance_dev={maxdev}")

    # ---- 2. Four-line covered-regime rational example (Lambda>1/4) -------
    lines4 = [(6, 9), (8, 8), (2, 10), (-3, -2)]
    ch4 = Chain(lines4, s=0, v=1, u=2, c=1, r=3)
    assert check_recoveries(ch4)
    Q4, kdim4, data4 = exact_Qr(ch4)
    # Exact certification that T is an isometry on (ker T)^perp (sigma_+=1).
    cols, rows, piU, piZ, Pmat = pencil_matrices(ch4)
    # orthogonal complement basis of kernel in L2(piU): solve <v,ker>=0
    data4b = data4
    kb = data4b['kernel_basis']
    # use coordinate vectors orthogonal to kernel under piU; simple nullspace of kernel Gram rows
    nU4 = len(cols)
    orth_rows = [[sum(piU[u] * kb[a][u] * (Fraction(1 if u == j else 0))
                      for u in range(nU4)) for j in range(nU4)] for a in range(len(kb))]
    comp_basis = exact_nullspace(orth_rows) if orth_rows else [[Fraction(1 if i==j else 0) for j in range(nU4)] for i in range(nU4)]
    # check ||T v||_Z^2 == ||v||_U^2 for every complement basis vector
    iso_ok = True
    for v in comp_basis:
        Tv = [sum(Pmat[ri][j] * v[j] for j in range(nU4)) for ri in range(len(rows))]
        nUv = sum(piU[j] * v[j] * v[j] for j in range(nU4))
        nZv = sum(piZ[i] * Tv[i] * Tv[i] for i in range(len(rows)))
        if nUv != nZv:
            iso_ok = False
    assert kdim4 == 1 and iso_ok
    st4 = log_stats(ch4)
    lam4 = float(Q4) / (2.0 * st4['IUW'])
    Qlog4 = Qr_log_float(ch4)
    slack_log4 = st4['K'] - 0.5 * Qlog4
    assert slack_log4 >= -1e-9
    P(f"CONTROL 4-line covered example lines={lines4} params=(s,v,u,r,c)=(0,1,2,3,1): "
      f"N={ch4.N}, kernel_dim={kdim4}, T_isometry_on_complement={iso_ok} (sigma_+=1), "
      f"Q_r={Q4} (exact), Q_r^log={Qlog4:.9f}, K_nats={st4['K']:.9f}, "
      f"I(U;W)_nats={st4['IUW']:.9f}, Lambda=Q/(2I)={lam4:.9f}, "
      f"log_Q_slack={slack_log4:.9f}")
    assert lam4 > 0.25

    # ---- 3. Exact balance equivalence / likelihood ratio checks ---------
    cases = [
        ("4-line", lines4, (0, 1, 2, 3, 1)),
        ("7-line-squares", [(d * d, d) for d in range(1, 8)], (0, 1, 2, 3, 1)),
    ]
    for name, lines, (s, v, u, r, c) in cases:
        ch = Chain(lines, s=s, v=v, u=u, c=c, r=r)
        assert check_recoveries(ch)
        dev = ch.exact_balance_deviation()
        maxd = max(abs(x) for w in dev for x in dev[w].values())
        ind = exact_independence_ZW(ch)
        # exact balance iff independence is checked by exact zero test
        bal = (maxd == 0)
        assert ind == bal
        # Lambda_u size identity |Lambda_u| = sum_{B through u} deg_v(V_B)
        E, Lam = ch.lambda_u_sets()
        for u in ch.fib_s:
            rhs = sum(ch.deg_v[ch.P(ch.v, B)] for B in ch.fib_s[u])
            assert len(Lam[u]) == rhs
        P(f"EXACT {name}: N={ch.N}, independent_ZW={ind}, max_balance_dev={maxd}, "
          f"Lambda_u_size_identity=True")
        up, low, lowlog = divergence_checks(ch)
        # min(chi2-D)>=0, min(D-(p_w/2)chi2)>=0, min(D-(p_w log(1/p_w)/2)chi2)>=0
        assert up >= -1e-9 and low >= -1e-9 and lowlog >= -1e-9
        P(f"  divergence controls: min(chi2-D)={up:.6e}, min(D-(p_w/2)chi2)={low:.6e}, "
          f"min(D-(p_w log(1/p_w)/2)chi2)={lowlog:.6e} (all >=0)")

    # ---- 4. QNS on deterministic random rational graphs ------------------
    import random
    random.seed(20261212)
    tested = 0; min_slack = 1e9; worst_graph = None; kernel_nontriv = 0
    QNR = 0; min_log_slack = 1e9
    for trial in range(220):
        N = random.randint(4, 9)
        ds = random.sample(range(-11, 12), N)
        lines = [(random.randint(-7, 7), d) for d in ds]
        s, v, u, r, c = random.choice([
            (0, 1, 2, 3, 1), (0, 1, 3, -1, 2), (0, 2, 1, -1, 3),
            (0, 1, 2, 4, 1), (0, 1, 4, -2, 1)])
        try:
            ch = Chain(lines, s=s, v=v, u=u, c=c, r=r)
        except Exception:
            continue
        if not check_recoveries(ch):
            continue
        Q, kdim, _ = exact_Qr(ch)
        sig, rank, *_ = numeric_spectrum(ch)
        if sig is None:
            continue
        st = log_stats(ch)
        rhs = 0.5 * sig * sig * float(Q)
        slack = st['K'] - rhs
        Qlog = Qr_log_float(ch)
        slack_log = st['K'] - 0.5 * sig * sig * Qlog
        if slack_log < -1e-8:
            raise AssertionError(("QNS-log violation", slack_log, lines))
        min_log_slack = min(min_log_slack, slack_log) if 'min_log_slack' in dir() else slack_log
        tested += 1
        if kdim > 0:
            kernel_nontriv += 1
            if Q > 0:
                QNR += 1
        if slack < min_slack:
            min_slack = slack; worst_graph = (lines, (s, v, u, r, c), st, Q, sig, kdim)
        if slack < -1e-8:
            raise AssertionError(("QNS violation", slack, lines))
    P(f"QNS random controls: tested={tested}, nontrivial_kernel={kernel_nontriv}, "
      f"nontrivial_kernel_with_Q>0={QNR}, min_slack={min_slack:.6e} (>=0), "
      f"min_log_Q_slack={min_log_slack:.6e} (>=0)")
    assert tested > 100

    # ---- 5. Product rational counterexample to naive multiplicative law --
    m_ch = Chain(matched_lines(5, 4), s=0, v=1, u=3, c=-2, r=1)
    g2 = Chain([(5, -5), (-1, -3), (1, -4)], s=0, v=1, u=2, c=1, r=4)
    Pstats = product_stats(m_ch, g2)
    naive = Pstats['IUZ'] * Pstats['IUW'] / Pstats['HU']
    ratio = Pstats['K'] / naive
    P(f"CONTROL product counterexample G=matched(5,4) x 3-line rational: "
      f"K={Pstats['K']:.9f}, IUZ={Pstats['IUZ']:.9f}, IUW={Pstats['IUW']:.9f}, "
      f"HU={Pstats['HU']:.9f}, IUZ*IUW/HU={naive:.9f}, ratio={ratio:.9f}<1")
    assert ratio < 0.999

    # ---- 6. T_r hierarchy and m13 corrected formula ----------------------
    for name, lines, (s, v, u, r, c) in [
        ("matched", matched_lines(6, 4), (0, 1, 3, 1, -2)),
        ("4-line", lines4, (0, 1, 2, 3, 1)),
    ]:
        ch = Chain(lines, s=s, v=v, u=u, c=c, r=r)
        q = ch.exact_Tr_quantities()
        T, TJ, EC = q['T'], q['TJ'], q['EC']
        # direct T from posterior
        groups = defaultdict(list)
        for idx, st in enumerate(ch.states):
            groups[(st['Z'], st['Y'])].append(idx)
        Tdirect = Fraction(0)
        for o, idx in groups.items():
            Z_o = sum(Fraction(ch.states[i]['w'], ch.DEN) for i in idx)
            Tdirect += max(Fraction(ch.states[i]['w'], ch.DEN) for i in idx)
        assert T == Tdirect
        assert T * T <= EC <= T <= TJ
        assert Fraction(1, 4) * q['E_invL'] <= TJ <= 4 * q['E_invL']
        P(f"T_HIERARCHY {name}: T={T}, T^(J)={TJ}, EC={EC}, "
          f"T^2<=EC<=T<=TJ=True, TJ/E[1/L]={float(TJ/q['E_invL']):.6f}")

    # ---- 7. Exact likelihood-ratio row-average identity -----------------
    # q_w = P^* r_w and E_{pi_U} r_w = 1 on all occurring w
    ch = Chain(lines4, s=0, v=1, u=2, c=1, r=3)
    pU, pW, pUW, r = ch.exact_likelihood_ratios()
    for w, pw in pW.items():
        avg = sum(pU[u] * r[w][u] for u in pU)
        assert avg == 1
    P("LIKELIHOOD RATIO IDENTITY: E_{pi_U} r_w = 1 exactly for all occurring w")

    P("ALL M2 CONTROLS PASS")
    # write output file
    with open('verification.out', 'w') as f:
        f.write('\n'.join(out) + '\n')

if __name__ == '__main__':
    main()
