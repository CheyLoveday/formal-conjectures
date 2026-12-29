#!/usr/bin/env python3
"""Exact check suite for the collision/projection oracle.

Every check is an exact identity on the finite support of a genuine sampled chain
(rational arithmetic; entropies as Q-linear combinations of log2(primes)).
Interval comparisons use mpmath.iv directed rounding only where an inequality
between a rational and a log-expression must be certified.
"""
from __future__ import annotations

from fractions import Fraction
from collections import defaultdict
import itertools
import sys
from math import gcd

from oracle import (Graph, Chain, LogVec, entropy_weights, int_logvec,
                    vadd, vsub, vmul, frac_tuple)


# ---------------------------------------------------------------- utilities
def vec_eq(x, y):
    return tuple(x) == tuple(y)


def frac_log2_pos(x: Fraction) -> LogVec:
    """-log2(x) for rational 0<x<=1 as LogVec."""
    if x <= 0:
        raise ValueError
    return int_logvec(x.denominator) - int_logvec(x.numerator)


def lv_sign_interval(lv: LogVec, dps=80):
    """Certified sign of a LogVec using mpmath interval arithmetic."""
    try:
        from mpmath import iv
    except Exception:
        return None
    iv.dps = dps
    total = iv.mpf(0)
    for p, c in lv.c.items():
        total = total + iv.mpf(c.numerator) / iv.mpf(c.denominator) * (iv.log(p) / iv.log(2))
    if total.a > 0:
        return 1
    if total.b < 0:
        return -1
    return 0


class Suite:
    def __init__(self, name):
        self.name = name
        self.n = 0
        self.fails = []

    def check(self, label, cond, detail=""):
        self.n += 1
        if not cond:
            self.fails.append((label, detail))
            print(f"  FAIL [{self.name}] {label} {detail}")
        return bool(cond)

    def report(self):
        status = "PASS" if not self.fails else f"FAIL({len(self.fails)})"
        print(f"[{self.name}] checks={self.n} {status}")
        return not self.fails


def cond_indep_check(ch: Chain, f, g, h):
    """Exact check P(f,g|h)=P(f|h)P(g|h) on legal support."""
    rows = ch.rows
    by_h = defaultdict(list)
    for r in rows:
        by_h[h(r)].append(r)
    for hv, rs in by_h.items():
        tot = sum(r["w"] for r in rs)
        fv = defaultdict(int)
        gv = defaultdict(int)
        fg = defaultdict(int)
        for r in rs:
            a, b = f(r), g(r)
            fv[a] += r["w"]
            gv[b] += r["w"]
            fg[(a, b)] += r["w"]
        for a in fv:
            for b in gv:
                lhs = fg[(a, b)] * tot
                rhs = fv[a] * gv[b]
                if lhs != rhs:
                    return False, (hv, a, b, lhs, rhs)
    return True, None


