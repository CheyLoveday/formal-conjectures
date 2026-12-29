#!/usr/bin/env python3
"""
Exact genuine-walk, full-J and collision/polarity controls.

Entropies are represented exactly as Q-linear combinations of log_2(p) over
primes p (LogVec).  Equality is exact by unique factorization; sign tests use
certified rational intervals from the atanh series.
"""
from fractions import Fraction
from collections import Counter, defaultdict
from math import floor, log2
import json, math

# ----------------------------------------------------------------------------
# Exact log_2 arithmetic in the Q-span of {log_2 p : p prime}
# ----------------------------------------------------------------------------

def factorize(n):
    n = abs(int(n))
    f = {}
    d = 2
    while d * d <= n:
        while n % d == 0:
            f[d] = f.get(d, 0) + 1
            n //= d
        d += 1 if d == 2 else 2
    if n > 1:
        f[n] = f.get(n, 0) + 1
    return f

def logvec_frac(q):
    """Exact vector c with log_2(q) = sum_p c[p] log_2(p), q>0 rational."""
    q = Fraction(q)
    assert q > 0
    out = defaultdict(Fraction)
    for p, e in factorize(q.numerator).items():
        out[p] += e
    for p, e in factorize(q.denominator).items():
        out[p] -= e
    return {p: c for p, c in out.items() if c != 0}

def lv_add(a, b, scale=1):
    out = defaultdict(Fraction, a)
    for p, c in b.items():
        out[p] += scale * c
    return {p: c for p, c in out.items() if c != 0}

def lv_sub(a, b):
    return lv_add(a, b, -1)

def lv_scale(a, s):
    s = Fraction(s)
    return {p: c * s for p, c in a.items() if c * s != 0}

def entropy_logvec(dist):
    """dist: dict key -> positive Fraction summing to 1.  Returns LogVec of H.
    H = -sum p log2 p."""
    out = defaultdict(Fraction)
    for p in dist.values():
        p = Fraction(p)
        assert p > 0
        lv = logvec_frac(p)
        for pr, c in lv.items():
            out[pr] -= p * c
    return {p: c for p, c in out.items() if c != 0}

# Certified rational intervals for log_2(p)
def ln_atanh_interval(x, terms):
    """x in (-1,1) Fraction; returns (lo,hi) for 2*atanh(x)."""
    assert -1 < x < 1
    s = Fraction(0)
    pw = x
    for k in range(terms):
        s += pw / (2 * k + 1)
        pw *= x * x
    # positive tail for |x|<1: sum_{k>=terms} x^{2k+1}/(2k+1)
    # <= x^{2*terms+1}/((2*terms+1)*(1-x^2))
    tail = (x ** (2 * terms + 1)) / ((2 * terms + 1) * (1 - x * x))
    return 2 * s, 2 * (s + tail)

def log2_prime_interval(p, terms=40):
    assert p >= 2
    # choose m with y=p/2^m in [3/4, 3/2]
    m = 0
    while Fraction(p, 2 ** m) >= Fraction(3, 2):
        m += 1
    while Fraction(p, 2 ** m) < Fraction(3, 4):
        m -= 1
    y = Fraction(p, 2 ** m)
    x = (y - 1) / (y + 1)
    ln_y = ln_atanh_interval(x, terms)
    ln2 = ln_atanh_interval(Fraction(1, 3), terms + 20)
    # log2 y = ln y / ln 2; ln2 positive
    a, b = ln_y
    c, d = ln2
    lo = min(a / c, a / d, b / c, b / d)
    hi = max(a / c, a / d, b / c, b / d)
    return m + lo, m + hi

_log2_cache = {}
def get_log2_interval(p, terms=40):
    key = (p, terms)
    if key not in _log2_cache:
        _log2_cache[key] = log2_prime_interval(p, terms)
    return _log2_cache[key]

def logvec_interval(lv, terms=40):
    lo = Fraction(0); hi = Fraction(0)
    for p, c in lv.items():
        a, b = get_log2_interval(p, terms)
        if c >= 0:
            lo += c * a; hi += c * b
        else:
            lo += c * b; hi += c * a
    return lo, hi

