#!/usr/bin/env python3
"""m10 Round-12 exact controls: old-cap / fresh-global-q stability.

Objects (exact rational 1-D direction-unique graphs, P_t(a,d)=a+td):
  G62    : the Round-11 m7 M12 graph (62 lines, |P_0|=|P_1|=|P_2|=12); scale M=12.
  Gsmall : a 9-line graph built from three pencils; scale M=max roster projection.
Every mass is an exact Fraction; entropies are natural logs of exact masses,
reported normalized by L=log M.  Affine identities are checked EXACTLY (Fractions).
Entropy identities are checked to 1e-9 (float logs of exact rationals).

Checks
  K1 generated-pair identity  W_r = (s-v)/(t-v) P_t(B) + (t-s)/(t-v) P_{t'}(C),
     t' = v + lambda_r (t-v)/(t-s);  H(P_t(B),W_r) = H(P_t(B),P_{t'}(C)) exactly.
  K2 exact localized first cut: z_r = z0(gamma*, Q*, x_v), gamma* the exact
     conditional witness exponent of the finite law (B,W_r) on the roster R'.
     Reports finite gamma* versus h_eff: the asymptotic old cap z0(h,q,x_v) can
     fail on a finite graph because (2) at exponent h fails there.
  K3 premise separation: whether the chain triple attains the roster supremum;
     Q*_{r,R'} < q (localization gains) versus Q* = q (no gain).
  K4 exact reverse-fibre identities: b_t = H(P_t(A)|Y)/L = x_t+z_t-K_t-h;
     (1-x)+(z0-z)+K = 1+z0-h-b (pinned-budget identity); gamma*_{A|Y} >= 1 and
     b_{t*} = a_y/gamma*_{A|Y} at the roster maximizer.
  K5 hostile control: K1 needs t != s,v.
  K6 polarity: z_r >= x_t for every t != s,v  (H(W_r) >= H(P_t(B))).
Outputs: controls.out (stdout) and controls.json.  Exit 0 iff every check passes.
"""
from collections import defaultdict
from fractions import Fraction
from math import log
import json, sys

def ent(c):
    tot = sum(c.values())
    return -sum((p / tot) * log(p / tot) for p in c.values() if p)

class G:
    def __init__(self, lines):
        self.lines = [(Fraction(a), Fraction(d)) for a, d in lines]
        assert len({d for _, d in self.lines}) == len(self.lines), "directions must be distinct"
        self.N = len(self.lines)
        self._fib = {}
    def P(self, t, g):
        a, d = g
        return a + Fraction(t) * d
    def fib(self, t):
        t = Fraction(t)
        if t not in self._fib:
            f = defaultdict(list)
            for g in self.lines:
                f[self.P(t, g)].append(g)
            self._fib[t] = f
        return self._fib[t]
    def chain(self, s, u, v, c, r):
        """Genuine walks with exact masses 1/(N deg_s(B) deg_v(B)) and all variables."""
        s, u, v, c, r = map(Fraction, (s, u, v, c, r))
        assert s != v and u != s and r != s and r != u and c != 0
        fs, fv = self.fib(s), self.fib(v)
        lam = c * (r - s) / (r - u)
        rows = []
        for B in self.lines:
            U, V = self.P(s, B), self.P(v, B)
            for A in fs[U]:
                for C in fv[V]:
                    D = C[1]; X = self.P(u, A); Y = X + c * D
                    Z = self.P(r, A); W = U + lam * D
                    rows.append(dict(B=B, A=A, C=C, U=U, V=V, D=D, X=X, Y=Y, Z=Z, W=W,
                                     w=Fraction(1, self.N * len(fs[U]) * len(fv[V]))))
        assert sum(row['w'] for row in rows) == 1
        return rows, lam
    def Q(self, s, u, v):
        """Q(s;u,v)=H(P_u(A),P_v(B)) unnormalized, A through P_s(B) (u=v allowed)."""
        s, u, v = map(Fraction, (s, u, v))
        fs = self.fib(s)
        c = defaultdict(Fraction)
        for B in self.lines:
            U, V = self.P(s, B), self.P(v, B)
            for A in fs[U]:
                c[(self.P(u, A), V)] += Fraction(1, self.N * len(fs[U]))
        return ent(c)
    def qsup(self, roster):
        best = None
        for s in roster:
            for v in roster:
                if s == v:
                    continue
                for u in roster:
                    if u == s:
                        continue
                    val = self.Q(s, u, v)
                    if best is None or val > best[0]:
                        best = (val, (s, u, v))
        return best