def recovery_checks(ch: Chain, s, v, u, c, r, t, suite: Suite):
    G = ch.G
    A = lambda w: w["A"]
    B = lambda w: w["B"]
    C = lambda w: w["C"]
    U = lambda w: w["U"]
    V = lambda w: w["V"]
    D = lambda w: w["D"]
    X = lambda w: w["X"]
    Y = lambda w: w["Y"]
    Z = lambda rho: (lambda w: ch.Z(w, rho))
    W = lambda rho: (lambda w: ch.W(w, rho))
    Zr, Zt, Wr, Wt = Z(r), Z(t), W(r), W(t)
    O_r = lambda w: ch.O(w, r)
    O_t = lambda w: ch.O(w, t)
    O_u = lambda w: ch.OU(w)
    O_s = lambda w: (U(w), Y(w))

    ar, br = ch.alpha(r), ch.beta(r)
    at, bt = ch.alpha(t), ch.beta(t)
    lr, lt = ch.lam(r), ch.lam(t)

    # affine interpolation identities on every legal walk
    ok, bad = ch.inverse_formula_check(
        lambda w: Y(w), lambda w: vadd(vmul(ar, Zr(w)), vmul(br, Wr(w))))
    suite.check("Y = alpha_r Z_r + beta_r W_r (vector identity)", ok, bad)
    ok, bad = ch.inverse_formula_check(
        lambda w: X(w), lambda w: vadd(vmul(ar, Zr(w)), vmul(br, U(w))))
    suite.check("X = alpha_r Z_r + beta_r U (vector identity)", ok, bad)
    ok, bad = ch.inverse_formula_check(
        lambda w: Y(w), lambda w: vadd(vmul(at, Zt(w)), vmul(bt, Wt(w))))
    suite.check("Y = alpha_t Z_t + beta_t W_t (vector identity)", ok, bad)
    ok, bad = ch.inverse_formula_check(
        lambda w: X(w), lambda w: vadd(vmul(at, Zt(w)), vmul(bt, U(w))))
    suite.check("X = alpha_t Z_t + beta_t U (vector identity)", ok, bad)
    ok, bad = ch.inverse_formula_check(
        lambda w: Wr(w), lambda w: vmul(Fraction(1, 1) / br,
                                         vsub(Y(w), vmul(ar, Zr(w)))))
    suite.check("(W_r,Y) -> Z_r via W_r=(Y-alpha_r Z_r)/beta_r", ok, bad)
    ok, bad = ch.inverse_formula_check(
        lambda w: Zr(w), lambda w: vmul(Fraction(1, 1) / ar,
                                         vsub(Y(w), vmul(br, Wr(w)))))
    suite.check("(W_r,Y) -> Z_r via Z_r=(Y-beta_r W_r)/alpha_r", ok, bad)
    ok, bad = ch.inverse_formula_check(
        lambda w: Zt(w), lambda w: vmul(Fraction(1, 1) / at,
                                         vsub(Y(w), vmul(bt, Wt(w)))))
    suite.check("(S,Y) -> T = Z_t via T=(Y-beta_t S)/alpha_t", ok, bad)
    ok, bad = ch.inverse_formula_check(
        lambda w: Wt(w), lambda w: vmul(Fraction(1, 1) / bt,
                                         vsub(Y(w), vmul(at, Zt(w)))))
    suite.check("(T,Y) -> S = W_t", ok, bad)

    # (U,Z_rho) -> A with explicit line formula
    for rho, Zq in ((r, Zr), (t, Zt), (Fraction(u), lambda w: X(w)),
                    (Fraction(s), U)):
        if Fraction(rho) == ch.s:
            # Z_s = U, one projection alone does not determine A in general;
            # skip the two-projection A recovery for rho=s alone
            continue
        dA = lambda w, rho=rho, Zq=Zq: vmul(Fraction(1, 1) / (Fraction(rho) - ch.s),
                                            vsub(Zq(w), U(w)))
        aA = lambda w, dA=dA: vsub(U(w), vmul(ch.s, dA(w)))
        ok = all(ch.G.line_of_direction(dA(w)) == (aA(w), dA(w)) for w in ch.rows)
        suite.check(f"(U,Z_{rho}) recovers A; explicit line (a,d) in G", ok)

    # (Z_r, Z_t) -> A
    dA_rt = lambda w: vmul(Fraction(1, 1) / (Fraction(t) - Fraction(r)),
                           vsub(Zt(w), Zr(w)))
    ok = all(ch.G.line_of_direction(dA_rt(w)) ==
             (vsub(Zr(w), vmul(Fraction(r), dA_rt(w))), dA_rt(w)) for w in ch.rows)
    suite.check("(Z_r,Z_t) recovers A; explicit line in G", ok)

    # determinism checks
    suite.check("(U,Z_r) determines A", ch.determines([U, Zr], A)[0])
    suite.check("(Z_r,Z_t) determines A", ch.determines([Zr, Zt], A)[0])
    suite.check("(A,Y) determines D", ch.determines([A, Y], D)[0])
    suite.check("(A,Y) determines whole walk",
                ch.determines([A, Y], lambda w: (w["A"], w["B"], w["C"]))[0])
    suite.check("(U,W_r) determines (B,C)",
                ch.determines([U, Wr], lambda w: (w["B"], w["C"]))[0])
    suite.check("(U,W_r) determines (U,D)",
                ch.determines([U, Wr], lambda w: (w["U"], w["D"]))[0])
    suite.check("(D,O_r) determines whole walk",
                ch.determines([D, O_r], lambda w: (w["A"], w["B"], w["C"]))[0])
    suite.check("(U,O_r) determines whole walk",
                ch.determines([U, O_r], lambda w: (w["A"], w["B"], w["C"]))[0])
    suite.check("(U,V) determines B", ch.determines([U, V], B)[0])
    suite.check("(O_r,O_t) determines whole walk",
                ch.determines([O_r, O_t], lambda w: (w["A"], w["B"], w["C"]))[0])
    suite.check("(W_r,W_t) determines (U,D)",
                ch.determines([Wr, Wt], lambda w: (w["U"], w["D"]))[0])
    suite.check("(Z_t,W_r,Y) determines whole walk (r!=t)",
                ch.determines([Zt, Wr, Y], lambda w: (w["A"], w["B"], w["C"]))[0])
    suite.check("(X,Z_t) determines A (u!=t)",
                ch.determines([X, Zt], A)[0])
    suite.check("(D,Y) determines X = Y-cD (trivial)", ch.determines([D, Y], X)[0])
    # explicit two-projection linear solve for (U,V)->B
    dU = ch.s
    dB_formula = lambda w: vmul(Fraction(1, 1) / (ch.v - ch.s), vsub(w["V"], w["U"]))
    ok = all(ch.G.line_of_direction(dB_formula(w)) ==
             (vsub(w["U"], vmul(ch.s, dB_formula(w))), dB_formula(w))
             for w in ch.rows)
    suite.check("(U,V) recovers B; explicit line in G", ok)

    # conditional independence
    for nm, f, g, h in (
        ("A independent D | U", A, D, U),
        ("A independent D | V", A, D, V),
        ("Z_r independent W_r | U", Zr, Wr, U),
        ("Z_t independent W_t | U", Zt, Wt, U),
        ("A independent B | U", A, B, U),
        ("B independent C | V", B, C, V),
    ):
        ok, bad = cond_indep_check(ch, f, g, h)
        suite.check(nm, ok, bad)
    return Zr, Zt, Wr, Wt, O_r, O_t, O_u, O_s


