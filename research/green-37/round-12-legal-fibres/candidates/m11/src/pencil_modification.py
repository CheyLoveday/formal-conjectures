#!/usr/bin/env python3
"""pencil_modification.py -- Round-12 member m11 (direction d15): legal extremal
modification and second-cut transfer, on the genuine three-line chain.

New exact content (all checked on genuine direction-unique chains):

  (P1) PENCIL-INTERSECTION FORM.  For an output o=(z,y) put w=w(o):=(y-alpha_r z)/beta_r,
       alpha_r=(u-s)/(r-s), beta_r=(r-u)/(r-s) (so W_r=w on the walks with O_r=o).  Then
         L(o)  <->  U(z) INTERSECT U_w ,      U(z)=P_s(P_r^{-1}(z)),
         U_w  = {U in P_s(G) : (w-U)/lambda_r in Lambda_U},
       the walk indexed by U has mass gamma_w(U) = [(w-U)/lambda_r in Lambda_U]/(N deg_s(U) deg_v(V_{(w-U)/lambda_r})),
       p_o = sum_{U in U(z) cap U_w} gamma_w(U), pi_o(U) = gamma_w(U)/p_o,
       and S_w := {B(U, V_{(w-U)/lambda_r}) : U in U_w} has one line per U in U_w, with
       H(B|W_r=w) = H(U|W_r=w).
  (P2) NEW EXACT IDENTITY.  I(X;D | Z_r) = H(Z_r) - H(V)  for every r not in {s,u}, every c != 0
       (X=P_u(A), D=d(C), V=P_v(B)).  Hence H(P_r(A)) >= H(P_v(B)); by the (A,s)<->(C,v)
       symmetry also I(P_u(C);d(A)|P_r(C)) = H(P_r(C)) - H(P_s(B)), so H(P_r(C)) >= H(P_s(B)).
       Under Sat(h) with the outer cap this forces x_r -> 1 for EVERY available r.
  (P3) INVISIBLE-MODIFICATION BOUND.  Deleting k lines changes the walk law by
       TV <= 3q/(1-q), q = Pr(walk uses a deleted line) <= 3k/N, and every entropy of a
       walk-function changes by at most 2[h_2(delta)+delta log |supp|].  Checked exactly.
  (P4) SAT-STABILITY BOUND.  H(f | E) >= (H(f) - theta' log|supp f|)/theta, theta=Pr(E)  (theta'=1-theta);
       in particular every x-type scalar constraint survives any constant-fraction restriction.
  (P5) FINITE DIAGNOSTICS (not certificates): targeted vs random deletion on genuine chains.

Combinatorial statements are exact (Fraction).  Entropies use 60-digit decimal arithmetic.
"""
import sys, json, random
from collections import Counter, defaultdict
from fractions import Fraction
from decimal import Decimal, getcontext
getcontext().prec = 60

sys.path.insert(0, 'src')
from chain_core import Rat, Modp, Chain, proj, round09_graph, matched_pencils, varying_degree_graph, single_pencil, m2_nonlinear  # noqa: E402


def dec(x):
    return Decimal(x.numerator) / Decimal(x.denominator)


def H_dec(dist):
    return sum(dec(p) * (-dec(p).ln()) for p in dist.values() if p > 0) / Decimal(2).ln()


def frac_dist(states, key, DEN):
    cnt = Counter()
    for st in states:
        cnt[key(st)] += st['w']
    return {k: Fraction(w, DEN) for k, w in cnt.items()}