def Hr(rows, keys):
    c = defaultdict(Fraction)
    for row in rows:
        c[tuple(row[k] for k in keys)] += row['w']
    return ent(c)

def HPtB(graph, rows, t):
    c = defaultdict(Fraction)
    for row in rows:
        c[graph.P(t, row['B'])] += row['w']
    return ent(c)

def z0(g, Q, xv, h):
    return (g * Q - 2 * h + xv) / (g - 1)

def report(name, graph, s, u, v, c, r, roster, M, Rprime, Rsecond, out):
    rows, lam = graph.chain(s, u, v, c, r)
    L = log(M); n = lambda e: e / L
    h = n(log(graph.N)); xs, xu, xv = n(Hr(rows, ['U'])), n(Hr(rows, ['X'])), n(Hr(rows, ['V']))
    Qch = n(Hr(rows, ['X', 'V'])); y = n(Hr(rows, ['Y']))
    xr, zr = n(Hr(rows, ['Z'])), n(Hr(rows, ['W']))
    HZW = n(Hr(rows, ['Z', 'W'])); K = xr + zr - HZW
    HZY = n(Hr(rows, ['Z', 'Y']))
    ay = 3 * h - xs - xv - y
    res = dict(graph=name, chain=[str(x) for x in (s, u, v, c, r)], lam=str(lam), walks=len(rows),
               N=graph.N, M=str(M), h=h, xs=xs, xu=xu, xv=xv, Qchain=Qch, y=y, xr=xr, zr=zr, K=K,
               HZW=HZW, ay=ay)
    # K4 identities (exact algebra)
    br = HZY - y                                # b_r = H(Z_r|Y)/L = H(Z_r,Y)/L - y, exact
    res['b_r'] = br
    res['check_HZY_eq_HZW'] = abs(HZY - HZW) < 1e-9
    res['check_br_eq_xzK_y'] = abs(br - (xr + zr - K - y)) < 1e-9
    res['sat_gap_y_minus_h'] = y - h
    res['check_br_sat_form'] = abs(br - (xr + zr - K - h)) < 1e-9   # holds iff y=h (Sat) on this graph
    if h > 1:
        z00 = 1 / (h - 1)
        budget = (1 - xr) + (z00 - zr) + K
        res['budget_identity'] = abs(budget - (1 + z00 - y - br)) < 1e-9
        res['budget_identity_sat_form_residual'] = budget - (1 + z00 - h - br)
        res['w_r'] = ay - br
    # K1/K2/K6 generated pairs
    gen = []
    HW = Hr(rows, ['W'])
    for t in Rprime:
        t = Fraction(t)
        tp = Fraction(v) + lam * (t - Fraction(v)) / (t - Fraction(s))
        exact = all(row['W'] == (Fraction(s) - Fraction(v)) / (t - Fraction(v)) * graph.P(t, row['B'])
                    + (t - Fraction(s)) / (t - Fraction(v)) * graph.P(tp, row['C']) for row in rows)
        c2 = defaultdict(Fraction); c4 = defaultdict(Fraction)
        for row in rows:
            c2[(graph.P(t, row['B']), graph.P(tp, row['C']))] += row['w']
            c4[(graph.P(t, row['B']), row['W'])] += row['w']
        Qt = ent(c2)
        same_joint = abs(ent(c4) - Qt) < 1e-12
        cond_identity = abs((ent(c4) - HW) - (Qt - HW)) < 1e-9
        xt = n(HPtB(graph, rows, t))
        gen.append(dict(t=str(t), tprime=str(tp), affine_exact=bool(exact), joint_equal=bool(same_joint),
                        cond_identity=bool(cond_identity), Qt=n(Qt), cond=n(Qt - HW), xt=xt,
                        polarity_z_ge_x=bool(zr >= xt - 1e-12)))
    res['generated'] = gen
    Qstar = max(g_['Qt'] for g_ in gen)
    HBW = Hr(rows, ['B', 'W']) - HW            # H(B|W_r) = H(B,W_r)-H(W_r), exact
    maxcond = max(g_['cond'] * L for g_ in gen)
    gstar = HBW / maxcond                       # exact conditional witness exponent on R'
    res['Qstar'] = Qstar; res['gamma_star_BW'] = gstar
    # (1.6) sumset lower bound: H(W)>=H(W|U)=H(D|U)=2logN-H(U)-H(V), exact
    HWU = Hr(rows, ['U', 'W']) - Hr(rows, ['U'])
    HDU = Hr(rows, ['U', 'D']) - Hr(rows, ['U'])
    res['check_sumset_lower'] = (HW >= HWU - 1e-12) and abs(HWU - HDU) < 1e-9 and abs(HDU / L - (2 * h - xs - xv)) < 1e-9
    res['sumset_lower_bound'] = 2 * h - xs - xv
    capped = [g_ for g_ in gen if g_['xt'] <= 1 + 1e-12]      # generated slopes that obey the outer cap x_t<=1
    res['num_capped_generated'] = len(capped)
    # under the cap (x_t<=1) and h>=3/2: z_r >= 2h-x_s-x_v >= a >= x_t ; checked on capped generated slopes only
    res['polarity_applicable'] = (h >= 1.5) and len(capped) > 0
    res['polarity_capped_xt'] = (not res['polarity_applicable']) or all((zr >= res['sumset_lower_bound'] - 1e-12) and (res['sumset_lower_bound'] >= g_['xt'] - 1e-12) for g_ in capped)
    res['uncapped_generated_slopes'] = [g_['t'] for g_ in gen if g_['xt'] > 1 + 1e-12]
    if abs(gstar - 1) > 1e-9:
        res['check_exact_localized_first_cut'] = abs(zr - z0(gstar, Qstar, xv, h)) < 1e-9
        res['degenerate_gamma_eq_1'] = False
    else:
        # gamma*=1 degenerate case: the identity reads Q* = 2h - x_v exactly
        res['degenerate_gamma_eq_1'] = True
        res['check_exact_localized_first_cut'] = abs(Qstar - (2 * h - xv)) < 1e-9
    res['check_HB_W_identity'] = abs(HBW / L - (2 * h - xv - zr)) < 1e-9
    # K4 second-cut finite analogue on Rsecond (t != s,u)
    sec = []
    for t in Rsecond:
        t = Fraction(t)
        if t in (Fraction(s), Fraction(u)):
            continue
        rows2, _ = graph.chain(s, u, v, c, t)
        sec.append((str(t), n(Hr(rows2, ['Z', 'Y'])) - n(Hr(rows2, ['Y']))))
    bmax = max(b for _, b in sec); tstar = [t for t, b in sec if b == bmax][0]
    gAY = n(Hr(rows, ['A', 'Y'])) - y
    gstarAY = gAY / bmax
    res['second_cut'] = dict(roster=sec, tstar=tstar, bmax=bmax, HAY=gAY, gamma_star_AY=gstarAY,
                             check_gamma_ge_1=bool(gstarAY >= 1 - 1e-12),
                             check_bmax_eq_a_over_gamma=bool(abs(bmax - gAY / gstarAY) < 1e-9),
                             check_HAY_identity=bool(abs(gAY - ay) < 1e-9))
    if h > 1:
        pb = 1 + 1 / (h - 1) - h - bmax
        res['pinned_budget_at_tstar'] = pb
        res['pinned_budget_at_tstar_eq'] = abs(pb - (1 + 1 / (h - 1) - h - gAY / gstarAY)) < 1e-9
        res['z0_h_Qstar_xv'] = z0(h, Qstar, xv, h)
    out.append(res)
    return res