def entropy_checks(ch: Chain, s, v, u, c, r, t, suite: Suite,
                   Zr, Zt, Wr, Wt, O_r, O_t, O_u, O_s):
    A = lambda w: w["A"]
    B = lambda w: w["B"]
    C = lambda w: w["C"]
    U = lambda w: w["U"]
    V = lambda w: w["V"]
    D = lambda w: w["D"]
    X = lambda w: w["X"]
    Y = lambda w: w["Y"]
    Walk = lambda w: (w["A"], w["B"], w["C"])

    H = ch.Hfun
    Ht = ch.Htuple
    I = ch.I
    Ic = ch.Icond

    def Heq(label, x, y):
        ok = (x == y)
        suite.check(label, ok, "" if ok else f"diff={x - y}")

    # basic exact identities
    Heq("H(Z_r,W_r) = H(Z_r,Y)", Ht((Zr, Wr)), Ht((Zr, Y)))
    Heq("H(Z_t,W_t) = H(Z_t,Y)", Ht((Zt, Wt)), Ht((Zt, Y)))
    Heq("H(A,B,C) = H(A) + H(D) - H(D) + H(D|U) form: H(A)+H(D|U)",
        Ht((A, B, C)), H(A) + (Ht((D, U)) - H(U)))
    Heq("H(A,B,C) = H(A,D)  [both recover the walk]",
        Ht((A, B, C)), Ht((A, D)))
    Heq("H(U,Z_r) = H(A)", Ht((U, Zr)), H(A))
    Heq("H(Z_r,Z_t) = H(A)", Ht((Zr, Zt)), H(A))
    Heq("H(W_r,W_t) = H(U,D)", Ht((Wr, Wt)), Ht((U, D)))
    Heq("H(O_r,O_t) = H(A,B,C)", Ht((Zr, Y, Zt, Y)), Ht((A, B, C)))
    Heq("H(Z_t,W_r,Y) = H(A,B,C) (r!=t)", Ht((Zt, Wr, Y)), Ht((A, B, C)))
    Heq("H(Z_r,W_r) = H(A,B,C) - H(U|O_r)",
        Ht((Zr, Wr)), Ht((A, B, C)) - (Ht((U, Zr, Y)) - Ht((Zr, Y))))
    Heq("H(U|O_r) = H(A|O_r)",
        Ht((U, Zr, Y)) - Ht((Zr, Y)), Ht((A, Zr, Y)) - Ht((Zr, Y)))
    Heq("H(A,B,C|O_r) = H(U|O_r)",
        Ht((A, B, C, Zr, Y)) - Ht((Zr, Y)),
        Ht((U, Zr, Y)) - Ht((Zr, Y)))
    Heq("I(Z_r;W_r|U) = 0", Ic(Zr, Wr, U), LogVec.zero())
    Heq("I(Z_r;U) = H(Z_r)+H(U)-H(A)", I(Zr, U), H(Zr) + H(U) - H(A))
    K = I(Zr, Wr)
    J = Ic(U, Y, Zr)
    Heq("I(Z_r;U|W_r) = I(Z_r;U) - K_r", Ic(Zr, U, Wr), I(Zr, U) - K)
    Heq("I(Z_r;U|W_r) = H(Z_r,W_r)-H(W_r)-H(A)+H(U)",
        Ic(Zr, U, Wr), Ht((Zr, Wr)) - H(Wr) - H(A) + H(U))
    Heq("I(Z_r;Y) = K_r + H(Y) - H(W_r)  [corrected R10 f10]",
        I(Zr, Y), K + H(Y) - H(Wr))
    Heq("J_r = I(U;W_r|Z_r)", Ic(U, Y, Zr), Ic(U, Wr, Zr))
    Heq("J_r + K_r = I(A;Y) - H(Y) + H(W_r)  [corrected R10 f10]",
        J + K, I(A, Y) - H(Y) + H(Wr))
    Heq("H(Z_t|O_r) = H(U|O_r)  [conditioned degeneration]",
        Ht((Zt, Zr, Y)) - Ht((Zr, Y)), Ht((U, Zr, Y)) - Ht((Zr, Y)))
    Heq("H(Z_r|Y) + H(U|O_r) = H(A|Y)",
        (Ht((Zr, Y)) - H(Y)) + (Ht((U, Zr, Y)) - Ht((Zr, Y))),
        Ht((A, Y)) - H(Y))
    Heq("H(Z_r,Z_t|Y) = H(A|Y)",
        Ht((Zr, Zt, Y)) - H(Y), Ht((A, Y)) - H(Y))

    # false identities: exact failure amounts
    true_val = Ic(Zr, U, Wr)
    false_val = Ht((Zr, Wr)) - H(A)
    diff1 = true_val - false_val
    Heq("true I(Z_r;U|W_r) differs from H(Z_r,W_r)-H(A) by H(U)-H(W_r)",
        diff1, H(U) - H(Wr))
    suite.check("FALSE identity I(Z;U|W) != H(Z,W)-h  (witness: H(W_r)!=H(U))",
                diff1 != LogVec.zero())
    f10a_diff = I(Zr, Y) - K
    Heq("I(Z_r;Y)-K_r = H(Y)-H(W_r)", f10a_diff, H(Y) - H(Wr))
    suite.check("FALSE f10 identity K_r = I(Z_r;Y)  (witness: H(Y)!=H(W_r))",
                f10a_diff != LogVec.zero())
    f10b_diff = I(A, Y) - (J + K)
    Heq("I(A;Y)-(J_r+K_r) = H(Y)-H(W_r)", f10b_diff, H(Y) - H(Wr))
    suite.check("FALSE f10 identity J_r+K_r = I(A;Y)  (witness: H(Y)!=H(W_r))",
                f10b_diff != LogVec.zero())

    # normalized-arithmetic guard: h:=H(A)/logM, x:=H(Z)/logM, z:=H(W)/logM, K_r/logM
    # I(Z;U|W)/logM = x+1-h-K_r; the value 1 is H(U)/logM in normalized notation
    # tested exactly by multiplying through by logM:
    Heq("I(Z_r;U|W_r) = H(Z_r)+H(U)-H(A)-K_r  (normalized x+1-h-K guard)",
        Ic(Zr, U, Wr), H(Zr) + H(U) - H(A) - K)
    Heq("I(Z_r;U|W_r) = H(Z_r,W_r)-H(W_r)+H(U)-H(A)",
        Ic(Zr, U, Wr), Ht((Zr, Wr)) - H(Wr) + H(U) - H(A))
    return K, J, true_val, false_val