# ------------------------------------------------------------------ P1
def pencil_intersection(chain):
    R, s, v, u, c, r = chain.ring, chain.s, chain.v, chain.u, chain.c, chain.r
    lam = chain.lam()
    N = chain.N
    if isinstance(R, Rat):
        alpha = Fraction(u - s) / Fraction(r - s)
        beta = Fraction(r - u) / Fraction(r - s)
    else:
        p = R.p
        alpha = ((u - s) % p) * pow((r - s) % p, p - 2, p) % p
        beta = ((r - u) % p) * pow((r - s) % p, p - 2, p) % p
    def w_of(z, y):
        return R.div(R.add(y, R.scale(-alpha, z)), beta)
    Vdir = {d: proj(R, v, (chain.dir_line[d], d)) for d in chain.dir_line}  # V_D
    P_s = sorted(set(chain.deg_s), key=str)
    groups = chain.outputs()
    bad_sets = bad_mass = bad_post = bad_Sw = 0
    Uw_cache = {}
    for o, idx in groups.items():
        z, y = o
        w = w_of(z, y)
        if w not in Uw_cache:
            Uw = set(); gam = {}
            for U in P_s:
                D = R.div(R.add(w, R.scale(-1, U)), lam)
                if D in chain.dir_line and D in chain.Lambda[U]:
                    Uw.add(U)
                    gam[U] = Fraction(1, N * chain.deg_s[U] * chain.deg_v[Vdir[D]])
            Uw_cache[w] = (Uw, gam)
        Uw, gam = Uw_cache[w]
        Uz = set(proj(R, s, A) for A in chain.fibre_r[z])
        U_walks = set(chain.states[i]['U'] for i in idx)
        if U_walks != (Uz & Uw):
            bad_sets += 1
        p_o = sum((Fraction(chain.states[i]['w'], chain.DEN) for i in idx), Fraction(0))
        if sum((gam[U] for U in Uz & Uw), Fraction(0)) != p_o:
            bad_mass += 1
        for i in idx:
            st = chain.states[i]
            if gam[st['U']] / p_o != Fraction(st['w'], chain.DEN) / p_o:
                bad_post += 1
        for U in Uw:
            D = R.div(R.add(w, R.scale(-1, U)), lam)
            VB = Vdir[D]
            Bcands = [g for g in chain.fiber_s[U] if proj(R, v, g) == VB]
            if len(Bcands) != 1:
                bad_Sw += 1
    pBU = frac_dist(chain.states, lambda st: (st['B'], st['Wr']), chain.DEN)
    pUW = frac_dist(chain.states, lambda st: (st['U'], st['Wr']), chain.DEN)
    pW = frac_dist(chain.states, lambda st: st['Wr'], chain.DEN)
    HBW = Decimal(0); HUW = Decimal(0)
    for (B, w), p in pBU.items():
        HBW += dec(p) * (-dec(p / pW[w]).ln()) / Decimal(2).ln()
    for (U, w), p in pUW.items():
        HUW += dec(p) * (-dec(p / pW[w]).ln()) / Decimal(2).ln()
    return dict(outputs=len(groups), bad_sets=bad_sets, bad_mass=bad_mass, bad_posterior=bad_post,
                bad_Sw=bad_Sw, H_B_given_W=float(HBW), H_U_given_W=float(HUW),
                H_B_given_W_eq_H_U_given_W=bool(abs(HBW - HUW) < Decimal('1e-40')))