def logvec_sign(lv, terms=60):
    """Returns 1 if lv > 0, -1 if lv < 0, 0 if exactly zero."""
    if not lv:
        return 0
    lo, hi = logvec_interval(lv, terms)
    if lo > 0: return 1
    if hi < 0: return -1
    if lo == hi == 0: return 0
    # increase precision
    for t in [120, 240, 480]:
        lo, hi = logvec_interval(lv, t)
        if lo > 0: return 1
        if hi < 0: return -1
    raise RuntimeError("could not certify sign: %s in [%s,%s]" % (lv, float(lo), float(hi)))

# ----------------------------------------------------------------------------
# Genuine three-line chain
# ----------------------------------------------------------------------------

def chain_analyze(G, s, v, u, r, c, t_second=None):
    G = [(Fraction(a), Fraction(d)) for a, d in G]
    N = len(G)
    assert N > 0
    assert len({d for a, d in G}) == N  # direction uniqueness
    s, v, u, r, c = map(Fraction, (s, v, u, r, c))
    def P(idx, tt):
        a, d = G[idx]
        return a + tt * d
    # fibers at s and v
    by_s = defaultdict(list); by_v = defaultdict(list)
    for i in range(N):
        by_s[P(i, s)].append(i); by_v[P(i, v)].append(i)
    ds = {i: len(by_s[P(i, s)]) for i in range(N)}
    dv = {i: len(by_v[P(i, v)]) for i in range(N)}
    # enumerate legal walks
    walks = []
    for b in range(N):
        for a in by_s[P(b, s)]:
            for cc in by_v[P(b, v)]:
                walks.append((a, b, cc))
    mass = {}
    total_mass = Fraction(0)
    for (a, b, cc) in walks:
        m = Fraction(1, N * ds[b] * dv[b])
        mass[(a, b, cc)] = m
        total_mass += m
    assert total_mass == 1
    # marginals and variables for all walks
    vars_by_walk = {}
    dist = {k: defaultdict(Fraction) for k in
            ['A','B','C','U','V','D','X','Y','Z','W','O','ZW','UV','XY','Z_t','W_t','O_t'] if True}
    # We'll build selected distributions depending on t_second
    dist = defaultdict(lambda: defaultdict(Fraction))
    for (a, b, cc), m in mass.items():
        A, B, C = G[a], G[b], G[cc]
        U = A[0] + s * A[1]
        V = B[0] + v * B[1]
        D = C[1]
        X = A[0] + u * A[1]
        Y = X + c * D
        Z = A[0] + r * A[1]
        lam = c * (r - s) / (r - u)
        W = U + lam * D
        O = (Z, Y); ZW = (Z, W); UV = (U, V); XY = (X, Y)
        vals = {'A': (A,), 'B': (B,), 'C': (C,), 'U': (U,), 'V': (V,), 'D': (D,),
                'X': (X,), 'Y': (Y,), 'Z': (Z,), 'W': (W,), 'O': (O,),
                'ZW': (ZW,), 'UV': (UV,), 'XY': (XY,)}
        if t_second is not None:
            tt = Fraction(t_second)
            # second base: T=P_t(A), S=W_t=U + lambda_t D with lambda_t=c(t-s)/(t-u)
            T = A[0] + tt * A[1]
            lam_t = c * (tt - s) / (tt - u)
            S = U + lam_t * D
            Yt = (u - s) / (tt - s) * T + (tt - u) / (tt - s) * S  # should equal Y
            assert Yt == Y, (Yt, Y, tt)
            vals['Z_t'] = (T,); vals['W_t'] = (S,); vals['O_t'] = ((T, Y),)
        for name, vv in vals.items():
            key = vv[0]
            if isinstance(key, tuple):
                key = tuple(key)
            dist[name][key] += m
    def H(name):
        return entropy_logvec(dist[name])
    ent = {name: H(name) for name in dist.keys()}
    # entropy of full walk Xi by chain rule: H(B)+E log ds + E log dv
    # E over B uniform of log deg_s(P_s(B)) + log deg_v(P_v(B))
    lv_HXi = logvec_frac(N)
    for i in range(N):
        lv_HXi = lv_add(lv_HXi, lv_scale(logvec_frac(ds[i]), Fraction(1, N)))
        lv_HXi = lv_add(lv_HXi, lv_scale(logvec_frac(dv[i]), Fraction(1, N)))
    # direct check via unique distributions of full walks? all walks distinct; H(Xi)=-sum m log m
    dist_xi = {w: m for w, m in mass.items()}
    HXi_direct = entropy_logvec(dist_xi)
    assert lv_sub(lv_HXi, HXi_direct) == {}, "chain rule H(Xi) mismatch"

    out = {'N': N, 'walks': len(walks), 'H_Xi_LogVec': HXi_direct,
           'entropies_LogVec': ent}
    # basic recoveries and conditional laws
    # (U,V) determines B; (U,Z) determines A (r!=s)
    uv_to_b = {}; uz_to_a = {}; zw_to_o = {}; zw_to_y = {}
    for (a, b, cc), m in mass.items():
        A, B, C = G[a], G[b], G[cc]
        U = A[0] + s*A[1]; V = B[0] + v*B[1]
        Z = A[0] + r*A[1]; D = C[1]; X = A[0]+u*A[1]; Y=X+c*D
        lam = c*(r-s)/(r-u); W = U + lam*D
        assert uv_to_b.setdefault((U,V), b) == b
        assert uz_to_a.setdefault((U,Z), a) == a
        assert zw_to_o.setdefault((Z,W), (Z,Y)) == (Z,Y)
        assert zw_to_y.setdefault((Z,W), Y) == Y
    out['recoveries_ok'] = True

    # exact identities from Round-12 guards
    # functions for mutual information
    def H_of(d): return entropy_logvec(d)
    def I_pair(dxy, dx, dy):
        # I(X;Y)=H(X)+H(Y)-H(X,Y)
        return lv_sub(lv_add(ent[dx], ent[dy]), ent[dxy])
    # K = I(Z;W) = H(Z)+H(W)-H(ZW)
    K = lv_sub(lv_add(ent['Z'], ent['W']), ent['ZW'])
    # I(Z;Y) vs K + H(Y) - H(W)
    lhs1 = lv_sub(lv_add(ent['Z'], ent['Y']), ent['XY'])  # I(Z;Y) since (Z,Y)=O but XY is (X,Y) not (Z,Y)!
    # Need joint (Z,Y): O=(Z,Y) already; H(O)=H(Z,Y)
    lhs1 = lv_sub(lv_add(ent['Z'], ent['Y']), ent['O'])
    rhs1 = lv_add(K, lv_sub(ent['Y'], ent['W']))
    assert lhs1 == rhs1, (lhs1, rhs1)
    # I(Z;U|W) = H(Z)+H(U)-H(A)-K
    # I(Z;U|W)=H(Z,W)-H(W)-H(A)+H(U)
    lhs2 = lv_sub(lv_add(ent['Z'], ent['U']), lv_add(ent['A'], K))
    rhs2 = lv_add(lv_sub(ent['ZW'], ent['W']), lv_sub(ent['U'], ent['A']))
    assert lhs2 == rhs2, (lhs2, rhs2)
    # J+K = H(W)-H(D|U), with H(D|U)=H(U,W)-H(U) because lambda_r != 0.
    joint_UW = defaultdict(Fraction); joint_UZ = defaultdict(Fraction); joint_UZY = defaultdict(Fraction)
    for (a, b, cc), m in mass.items():
        A = G[a]; C = G[cc]
        U = A[0] + s * A[1]
        D = C[1]
        X = A[0] + u * A[1]
        Y = X + c * D
        Z = A[0] + r * A[1]
        lam = c * (r - s) / (r - u)
        W = U + lam * D
        joint_UW[(U, W)] += m
        joint_UZ[(U, Z)] += m
        joint_UZY[(U, Z, Y)] += m
    H_UW = entropy_logvec(joint_UW); H_UZ = entropy_logvec(joint_UZ); H_UZY = entropy_logvec(joint_UZY)
    assert H_UZY == HXi_direct, " (U,O) must recover the full walk"
    H_D_given_U = lv_sub(H_UW, ent['U'])
    J = lv_sub(lv_add(H_UZ, ent['O']), lv_add(ent['Z'], H_UZY))
    lhs_JK = lv_add(J, K)
    rhs_JK = lv_sub(ent['W'], H_D_given_U)
    assert lhs_JK == rhs_JK, (lhs_JK, rhs_JK)
    out['J_LogVec'] = J
    out['H_D_given_U_LogVec'] = H_D_given_U
    out['identities_ok'] = True
    out['K_LogVec'] = K
    out['I_Z_U_given_W_LogVec'] = lhs2

    # full-J and weighted incidence
    J_of = {}
    for i in range(N):
        J_of[i] = (int(math.floor(math.log2(ds[i]))), int(math.floor(math.log2(dv[i]))))
    # group walks by (O, J) and by O
    by_O = defaultdict(list)
    for (a,b,cc), m in mass.items():
        Z = G[a][0] + r*G[a][1]; D = G[cc][1]; X = G[a][0]+u*G[a][1]; Y=X+c*D
        o = (Z, Y)
        by_O[o].append((a,b,cc))
    # exact T_r, T_r^(J), E[1/L], E C
    T_r = Fraction(0); T_rJ = Fraction(0); E_invL = Fraction(0); E_C = Fraction(0)
    def w_of(w): # w = (a,b,cc)
        a,b,cc = w
        return Fraction(1, ds[b]*dv[b])
    for o, ws in by_O.items():
        Z_o = sum(w_of(w) for w in ws)
        p_o = Z_o / N
        lam = c*(r-s)/(r-u)
        # T_r contribution
        T_r += max(w_of(w) for w in ws) / N
        # collision
        C_o = sum((w_of(w)/Z_o)**2 for w in ws)
        E_C += p_o * C_o
        # J strata
        by_j = defaultdict(list)
        for w in ws:
            a,b,cc = w
            by_j[J_of[b]].append(w)
        for j, wjs in by_j.items():
            Z_oj = sum(w_of(w) for w in wjs)
            p_oj = Z_oj / N
            T_rJ += max(w_of(w) for w in wjs) / N
            E_invL += p_oj / len(wjs)
    assert T_r <= T_rJ
    B = 1 + int(math.floor(math.log2(N)))
    assert T_rJ <= B * B * T_r
    assert Fraction(1,4) * E_invL <= T_rJ <= 4 * E_invL
    assert T_r * T_r <= E_C <= T_r
    out['T_r'] = T_r
    out['T_rJ'] = T_rJ
    out['E_invL'] = E_invL
    out['E_C'] = E_C
    out['B'] = B
    # T_r >= 2^{-H(U|O)}
    H_U_given_O = lv_sub(HXi_direct, ent['O'])
    # sign of H(U|O)+log2(T_r) >= 0
    expr = lv_add(H_U_given_O, logvec_frac(T_r))
    out['T_ge_2minusH_certified_sign'] = logvec_sign(expr)
    assert out['T_ge_2minusH_certified_sign'] >= 0
    # H(Xi|O)=H(U|O) exact: HXi - H(O)
    out['H_U_given_O_LogVec'] = H_U_given_O
    out['H_Xi_given_O_LogVec'] = lv_sub(HXi_direct, ent['O'])
    assert out['H_U_given_O_LogVec'] == out['H_Xi_given_O_LogVec']

    # collision multiplicity / polarity control:
    # choose the most colliding fiber with at least two legal walks
    multi = [o for o, ws0 in by_O.items() if len(ws0) >= 2]
    def C_of(o):
        ws0 = by_O[o]; Z0 = sum(w_of(w) for w in ws0)
        return sum((w_of(w)/Z0)**2 for w in ws0)
    best_o = max(multi, key=C_of) if multi else next(iter(by_O))
    ws = by_O[best_o]; Z_best = sum(w_of(w) for w in ws)
    C_best = C_of(best_o)
    out['multi_walk_fibers'] = len(multi)
    out['max_collision_fiber'] = {'o': [str(x) for x in best_o], 'L': len(ws),
                                  'C_o': C_best,
                                  'C_o_ge_1_over_N': C_best >= Fraction(1, N)}
    if multi:
        assert C_best >= Fraction(1, N)  # conventional exponent at most 1
        assert len(ws) >= 2
    # exact inequality C_o >= N^{-1} is rational, no float needed

    # off-diagonal collisions at slopes and two-slope disjointness
    if t_second is not None:
        tt = Fraction(t_second)
        def output_at(w, slope):
            a, b, cc = w
            A, C = G[a], G[cc]
            U = A[0]+s*A[1]; D = C[1]
            X = A[0]+u*A[1]; Y = X+c*D
            if slope == s:
                return (U, Y)
            if slope == u:
                return (X, Y)
            lam2 = c*(slope - s)/(slope - u)
            W2 = U + lam2*D
            Z2 = A[0] + slope*A[1]
            return (Z2, Y)
        slopes = [s, u, r, tt]
        pair_slopes = defaultdict(set)
        pair_data = {}
        all_pairs = 0
        for i, w1 in enumerate(walks):
            for j in range(i+1, len(walks)):
                w2 = walks[j]
                sls = []
                for sl in slopes:
                    if output_at(w1, sl) == output_at(w2, sl):
                        sls.append(sl)
                if sls:
                    assert len(sls) == 1, ("two-slope collision", w1, w2, sls)
                    all_pairs += 1
                    pair_slopes[sls[0]].add((i,j))
                    # check D != D' when slope != u, and vector shift
                    if sls[0] != u:
                        assert G[w1[2]][1] != G[w2[2]][1]
                    else:
                        # at u, D = D'
                        assert G[w1[2]][1] == G[w2[2]][1]
                    pair_data[(i,j)] = sls[0]
        out['offdiag_collisions'] = {
            'total': all_pairs,
            'by_slope': {str(sl): len(pair_slopes[sl]) for sl in slopes},
            'two_slope_disjoint': True,
        }
        # distinct slope collisions on pairs are disjoint automatically by assert

    return out