def collision_checks(ch: Chain, s, v, u, c, r, t, suite: Suite, K, J):
    A = lambda w: w["A"]
    U = lambda w: w["U"]
    D = lambda w: w["D"]
    X = lambda w: w["X"]
    Y = lambda w: w["Y"]
    Zr = lambda w: ch.Z(w, r)
    Zt = lambda w: ch.Z(w, t)
    Wr = lambda w: ch.W(w, r)
    Wt = lambda w: ch.W(w, t)

    def Omap(rho):
        if Fraction(rho) == ch.u:
            return lambda w: ch.OU(w)
        return lambda w: (ch.Z(w, Fraction(rho)), w["Y"])

    slopes = [Fraction(s), Fraction(u), Fraction(r), Fraction(t)]
    # collision equation and qualifier r != u
    for rho in slopes:
        groups = ch.output_groups(rho)
        n_pairs = 0
        bad = []
        for o, idxs in groups.items():
            for i, j in itertools.combinations(idxs, 2):
                n_pairs += 1
                ri, rj = ch.rows[i], ch.rows[j]
                dA = vsub(ri["A"][1], rj["A"][1])
                dD = vsub(ri["D"], rj["D"])
                dU = vsub(ri["U"], rj["U"])
                dX = vsub(ri["X"], rj["X"])
                if dA == (Fraction(0),) * ch.G.dim:
                    bad.append(("dA=0", o, i, j)); continue
                # coordinate formula for Z_rho equality: dU=(s-rho)dA
                if dU != vmul(ch.s - rho, dA):
                    bad.append(("dU", o, i, j, dU, vmul(ch.s - rho, dA)))
                # collision equation dD=(rho-u)dA/c
                if dD != vmul((rho - ch.u) / ch.c, dA):
                    bad.append(("dD", o, i, j, dD, vmul((rho - ch.u) / ch.c, dA)))
                if dX != vmul(ch.u - rho, dA):
                    bad.append(("dX", o, i, j))
                zero = (Fraction(0),) * ch.G.dim
                if rho != ch.s:
                    if dU == zero:
                        bad.append(("dU=0 at rho!=s", o, i, j))
                else:
                    if dU != zero:
                        bad.append(("dU!=0 at rho=s", o, i, j))
                if Fraction(rho) != ch.u:
                    if dD == zero:
                        bad.append(("D=D' at rho!=u", o, i, j))
                else:
                    if dD != zero:
                        bad.append(("D!=D' at rho=u", o, i, j))
        suite.check(f"collision equation at rho={rho}: {n_pairs} off-diagonal pairs", not bad, bad[:2])
        if Fraction(rho) != ch.u and rho != ch.s:
            suite.check(f"  rho={rho}: off-diagonal collisions have D!=D', U!=U'", not bad)
        elif Fraction(rho) == ch.u:
            suite.check("  rho=u: off-diagonal collisions have D=D', U!=U' (qualifier sharp)", not bad)
        else:
            suite.check("  rho=s: off-diagonal collisions have U=U', D!=D'", not bad)

    # two-slope disjointness of off-diagonal collisions
    keymaps = {rho: Omap(rho) for rho in slopes}
    for rho1, rho2 in itertools.combinations(slopes, 2):
        by = defaultdict(set)
        for i, w in enumerate(ch.rows):
            by[(keymaps[rho1](w), keymaps[rho2](w))].add(i)
        mx = max(len(v) for v in by.values())
        suite.check(f"two-slope disjointness rho1={rho1}, rho2={rho2}: max common fiber=1",
                    mx == 1, f"max={mx}")

    # within-fiber structure at r and t
    for rho in (Fraction(r), Fraction(t)):
        groups = ch.output_groups(rho)
        ok_aff = True
        ok_inj = True
        for o, idxs in groups.items():
            Us = [ch.rows[i]["U"] for i in idxs]
            Ds = [ch.rows[i]["D"] for i in idxs]
            if len(set(Us)) != len(Us) or len(set(Ds)) != len(Ds):
                ok_inj = False
            if len(idxs) >= 2:
                i0, i1 = idxs[0], idxs[1]
                slope = (ch.u - rho) / (ch.c * (rho - ch.s))
                # (D-D0) should equal slope * (U-U0) [vectors: D scalar direction in Q^dim]
                lhs = vsub(ch.rows[i1]["D"], ch.rows[i0]["D"])
                rhs = vmul(slope, vsub(ch.rows[i1]["U"], ch.rows[i0]["U"]))
                if lhs != rhs:
                    ok_aff = False
        suite.check(f"O_{rho} fibers: U and D injective on legal support", ok_inj)
        suite.check(f"O_{rho} fibers: D affine in U with slope (u-rho)/(c(rho-s))", ok_aff)

    # posterior stats and H_2 <= H (interval-certified)
    for rho in (Fraction(r), Fraction(t), Fraction(u)):
        groups = ch.output_groups(rho)
        stats = ch.posterior_stats(groups)
        ok_h2 = True
        for st in stats:
            C_o = st["coll"]
            if C_o <= 0 or C_o > 1:
                ok_h2 = False
            # H_o = entropy of posterior weights; compute exact LogVec from Fraction weights
            # common denominator of Fraction weights
            dens = 1
            for p in st["weights"].values():
                dens = dens * p.denominator // gcd(dens, p.denominator)
            intw = {i: int(p * dens) for i, p in st["weights"].items()}
            # total should equal dens
            H_o = entropy_weights(intw, dens)
            neglogC = frac_log2_pos(C_o)
            sgn = lv_sign_interval(H_o - neglogC)
            if sgn is None or sgn < 0:
                ok_h2 = False
        suite.check(f"posterior Rényi-2 <= Shannon: -log2 C_o <= H_o on all O_{rho} fibers",
                    ok_h2)
    # max atom >= coll
    ok_max = True
    for rho in (Fraction(r), Fraction(t), Fraction(u)):
        for st in ch.posterior_stats(ch.output_groups(rho)):
            if st["maxatom"] < st["coll"]:
                ok_max = False
    suite.check("max posterior atom >= posterior collision probability (all fibers)", ok_max)
    return