# ------------------------------------------------------------------ P2
def identity_XDZ(chain):
    """Exact identity: I(X;D | Z_r) = H(D|Z_r) - H(D|U)  (since (X,Z_r) -> A and D indep A | U),
    with H(D|Z_r) = H(D) + H(Z_r|V) - H(Z_r)  (V = V_D is a function of D, Z_r indep D | V).
    Sign convention used: I(X;D|Z) = H(X,Z)+H(D,Z)-H(X,D,Z)-H(Z) = H(D|Z)-H(D|X,Z).
    Also reports I(B;Z_r|V) = H(B|V)-H(B|Z_r,V) >= 0."""
    DEN = chain.DEN
    pXDZ = frac_dist(chain.states, lambda st: (st['X'], st['D'], st['Zr']), DEN)
    pXZ = frac_dist(chain.states, lambda st: (st['X'], st['Zr']), DEN)
    pDZ = frac_dist(chain.states, lambda st: (st['D'], st['Zr']), DEN)
    pZ = frac_dist(chain.states, lambda st: st['Zr'], DEN)
    pV = frac_dist(chain.states, lambda st: st['V'], DEN)
    pD = frac_dist(chain.states, lambda st: st['D'], DEN)
    pDU = frac_dist(chain.states, lambda st: (st['D'], st['U']), DEN)
    pU = frac_dist(chain.states, lambda st: st['U'], DEN)
    pZV = frac_dist(chain.states, lambda st: (st['Zr'], st['V']), DEN)
    pBZV = frac_dist(chain.states, lambda st: (st['B'], st['Zr'], st['V']), DEN)
    pZV_ = frac_dist(chain.states, lambda st: (st['Zr'], st['V']), DEN)
    pBV = frac_dist(chain.states, lambda st: (st['B'], st['V']), DEN)
    pB = frac_dist(chain.states, lambda st: st['B'], DEN)
    I = H_dec(pXZ) + H_dec(pDZ) - H_dec(pXDZ) - H_dec(pZ)
    rhs1 = (H_dec(pDZ) - H_dec(pZ)) - (H_dec(pDU) - H_dec(pU))
    rhs2 = H_dec(pD) + (H_dec(pZV) - H_dec(pV)) - H_dec(pZ) - (H_dec(pDU) - H_dec(pU))
    I_BZ_V = (H_dec(pBV) - H_dec(pV)) - (H_dec(pBZV) - H_dec(pZV_))
    return dict(I_XD_given_Z=float(I), H_D_given_Z_minus_H_D_given_U=float(rhs1), H_D_plus_H_Z_given_V_minus_H_Z_minus_H_D_given_U=float(rhs2),
                identity_holds=bool(abs(I - rhs1) < Decimal('1e-45') and abs(I - rhs2) < Decimal('1e-45')), I_nonneg=bool(I >= -Decimal('1e-45')),
                nontrivial_r_ne_v=(chain.r != chain.v), H_Z=float(H_dec(pZ)), H_V=float(H_dec(pV)),
                I_B_Z_given_V=float(I_BZ_V), H_B_given_V=float(H_dec(pBV) - H_dec(pV)),
                I_B_Z_given_V_ge_I_XD_given_Z=bool(I_BZ_V >= I - Decimal('1e-45')))


# ------------------------------------------------------------------ P3
def usage_counts(chain):
    R = chain.ring
    uA = Counter(); uB = Counter(); uC = Counter()
    for st in chain.states:
        uA[st['A']] += 1; uB[st['B']] += 1; uC[st['C']] += 1
    closed_B = all(uB[g] == chain.deg_s[proj(R, chain.s, g)] * chain.deg_v[proj(R, chain.v, g)] for g in chain.lines)
    closed_A = all(uA[g] == len(chain.Lambda[proj(R, chain.s, g)]) for g in chain.lines)
    NB = defaultdict(int)
    for B in chain.lines:
        NB[proj(R, chain.v, B)] += chain.deg_s[proj(R, chain.s, B)]
    closed_C = all(uC[g] == NB[proj(R, chain.v, g)] for g in chain.lines)
    return dict(uA=uA, uB=uB, uC=uC, closed_forms_hold=(closed_A and closed_B and closed_C))


def modify(chain, keep_mask):
    kept = [g for g in chain.lines if keep_mask[g]]
    new = Chain(kept, s=chain.s, v=chain.v, u=chain.u, c=chain.c, r=chain.r, ring=chain.ring)
    kept_set = set(kept)
    surv = [st for st in chain.states if st['A'] in kept_set and st['B'] in kept_set and st['C'] in kept_set]
    return new, surv