# JSON-safe conversion of LogVec etc.
def jsonify(obj):
    if isinstance(obj, dict):
        return {str(k): jsonify(v) for k, v in obj.items()}
    if isinstance(obj, list) or isinstance(obj, tuple):
        return [jsonify(v) for v in obj]
    if isinstance(obj, Fraction):
        return str(obj)
    if isinstance(obj, defaultdict):
        return jsonify(dict(obj))
    return obj

def main():
    out = {}
    # W5 graph (Round-11 m4, exact control)
    W5 = [(0,-2), (-2,-1), (-2,0), (2,1), (-1,2)]
    out['W5'] = chain_analyze(W5, s=0, v=1, u=2, r=3, c=1, t_second=-1)

    # K=8, N=34 new nonlinear rational graph from verify_graphs
    X8 = [17,21,23,35,39,43,55,61]
    Y8 = [25,27,33,35,36,38,44,46]
    Z8 = [11,15,27,31,33,37,49,53]
    Xs, Ys, Zs = set(X8), set(Y8), set(Z8)
    G8 = []; seen = set()
    for x in X8:
        for y in Y8:
            if 2*y - x in Zs:
                d = y - x
                if d != 0 and d not in seen:
                    seen.add(d); G8.append((x, d))
    assert len(G8) == 34
    out['K8_N34_chain'] = chain_analyze(G8, s=0, v=1, u=1, r=2, c=1, t_second=3)

    # Representative exact values for the main identity on W5 (display strings)
    def lv_str(lv):
        if not lv: return "0"
        return " + ".join(f"({c})*log2({p})" for p, c in sorted(lv.items()))
    out['display'] = {
        'W5_H_Xi': lv_str(out['W5']['H_Xi_LogVec']),
        'W5_H_U_given_O': lv_str(out['W5']['H_U_given_O_LogVec']),
        'W5_T_r': str(out['W5']['T_r']),
        'W5_T_rJ': str(out['W5']['T_rJ']),
        'W5_E_C': str(out['W5']['E_C']),
        'K8_H_Xi': lv_str(out['K8_N34_chain']['H_Xi_LogVec']),
        'K8_H_U_given_O': lv_str(out['K8_N34_chain']['H_U_given_O_LogVec']),
        'K8_T_r': str(out['K8_N34_chain']['T_r']),
        'K8_T_rJ': str(out['K8_N34_chain']['T_rJ']),
        'K8_E_C': str(out['K8_N34_chain']['E_C']),
    }
    print(json.dumps(jsonify(out), indent=2))

if __name__ == '__main__':
    main()