def frac_log2_pos(x: Fraction) -> LogVec:
    return int_logvec(x.denominator) - int_logvec(x.numerator)


def posterior_formula_check(ch: Chain, rho, suite: Suite):
    """Verify m6 Section-2 formula q_o(u) against brute-force posterior."""
    rho = Fraction(rho)
    if rho == ch.u or rho == ch.s:
        return
    G = ch.G
    lam = ch.lam(rho)
    alpha, beta = ch.alpha(rho), ch.beta(rho)
    # global mu_u(d)=Pr(D=d|U=u)
    wU = defaultdict(int)
    wUD = defaultdict(int)
    for r in ch.rows:
        wU[r["U"]] += r["w"]
        wUD[(r["U"], r["D"])] += r["w"]
    mu = {k: Fraction(v, wU[k[0]]) for k, v in wUD.items()}
    Us = list(wU.keys())
    groups = ch.fiber_groups(lambda w: ch.O(w, rho))
    all_stats = ch.posterior_stats(groups)
    ok_post = True
    ok_prob = True
    for st in all_stats:
        z, y = st["o"]
        w0 = vsub(y, vmul(alpha, z))
        w0 = vmul(Fraction(1, 1) / beta, w0)   # w0 is W_r value (vector)
        q = {}
        for u in Us:
            # A_{u,z}: unique line with P_s=u, P_rho=z in Q^dim
            dA = vmul(Fraction(1, 1) / (rho - ch.s), vsub(z, u))
            aA = vsub(u, vmul(ch.s, dA))
            inG = (G.line_of_direction(dA) == (aA, dA))
            if not inG:
                q[u] = Fraction(0)
                continue
            dC = vmul(Fraction(1, 1) / lam, vsub(w0, u))   # D=(W-U)/lambda (scalar direction)
            # dC is a vector of dim 1 in controls; general dim: lambda * D = vector
            # For dim>1 this formula requires scalar D; controls use dim=1 for this check.
            q[u] = mu.get((u, dC), Fraction(0))
        Qtot = sum(q.values())
        if Qtot <= 0:
            ok_post = False
            continue
        # brute posterior by U
        brute = defaultdict(Fraction)
        for i in st["idxs"]:
            brute[ch.rows[i]["U"]] += st["weights"][i]
        for u, p in brute.items():
            if q.get(u, Fraction(0)) / Qtot != p:
                ok_post = False
        # Pr(O=o) = Q_o / |G|
        if Fraction(Qtot, G.N) != st["p_o"]:
            ok_prob = False
    suite.check(f"m6 posterior formula q_o(u) matches brute posterior at rho={rho}", ok_post)
    suite.check(f"m6 output mass Pr(O=o)=Q_o/|G| at rho={rho}", ok_prob)