def tv_after_deletion(chain, new, surv, k):
    q = Fraction(1) - Fraction(sum(st['w'] for st in surv), chain.DEN)
    W = Fraction(sum(st['w'] for st in surv), chain.DEN)
    new_mass = {(st['A'], st['B'], st['C']): Fraction(st['w'], new.DEN) for st in new.states}
    Er_minus_1 = Fraction(0)
    for st in surv:
        r = (new_mass[(st['A'], st['B'], st['C'])] * chain.DEN) / Fraction(st['w'])
        Er_minus_1 += Fraction(st['w'], chain.DEN) * (r - 1) / W
    tv_cond_bound = 2 * Er_minus_1
    tv_exact = Fraction(0)
    for st in surv:
        key = (st['A'], st['B'], st['C'])
        tv_exact += abs(new_mass[key] - Fraction(st['w'], chain.DEN) / W)
    tv_total_bound = 3 * q / (1 - q)
    old_mass = {(st['A'], st['B'], st['C']): Fraction(st['w'], chain.DEN) for st in chain.states}
    allkeys = set(old_mass) | set(new_mass)
    tv_exact_total = sum((abs(new_mass.get(kk, Fraction(0)) - old_mass.get(kk, Fraction(0))) for kk in allkeys), Fraction(0)) / 2
    return dict(k=k, q=float(q), q_le_3k_over_N=bool(q <= Fraction(3 * k, chain.N)), tv_exact_total=float(tv_exact_total),
                tv_total_bound=float(tv_total_bound), total_ok=bool(tv_exact_total <= tv_total_bound),
                tv_cond_exact=float(tv_exact), tv_cond_bound=float(tv_cond_bound), cond_ok=bool(tv_exact <= tv_cond_bound))


def entropies(chain):
    DEN = chain.DEN
    out = {}
    out['H_U_given_O'] = H_dec(frac_dist(chain.states, lambda st: (st['U'], st['Zr'], st['Y']), DEN)) - H_dec(frac_dist(chain.states, lambda st: (st['Zr'], st['Y']), DEN))
    out['x_s'] = H_dec(frac_dist(chain.states, lambda st: st['U'], DEN))
    out['x_v'] = H_dec(frac_dist(chain.states, lambda st: st['V'], DEN))
    out['x_u'] = H_dec(frac_dist(chain.states, lambda st: st['X'], DEN))
    out['x_r'] = H_dec(frac_dist(chain.states, lambda st: st['Zr'], DEN))
    out['Q'] = H_dec(frac_dist(chain.states, lambda st: (st['X'], st['V']), DEN))
    out['y'] = H_dec(frac_dist(chain.states, lambda st: st['Y'], DEN))
    out['z_r'] = H_dec(frac_dist(chain.states, lambda st: st['Wr'], DEN))
    out['K'] = out['x_r'] + out['z_r'] - H_dec(frac_dist(chain.states, lambda st: (st['Zr'], st['Wr']), DEN))
    out['I_UW'] = out['z_r'] - (H_dec(frac_dist(chain.states, lambda st: (st['U'], st['D']), DEN)) - out['x_s'])
    out['J'] = out['I_UW'] - out['K']
    return out


def h2(d):
    d = dec(d)
    if d >= 1:
        return Decimal(1)
    return (-d * d.ln() - (1 - d) * (1 - d).ln()) / Decimal(2).ln()


def entropy_change_bound(chain_old, new, surv):
    q = Fraction(1) - Fraction(sum(st['w'] for st in surv), chain_old.DEN)
    delta = min(Fraction(1), 3 * q / (1 - q))
    e_old = entropies(chain_old); e_new = entropies(new)
    logN = Decimal(chain_old.N).ln() / Decimal(2).ln()
    bound = 2 * (h2(delta) + dec(delta) * (logN + 3))
    res = {}
    for key in e_old:
        diff = abs(e_new[key] - e_old[key])
        res[key] = dict(old=float(e_old[key]), new=float(e_new[key]), absdiff=float(diff), ok=bool(diff <= bound + Decimal('1e-30')))
    res['delta'] = float(delta); res['bound_bits'] = float(bound)
    return res