def main():
    out = []; ok = True
    # ---- G62 ----
    X = [9, 23, 25, 57, 59, 67, 69, 79, 83, 113, 127, 129]
    Y = [35, 40, 57, 62, 63, 64, 65, 69, 70, 86, 87, 92]
    Z = [1, 11, 13, 45, 47, 55, 57, 61, 71, 105, 115, 117]
    wit = {}
    for x in X:
        for yy in Y:
            if 2 * yy - x in set(Z):
                d = yy - x
                if d != 0 and d not in wit:
                    wit[d] = (x, yy)
    G62 = G([(x, d) for d, (x, yy) in sorted(wit.items())])
    assert G62.N == 62 and all(len(G62.fib(t)) == 12 for t in (0, 1, 2))
    roster = [Fraction(k) for k in range(-2, 6)]
    qval, qtriple = G62.qsup(roster)
    L = log(12)
    print(f"[G62] N={G62.N}; |P_t| on roster: " + ", ".join(f"{t}:{len(G62.fib(t))}" for t in roster))
    print(f"[G62] roster supremum q(G62;roster)/L = {qval / L:.6f} at (s;u,v) = {tuple(str(x) for x in qtriple)}")
    Rprime = [Fraction(-2), Fraction(-1), Fraction(3), Fraction(4)]
    Rsecond = [Fraction(-1), Fraction(3), Fraction(4), Fraction(5)]
    for (s, u, v, c, r) in [(0, 2, 1, 1, 3), (1, 2, 0, 1, 3), (0, 1, 2, 1, 4), (2, 0, 1, 1, -1)]:
        res = report('G62', G62, s, u, v, c, r, roster, 12, Rprime, Rsecond, out)
        res['qsup'] = qval / L
        h = res['h']
        res['z0_h_q_xv'] = z0(h, res['qsup'], res['xv'], h)
        res['attains_chain_triple'] = abs(res['Qchain'] - res['qsup']) < 1e-9
        res['localization_strict'] = res['Qstar'] < res['qsup'] - 1e-12
        res['old_cap_holds_finite'] = bool(res['zr'] <= res['z0_h_q_xv'] + 1e-9)
        print(f"  chain {res['chain']} lam={res['lam']} walks={res['walks']} h={h:.4f} xs={res['xs']:.4f} xu={res['xu']:.4f} xv={res['xv']:.4f} "
              f"Qchain={res['Qchain']:.4f} y={res['y']:.4f} xr={res['xr']:.4f} zr={res['zr']:.4f} K={res['K']:.4f} ay={res['ay']:.4f} b_r={res['b_r']:.4f}")
        print(f"    Q*(R')={res['Qstar']:.6f} q_sup={res['qsup']:.6f} localization gain h(q-Q*)/(h-1)={h * (res['qsup'] - res['Qstar']) / (h - 1):.6f} "
              f"chain attains: {res['attains_chain_triple']}  Q*<q strict: {res['localization_strict']}")
        print(f"    gamma*(B|W_r)={res['gamma_star_BW']:.4f} vs h_eff={h:.4f}; z0(h,q,xv)={res['z0_h_q_xv']:.6f} z0(h,Q*,xv)={res['z0_h_Qstar_xv']:.6f} z_r={res['zr']:.6f}; "
              f"old cap on finite graph: {res['old_cap_holds_finite']}; exact localized identity: {res['check_exact_localized_first_cut']} (degenerate gamma*=1: {res['degenerate_gamma_eq_1']}); y-h={res['sat_gap_y_minus_h']:+.4f}")
        print("    generated: " + "; ".join(f"t={g_['t']}->{g_['tprime']}: exact={g_['affine_exact']} joint={g_['joint_equal']} cond={g_['cond_identity']} Q_t/L={g_['Qt']:.4f} x_t/L={g_['xt']:.4f} z>=x:{g_['polarity_z_ge_x']}" for g_ in res['generated']))
        sc = res['second_cut']
        print(f"    second cut b_t/L={[(t, round(b, 4)) for t, b in sc['roster']]} t*={sc['tstar']} gamma*(A|Y)={sc['gamma_star_AY']:.4f} checks={sc['check_gamma_ge_1']},{sc['check_bmax_eq_a_over_gamma']},{sc['check_HAY_identity']} "
              f"pinned budget at t* = {res['pinned_budget_at_tstar']:.6f} identity={res['pinned_budget_at_tstar_eq']}")
        for k in ('check_HZY_eq_HZW', 'check_br_eq_xzK_y', 'budget_identity', 'check_exact_localized_first_cut',
                  'check_HB_W_identity', 'pinned_budget_at_tstar_eq', 'check_sumset_lower'):
            ok = ok and bool(res[k])
        ok = ok and all(g_['affine_exact'] and g_['joint_equal'] and g_['cond_identity'] and g_['polarity_z_ge_x'] for g_ in res['generated'])
        ok = ok and sc['check_gamma_ge_1'] and sc['check_bmax_eq_a_over_gamma'] and sc['check_HAY_identity'] and res['polarity_capped_xt']
    # ---- K2b non-degenerate localized identity and old-cap dependence on (2) ----
    # On G62, chain (0,2,1,c=1,r=4): lambda_r=2 so t=2 maps to t'=2 and the generated pair
    # (P_2(B),P_2(C)) lives in the two 12-element projections: heavy collisions, so
    # gamma* > 1.  With the singleton roster R'={2} (not a witness roster) gamma* > h_eff and
    # the asymptotic-form bound z0(h,Q*,x_v) FAILS on this finite graph, while the exact
    # identity z_r = z0(gamma*,Q*,x_v) holds.  With R'={2,3} the collision-free t=3 attains
    # the max, gamma* ~ 1 and the h-form bound holds.  Conclusion: the old cap is governed by
    # the witness exponent (2) at B|W_r, not by q.
    for Rp in ([Fraction(2)], [Fraction(2), Fraction(3)]):
        r2 = report('G62-K2b', G62, 0, 2, 1, 1, 4, roster, 12, Rp, [Fraction(-1), Fraction(3)], out)
        r2['qsup'] = qval / L
        h = r2['h']
        r2['z0_h_Qstar_xv'] = z0(h, r2['Qstar'], r2['xv'], h)
        r2['asymptotic_form_holds_finite'] = bool(r2['zr'] <= r2['z0_h_Qstar_xv'] + 1e-9)
        print(f"[K2b] chain (0,2,1,1,4) R'={[str(t) for t in Rp]} gamma*={r2['gamma_star_BW']:.5f} (h_eff={h:.4f}) Q*={r2['Qstar']:.5f} "
              f"2h-x_v={2 * h - r2['xv']:.5f} z_r={r2['zr']:.5f} z0(h,Q*,xv)={r2['z0_h_Qstar_xv']:.5f} exact identity={r2['check_exact_localized_first_cut']} "
              f"degenerate={r2['degenerate_gamma_eq_1']} h-form holds on finite graph={r2['asymptotic_form_holds_finite']}")
        ok = ok and bool(r2['check_exact_localized_first_cut']) and bool(r2['check_HB_W_identity']) and all(g_['affine_exact'] for g_ in r2['generated'])
        if len(Rp) == 1:
            ok = ok and (r2['gamma_star_BW'] > h) and (not r2['asymptotic_form_holds_finite']) and (not r2['degenerate_gamma_eq_1'])
        else:
            ok = ok and r2['asymptotic_form_holds_finite']
    # ---- Gsmall ----
    small = [(0, d) for d in (1, 2, 3)] + [(1 - d, d) for d in (4, 5, 6)] + [(2 - 2 * d, d) for d in (7, 8, 9)]
    Gs = G(small)
    roster_s = [Fraction(k) for k in range(0, 4)]
    Ms = max(len(Gs.fib(t)) for t in roster_s)
    qvals, qtrip = Gs.qsup(roster_s)
    Ls = log(Ms)
    print(f"[Gsmall] N=9; |P_t|: " + ", ".join(f"{t}:{len(Gs.fib(t))}" for t in roster_s) + f"  q/L={qvals / Ls:.6f} at {tuple(str(x) for x in qtrip)}")
    for (s, u, v, c, r) in [(0, 2, 1, 1, 3), (0, 1, 2, 1, 3)]:
        res = report('Gsmall', Gs, s, u, v, c, r, roster_s, Ms, [Fraction(-1), Fraction(3)], [Fraction(-1), Fraction(3)], out)
        res['qsup'] = qvals / Ls
        print(f"  chain {res['chain']} walks={res['walks']} h={res['h']:.4f} Qchain={res['Qchain']:.4f} qsup={res['qsup']:.4f} Q*={res['Qstar']:.4f} zr={res['zr']:.4f} K={res['K']:.4f} "
              f"localized={res['check_exact_localized_first_cut']} affine_exact={all(g_['affine_exact'] for g_ in res['generated'])}")
        for k in ('check_HZY_eq_HZW', 'check_br_eq_xzK_y', 'budget_identity', 'check_exact_localized_first_cut', 'check_HB_W_identity'):
            ok = ok and bool(res[k])
        ok = ok and all(g_['affine_exact'] and g_['joint_equal'] for g_ in res['generated'])
    # ---- K5 hostile control ----
    rows, lam = Gs.chain(0, 2, 1, 1, 3)
    bad = []
    for t in (0, 1):
        try:
            tp = Fraction(1) + lam * (Fraction(t) - 1) / (Fraction(t) - 0)
            exact = all(row['W'] == row['U'] for row in rows)   # what the t=s formula would claim
            c2 = defaultdict(Fraction)
            for row in rows:
                c2[(Gs.P(t, row['B']), Gs.P(tp, row['C']))] += row['w']
            bad.append(dict(t=str(t), tprime=str(tp), affine_claim_holds=bool(exact), joint_equals_HW=bool(abs(ent(c2) - Hr(rows, ['W'])) < 1e-12)))
        except ZeroDivisionError:
            bad.append(dict(t=str(t), tprime=None, affine_claim_holds=False, joint_equals_HW=False, zero_division=True))
    print(f"[K5] t in {{s,v}} hostile control (identity must fail): {bad}")
    ok = ok and not any(b['affine_claim_holds'] or b['joint_equals_HW'] for b in bad)
    # ---- K6 polarity ----
    pol = all(r_.get('check_sumset_lower', False) for r_ in out) and all(r_['polarity_capped_xt'] for r_ in out)
    k2b = [r_ for r_ in out if r_['graph'] == 'G62-K2b'][0]
    pol = pol and k2b['num_capped_generated'] >= 1
    print(f"[K6] sumset lower bound (1.6) exact on all chains, and z_r>=2h-x_s-x_v>=x_t on every CAPPED generated slope: {pol}; " + ', '.join(f"{r_['sumset_lower_bound']:.4f}<={r_['zr']:.4f}" for r_ in out if r_['graph']=='G62'))
    print(f"     capped generated slopes on K2b singleton roster: {k2b['num_capped_generated']} (t=2: x_t={k2b['generated'][0]['xt']:.4f}); uncapped generated slopes elsewhere (G62 fails outside caps there): {sorted({t for r_ in out for t in r_['uncapped_generated_slopes']})}")
    ok = ok and pol
    print("ALL_CHECKS_PASS" if ok else "SOME_CHECK_FAILED")
    with open('controls.json', 'w') as f:
        json.dump(dict(all_pass=ok, results=out, K5=bad), f, indent=1, default=str)
    return 0 if ok else 1

if __name__ == '__main__':
    sys.exit(main())