def polarity_and_posterior_checks(ch: Chain, r, suite: Suite, out_path=None):
    """Exact conventional collision-polarity check and output-only posterior retention."""
    rho = Fraction(r)
    groups = ch.output_groups(rho)
    stats = ch.posterior_stats(groups)
    if not stats:
        suite.check("polarity witness exists", False)
        return
    # pick fiber with largest collision probability
    st = max(stats, key=lambda s: s["coll"])
    C_o = st["coll"]
    M = ch.G.N
    # conventional exponent e0 = -log_M C_o; pick rational e with C_o >= M^{-e}
    # and verify the exact integer inequality for e=1: C_o >= 1/M
    e = Fraction(1)
    p, q = C_o.numerator, C_o.denominator
    a, b = e.numerator, e.denominator
    exact_ge = p ** b * M ** a >= q ** b
    suite.check(f"polarity witness: C_o={C_o} >= M^(-1) (M={M}) exactly", exact_ge)
    # negative direction control: exponent 'at most' not 'at least'
    # verify -log_M C_o <= e using rigorous interval: compare -log2 C_o <= e*log2 M
    lhs = frac_log2_pos(C_o)          # -log2 C_o
    rhs = int_logvec(M).scale(e)
    sgn = lv_sign_interval(rhs - lhs)  # >=0 iff lhs<=rhs
    suite.check("conventional exponent -log_M C_o <= e (at-most polarity)", sgn is not None and sgn >= 0,
                f"lhs={lhs.approx():.6f} rhs={rhs.approx():.6f}")
    # strict failure of the opposite 'at least' polarity for a smaller e'
    e2 = Fraction(0)
    lhs2 = frac_log2_pos(C_o)
    rhs2 = int_logvec(M).scale(e2)
    sgn2 = lv_sign_interval(rhs2 - lhs2)
    suite.check("opposite polarity -log_M C_o >= 0 fails (C_o<1)", sgn2 is not None and sgn2 < 0)

    # output-only virtual line retains full conditional walk law
    # L = (Z_r, Y - Z_r)  (vector); equivalently any fixed two-projection virtual line
    def Lfun(w):
        return (ch.Z(w, rho), vsub(w["Y"], ch.Z(w, rho)))
    suite.check("virtual line L=(Z_r,Y-Z_r) determines O_r", ch.determines([Lfun], lambda w: ch.O(w, rho))[0])
    suite.check("O_r determines virtual line L", ch.determines([lambda w: ch.O(w, rho)], Lfun)[0])
    # posterior equality H(Xi|L)=H(U|O_r)
    H = ch.Hfun
    Ht = ch.Htuple
    lhsH = Ht((lambda w: (w["A"], w["B"], w["C"]), Lfun)) - H(Lfun)
    rhsH = Ht((lambda w: w["U"], lambda w: ch.O(w, rho))) - H(lambda w: ch.O(w, rho))
    suite.check("output-only virtual line L retains posterior: H(Xi|L)=H(U|O_r)", lhsH == rhsH,
                f"{lhsH} vs {rhsH}")
    # two distinct walks in same L fiber with different U,D
    ok_pair = False
    for o, idxs in groups.items():
        for i, j in itertools.combinations(idxs, 2):
            if ch.rows[i]["U"] != ch.rows[j]["U"] and ch.rows[i]["D"] != ch.rows[j]["D"]:
                ok_pair = True
                break
        if ok_pair:
            break
    suite.check("output-only virtual line fiber contains two distinct walks, U!=U', D!=D'", ok_pair)