# ------------------------------------------------------------------ P4
def sat_stability(chain, keep_mask):
    kept_set = set(g for g in chain.lines if keep_mask[g])
    DEN = chain.DEN
    res = {}
    for name, keyf in [('P_s(B)', lambda st: st['U']), ('P_v(B)', lambda st: st['V'])]:
        val_old = H_dec(frac_dist(chain.states, keyf, DEN))
        num = Decimal(0); theta = Fraction(0)
        for st in chain.states:
            if st['B'] in kept_set:
                p = Fraction(st['w'], DEN)
                num += dec(p) * (-dec(p).ln()) / Decimal(2).ln()
                theta += p
        Hcond = (num + dec(theta) * (dec(theta).ln()) / Decimal(2).ln()) / dec(theta)   # -sum p_E log(p_E/theta)
        supp = len(set(keyf(st) for st in chain.states))
        bound = (val_old - dec(1 - theta) * Decimal(supp).ln() / Decimal(2).ln()) / dec(theta)
        res[name] = dict(old=float(val_old), cond=float(Hcond), bound=float(bound), theta=float(theta),
                         ok=bool(Hcond >= bound - Decimal('1e-40')))
    return res


def add_lines(chain, new_lines):
    """Add lines with fresh directions; return new chain and q_add = Pr_new(walk uses an added line)."""
    new = Chain(chain.lines + list(new_lines), s=chain.s, v=chain.v, u=chain.u, c=chain.c, r=chain.r, ring=chain.ring)
    added = set(new_lines)
    q_add = Fraction(sum(st['w'] for st in new.states if st['A'] in added or st['B'] in added or st['C'] in added), new.DEN)
    old_mass = {(st['A'], st['B'], st['C']): Fraction(st['w'], chain.DEN) for st in chain.states}
    new_mass = {(st['A'], st['B'], st['C']): Fraction(st['w'], new.DEN) for st in new.states}
    tv = sum((abs(new_mass.get(k, Fraction(0)) - old_mass.get(k, Fraction(0))) for k in set(old_mass) | set(new_mass)), Fraction(0)) / 2
    return new, q_add, tv


def fresh_lines(chain, k, seed):
    """k lines with directions disjoint from d(G), intercepts chosen generically (rationals)."""
    rng = random.Random(seed)
    R = chain.ring
    assert isinstance(R, Rat)
    dirs = set(chain.dir_line)
    out = []
    while len(out) < k:
        d = (Fraction(rng.randint(-50, 50) * 7 + 3, rng.randint(1, 9)), Fraction(rng.randint(1, 60) * 11 + 5, rng.randint(1, 7)))
        if d in dirs:
            continue
        a = (Fraction(rng.randint(-30, 30) * 13 + 1, rng.randint(1, 5)), Fraction(rng.randint(-30, 30) * 17 + 2, rng.randint(1, 6)))
        dirs.add(d)
        out.append((a, d))
    return out


def normalized(chain):
    e = entropies(chain)
    L = Decimal(chain.N).ln() / Decimal(2).ln()
    return {k: float(v / L) for k, v in e.items()}


def independence_exact(chain):
    DEN = chain.DEN
    pZW = frac_dist(chain.states, lambda st: (st['Zr'], st['Wr']), DEN)
    pZ = frac_dist(chain.states, lambda st: st['Zr'], DEN)
    pW = frac_dist(chain.states, lambda st: st['Wr'], DEN)
    worst = max(abs(pzw - pZ[z] * pW[w]) for (z, w), pzw in pZW.items())
    return worst == 0, float(worst)


def deletion_experiment(chain, theta, seed):
    """Usage-targeted deletion vs random deletion of the same size; exact legality, decimal entropies.
    Normalized by log N' of the restricted graph (diagnostic only; finite trend, not a certificate)."""
    uc = usage_counts(chain)
    N = chain.N
    k = max(1, int(round(theta * N)))
    rng = random.Random(seed)
    res = {}
    order = {
        'uA': sorted(chain.lines, key=lambda g: (uc['uA'][g], str(g)), reverse=True),
        'uB': sorted(chain.lines, key=lambda g: (uc['uB'][g], str(g)), reverse=True),
        'uC': sorted(chain.lines, key=lambda g: (uc['uC'][g], str(g)), reverse=True),
        'tot': sorted(chain.lines, key=lambda g: (uc['uA'][g] + uc['uB'][g] + uc['uC'][g], str(g)), reverse=True),
        'lowC': sorted(chain.lines, key=lambda g: (uc['uC'][g], str(g))),
    }
    for name, lst in order.items():
        S = set(lst[:k])
        keep = {g: (g not in S) for g in chain.lines}
        new, surv = modify(chain, keep)
        nz = normalized(new)
        nz0 = normalized(chain)
        res[name] = dict(k=k, N_prime=new.N, w_r=nz['H_U_given_O'], w_r_orig_scale=float(entropies(new)['H_U_given_O'] / (Decimal(chain.N).ln() / Decimal(2).ln())),
                         Q=nz['Q'], y=nz['y'], x_s=nz['x_s'], x_v=nz['x_v'], x_r=nz['x_r'], K=nz['K'], J=nz['J'],
                         d_w_r_vs_orig=nz['H_U_given_O'] - nz0['H_U_given_O'], d_Q=nz['Q'] - nz0['Q'], d_y=nz['y'] - nz0['y'])
    for trial in range(3):
        S = set(rng.sample(chain.lines, k))
        keep = {g: (g not in S) for g in chain.lines}
        new, surv = modify(chain, keep)
        nz = normalized(new); nz0 = normalized(chain)
        res[f'random{trial}'] = dict(k=k, N_prime=new.N, w_r=nz['H_U_given_O'], w_r_orig_scale=float(entropies(new)['H_U_given_O'] / (Decimal(chain.N).ln() / Decimal(2).ln())),
                                     Q=nz['Q'], y=nz['y'], x_s=nz['x_s'], x_v=nz['x_v'], x_r=nz['x_r'], K=nz['K'], J=nz['J'],
                                     d_w_r_vs_orig=nz['H_U_given_O'] - nz0['H_U_given_O'], d_Q=nz['Q'] - nz0['Q'], d_y=nz['y'] - nz0['y'])
    return res


def build(name):
    if name == 'round09':
        lines, kw, params = round09_graph(); return Chain(lines, ring=Rat(), params=params, **kw), 'round09 r=1 (v=1,u=2,c=2)'
    if name == 'matched':
        lines, kw = matched_pencils(5, 2, 2, 4, Fraction(4, 5)); return Chain(lines, ring=Rat(), **kw), 'matched k=5 (v=4/5,u=3,r=1)'
    if name == 'varying':
        lines, kw = varying_degree_graph(); return Chain(lines, ring=Rat(), **kw), 'varying degrees (v=1,u=2,c=3,r=3)'
    if name == 'pencil':
        lines, kw = single_pencil(3, 3); return Chain(lines, ring=Rat(), **kw), 'single pencil'
    if name == 'm2p3':
        lines, kw, params = m2_nonlinear(3); return Chain(lines, ring=Modp(3), params=params, **kw), 'm2 nonlinear p=3 (finite-field control, v=1,u=1,c=1,r=2)'
    raise ValueError(name)