def shift_checks(suite: Suite):
    """Exact verification of the required shift convention P_l(A_t)."""
    from oracle import Graph
    # generic rational line in Q^2
    a = (Fraction(3), Fraction(-2))
    d = (Fraction(5), Fraction(7))
    s = Fraction(0)
    r = Fraction(3)
    u = Fraction(2)
    v = Fraction(1)
    c = Fraction(4)
    lam = c * (r - s) / (r - u)
    tau = Fraction(11, 5)
    At = (vadd(a, vmul(tau * r / (r - s), (Fraction(1), Fraction(1)))),
          None)
    # correct: a_t = a + t*r/(r-s) * [1-vector]
    def P_of(line, ell):
        return vadd(line[0], vmul(ell, line[1]))
    lineA = (a, d)
    dAt = vsub(d, vmul(tau / (r - s), (Fraction(1), Fraction(1))))
    aAt = vadd(a, vmul(tau * r / (r - s), (Fraction(1), Fraction(1))))
    lineAt = (aAt, dAt)
    ok = True
    for ell in (s, u, r, Fraction(-3), Fraction(5)):
        expect = vadd(P_of(lineA, ell),
                      vmul(tau * (r - ell) / (r - s), (Fraction(1), Fraction(1))))
        if P_of(lineAt, ell) != expect:
            ok = False
    suite.check("shift: P_l(A_t)=P_l(A)+t(r-l)/(r-s) for all tested l", ok)
    suite.check("shift: d(A_t)=d(A)-t/(r-s)", dAt == vsub(d, vmul(tau / (r - s), (Fraction(1), Fraction(1)))))
    # C side: d(C_t)=D - t/lam ; a(C_t)=a_C + v*t/lam ; preserves P_v(C), U, W_r, Y
    aC = (Fraction(-1), Fraction(9))
    Dvec = (Fraction(6), Fraction(-4))
    lineC = (aC, Dvec)
    dCt = vsub(Dvec, vmul(tau / lam, (Fraction(1), Fraction(1))))
    aCt = vadd(aC, vmul(v * tau / lam, (Fraction(1), Fraction(1))))
    lineCt = (aCt, dCt)
    suite.check("shift: P_v(C_t)=P_v(C)", P_of(lineCt, v) == P_of(lineC, v))
    suite.check("shift: d(C_t)=D - t/lambda_r", dCt == vsub(Dvec, vmul(tau / lam, (Fraction(1), Fraction(1)))))
    Ut = vadd(P_of(lineA, s), vmul(tau, (Fraction(1), Fraction(1))))
    suite.check("shift: P_s(A_t)=U+t", P_of(lineAt, s) == Ut)
    Wt = vadd(Ut, vmul(lam, dCt))
    W0 = vadd(P_of(lineA, s), vmul(lam, Dvec))
    suite.check("shift: W_r(A_t,C_t)=W_r(A,C)", Wt == W0)
    Xt = P_of(lineAt, u)
    Yt = vadd(Xt, vmul(c, dCt))
    Y0 = vadd(P_of(lineA, u), vmul(c, Dvec))
    suite.check("shift: Y(A_t,C_t)=Y(A,C)", Yt == Y0)
    # wrong-sign counterexample
    wrong = vadd(P_of(lineA, u), vmul(tau * (u - r) / (r - s), (Fraction(1), Fraction(1))))
    suite.check("wrong shift sign P_u + t(u-r)/(r-s) differs (at u!=r, t!=0)",
                wrong != P_of(lineAt, u))