def matched_independence_controls():
    """Exact finite illustration of restriction-minimality on the matched-pencil family (Prop. 10 family):
    which deletions preserve exact independence Z_r indep W_r?"""
    lines, kw = matched_pencils(6, 2, 2, 4, Fraction(4, 5))
    ch = Chain(lines, ring=Rat(), **kw)
    # structure: G_j = lines with U_j = (jL,0); within G_j lines indexed by (x,y), x in 1..2, y in 1..2
    def key(g):
        a, d = g
        x = d[0] + a[0]  # x - jL + jL
        return (int(a[0] / 4), int(x), int(d[1]))
    indep0, worst0 = independence_exact(ch)
    out = dict(N=ch.N, indep_original=indep0)
    # (a) matched deletion: delete the same (x,y) line from every G_j
    S = set(g for g in ch.lines if key(g)[1:] == (1, 1))
    keep = {g: (g not in S) for g in ch.lines}
    new, _ = modify(ch, keep)
    out['matched_deletion'] = dict(deleted=len(S), N_prime=new.N, indep_preserved=independence_exact(new)[0])
    # (b) unmatched deletion: delete one (x,y) line only from G_0 and G_1
    S2 = set(g for g in ch.lines if key(g)[1:] == (2, 2) and key(g)[0] in (0, 1))
    keep = {g: (g not in S2) for g in ch.lines}
    new2, _ = modify(ch, keep)
    out['unmatched_deletion'] = dict(deleted=len(S2), N_prime=new2.N, indep_preserved=independence_exact(new2)[0])
    # (c) delete a whole pencil G_j
    S3 = set(g for g in ch.lines if key(g)[0] == 2)
    keep = {g: (g not in S) for g in ch.lines}
    new3, _ = modify(ch, keep)
    out['whole_pencil_deletion'] = dict(deleted=len(S3), indep_preserved=independence_exact(new3)[0], N_prime=new3.N)
    return out


E2 = False


def run(which, e2=None):
    global E2
    E2 = bool(e2) if e2 is not None else E2
    outs = []
    for name in (['round09', 'matched', 'varying', 'pencil', 'm2p3'] if which == 'all' else [which]):
        ch, label = build(name)
        rec = dict(label=label, N=ch.N, walks=len(ch.states), log2N=float(Decimal(ch.N).ln() / Decimal(2).ln()))
        rec['P1_pencil_intersection'] = pencil_intersection(ch)
        rec['P2_identity'] = identity_XDZ(ch)
        uc = usage_counts(ch)
        rec['usage_closed_forms'] = uc['closed_forms_hold']
        rec['base_normalized'] = normalized(ch)
        rec['independence_exact'] = independence_exact(ch)
        rng = random.Random(12345)
        mods = {}
        for k in sorted(set([1, ch.N // 20, ch.N // 5])):
            if k < 1 or k >= ch.N:
                continue
            S = set(rng.sample(ch.lines, k))
            keep = {g: (g not in S) for g in ch.lines}
            new, surv = modify(ch, keep)
            tv = tv_after_deletion(ch, new, surv, k)
            chg = entropy_change_bound(ch, new, surv)
            mods['del' + str(k)] = dict(tv=tv, entropy_change_ok=all(v['ok'] for k_, v in chg.items() if k_ not in ('delta', 'bound_bits')),
                                        d_H_U_given_O=chg['H_U_given_O']['absdiff'], delta=chg['delta'], bound_bits=chg['bound_bits'])
            if isinstance(ch.ring, Rat) and k <= 3:
                newl, q_add, tv_add = add_lines(ch, fresh_lines(ch, k, 99 + k))
                mods['add' + str(k)] = dict(k=k, q_add=float(q_add), q_add_le_3k_over_Nprime=bool(q_add <= Fraction(3 * k, newl.N)), tv=float(tv_add), tv_eq_q_add=bool(tv_add == q_add))
        rec['P3_modification'] = mods
        rng = random.Random(777)
        k = ch.N // 2
        S = set(rng.sample(ch.lines, k))
        keep = {g: (g not in S) for g in ch.lines}
        rec['P4_sat_stability_half_deletion'] = sat_stability(ch, keep)
        if name in ('round09', 'varying') and E2:
            rec['E2_deletion_diagnostics_theta_1/5'] = deletion_experiment(ch, Fraction(1, 5), 5)
            rec['E2_deletion_diagnostics_theta_2/5'] = deletion_experiment(ch, Fraction(2, 5), 6)
        outs.append(rec)
    if which == 'all':
        outs.append(dict(label='E1_matched_independence_controls', **matched_independence_controls()))
    return outs


if __name__ == '__main__':
    which = sys.argv[1] if len(sys.argv) > 1 else 'all'
    for rec in run(which, e2=(len(sys.argv) > 2 and sys.argv[2] == 'e2')):
        print(json.dumps(rec, indent=1, default=str))