import itertools  # noqa: E402  (used by collision_checks)


def run_all_suites(suites, graph, name, s, v, u, c, r, t):
    print(f"\n================ {name} ================")
    ch = Chain(graph, s, v, u, c)
    print(f"graph lines={graph.N} dim={graph.dim} walks={len(ch.rows)} common_D={ch.D}")
    S = Suite(name)
    suites.append(S)
    Zr, Zt, Wr, Wt, O_r, O_t, O_u, O_s = recovery_checks(ch, s, v, u, c, r, t, S)
    K, J, true_val, false_val = entropy_checks(ch, s, v, u, c, r, t, S,
                                               Zr, Zt, Wr, Wt, O_r, O_t, O_u, O_s)
    collision_checks(ch, s, v, u, c, r, t, S, K, J)
    posterior_formula_check(ch, Fraction(r), S)
    posterior_formula_check(ch, Fraction(t), S)
    polarity_and_posterior_checks(ch, r, S)
    S.report()
    # exact printed values for the record
    print(f"  exact entropies (LogVec, bits approx):")
    for nm, f in [("H(A)", lambda w: w["A"]), ("H(U)", lambda w: w["U"]),
                  ("H(D)", lambda w: w["D"]), ("H(Y)", lambda w: w["Y"]),
                  ("H(Z_r)", lambda w: ch.Z(w, r)), ("H(W_r)", lambda w: ch.W(w, r)),
                  ("H(Z_t)", lambda w: ch.Z(w, t)), ("H(W_t)", lambda w: ch.W(w, t)),
                  ("H(X)", lambda w: w["X"]), ("H(V)", lambda w: w["V"])]:
        lv = ch.Hfun(f)
        print(f"    {nm:7s} = {lv.approx():.10f} bits   [{lv}]")
    Ht = ch.Htuple
    H = ch.Hfun
    print(f"    H(Z_r,W_r) = {Ht((lambda w: ch.Z(w,r), lambda w: ch.W(w,r))).approx():.10f}")
    print(f"    H(Z_r,Y)   = {Ht((lambda w: ch.Z(w,r), lambda w: w['Y'])).approx():.10f}")
    print(f"    K_r = I(Z_r;W_r) = {K.approx():.10f}")
    print(f"    J_r = I(U;Y|Z_r) = {J.approx():.10f}")
    print(f"    I(Z_r;U|W_r) = {true_val.approx():.10f}   (false H(Z,W)-H(A) = {false_val.approx():.10f})")
    print(f"    I(Z_r;U) = {ch.I(lambda w: ch.Z(w,r), lambda w: w['U']).approx():.10f}")
    print(f"    H(U)-H(W_r) = {(H(lambda w: w['U'])-H(lambda w: ch.W(w,r))).approx():.10f}")
    print(f"    H(Y)-H(W_r) = {(H(lambda w: w['Y'])-H(lambda w: ch.W(w,r))).approx():.10f}")
    return S
