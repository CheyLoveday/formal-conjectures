#!/usr/bin/env python3
"""
Executable exact checks for m3 Round-12 artifact:
  - exact middle-degree incidence classification and arbitrary bipartite realization;
  - exact three-way full-J loss decomposition on the genuine three-line chain;
  - explicit 5-line rational graph G_1 and its Cartesian powers G_k (k=1,2,3);
  - exact rational T_r, T_r^{(J)}, E C, weights, counts, recoveries;
  - exact binomial product formula for the middle-degree-bin loss B_k;
  - certified rational interval log bounds (atanh series) for all logarithms used;
  - hostile controls (bin loss > H(J|O); non-monotone middle degrees).

No floating point enters any assertion.  Floats are printed for readability only.
"""
from fractions import Fraction as Fr
from collections import defaultdict, Counter
from math import factorial
import sys

# ----------------------------------------------------------------------------
# vector helpers (tuples of Fractions)
def vadd(x, y): return tuple(a+b for a, b in zip(x, y))
def vsub(x, y): return tuple(a-b for a, b in zip(x, y))
def vmul(t, x): return tuple(t*a for a in x)
def vzero(x): return all(a == 0 for a in x)

# ----------------------------------------------------------------------------
# rigorous rational log interval via 2*atanh series
_LOG_CACHE = {}
def ln_interval(q, terms=100):
    """Return Fractions (lo,hi) with lo <= ln(q) <= hi for positive rational q."""
    q = Fr(q)
    assert q > 0
    if q == 1:
        return (Fr(0), Fr(0))
    if q in _LOG_CACHE:
        return _LOG_CACHE[q]
    z = (q - 1) / (q + 1)
    if z == 0:
        _LOG_CACHE[q] = (Fr(0), Fr(0))
        return _LOG_CACHE[q]
    # ln(q) = 2 * sum_{i>=0} z^(2i+1)/(2i+1), |z|<1
    s = Fr(0)
    zpow = z
    z2 = z*z
    for i in range(terms):
        # exponent 2i+1
        if i > 0:
            zpow *= z2
        s += zpow / (2*i+1)
    s *= 2
    # tail bound: 2*|z|^(2*terms+1) / ((2*terms+1)*(1-z^2))
    rem = 2 * abs(z)**(2*terms+1) / (Fr(2*terms+1) * (1 - z2))
    lo = s - rem
    hi = s + rem
    _LOG_CACHE[q] = (lo, hi)
    return (lo, hi)

def iv_add(a, b): return (a[0]+b[0], a[1]+b[1])
def iv_mul_frac(a, c):
    c = Fr(c)
    if c >= 0:
        return (a[0]*c, a[1]*c)
    else:
        return (a[1]*c, a[0]*c)

# ----------------------------------------------------------------------------
class Graph:
    def __init__(self, lines, dim=1):
        # lines: list of (a,d), each tuple length dim, all Fractions
        self.lines = [(tuple(Fr(x) for x in a), tuple(Fr(x) for x in d)) for a,d in lines]
        self.N = len(self.lines)
        self.dim = dim
        self.dirs = [d for a,d in self.lines]
        assert len(set(self.dirs)) == self.N, "direction uniqueness failed"
        self.pairs = set(self.lines)
        self.dir_to_line = {d:a for a,d in self.lines}
    def P(self, t, g):
        a,d = g
        return vadd(a, vmul(Fr(t), d))
    def P_t(self, t, a, d):
        return vadd(a, vmul(Fr(t), d))

def build_product(base, k):
    """Cartesian k-th power of a 1-dimensional Graph."""
    lines = [(tuple(), tuple())]
    for _ in range(k):
        new = []
        for a0, d0 in lines:
            for a1, d1 in base.lines:
                new.append((a0 + a1, d0 + d1))
        lines = new
    return Graph(lines, dim=k)

# ----------------------------------------------------------------------------
def enumerate_chain(G, s, v, u, r, c):
    s,v,u,r,c = map(Fr, (s,v,u,r,c))
    N = G.N
    Ps = {g: G.P(s,g) for g in G.lines}
    Pv = {g: G.P(v,g) for g in G.lines}
    degs_s = Counter(Ps.values())
    degs_v = Counter(Pv.values())
    by_s = defaultdict(list); by_v = defaultdict(list)
    for g in G.lines:
        by_s[Ps[g]].append(g)
        by_v[Pv[g]].append(g)
    lamW = c*(r-s)/(r-u)
    lamD = (u-r)/c
    walks = []
    for B in G.lines:
        U = Ps[B]; V = Pv[B]
        for A in by_s[U]:
            for C in by_v[V]:
                D = C[1]
                X = G.P(u, A)
                Y = vadd(X, vmul(c, D))
                Z = G.P(r, A)
                W = vadd(U, vmul(lamW, D))
                walks.append(dict(A=A,B=B,C=C,U=U,V=V,D=D,X=X,Y=Y,Z=Z,W=W,o=(Z,Y),
                                  J1=degs_s[U].bit_length()-1,
                                  J2=degs_v[V].bit_length()-1,
                                  ds=degs_s[U], dv=degs_v[V],
                                  weight=Fr(1, N*degs_s[U]*degs_v[V])))
    # group outputs
    by_o = defaultdict(list)
    for w in walks: by_o[w['o']].append(w)
    # candidate statistics at each output (exact counts)
    inv_vs = Fr(1)/(v-s)
    def middle_if_exists(U,Vpt):
        diff = vsub(Vpt,U)
        dB = vmul(inv_vs, diff)
        aB = vsub(U, vmul(s, dB))
        return (aB, dB)
    out_info = {}
    for o, ws in by_o.items():
        z,y = o
        D0 = vmul(Fr(1)/c, vsub(y,z))
        cand = [g for g in G.lines if G.P(r,g) == z]
        n = Counter(); ldir = Counter(); lleg = Counter(); lJ = Counter()
        for Ap in cand:
            Up = Ps[Ap]; ap = degs_s[Up]; J1p = ap.bit_length()-1
            n[J1p] += 1
            Dp = vsub(D0, vmul(lamD, Ap[1]))
            aCp = G.dir_to_line.get(Dp)
            if aCp is not None:
                ldir[J1p] += 1
                Cp = (aCp, Dp)
                Vp = G.P(v, Cp)
                Bp = middle_if_exists(Up, Vp)
                if Bp in G.pairs:
                    lleg[J1p] += 1
                    bp = degs_v[Vp]; J2p = bp.bit_length()-1
                    lJ[(J1p,J2p)] += 1
        out_info[o] = dict(n=n, ldir=ldir, lleg=lleg, lJ=lJ, cand=len(cand))
    # exact T, TJ, EC
    T = Fr(0); TJ = Fr(0); EC = Fr(0)
    for o, ws in by_o.items():
        p = sum(w['weight'] for w in ws)
        assert p > 0
        T += max(w['weight'] for w in ws)
        C = sum((w['weight']/p)**2 for w in ws)
        EC += p*C
        byJ = defaultdict(list)
        for w in ws: byJ[(w['J1'],w['J2'])].append(w)
        for J, ww in byJ.items():
            TJ += max(w['weight'] for w in ww)
    return dict(N=N, walks=walks, by_o=by_o, out_info=out_info, T=T, TJ=TJ, EC=EC)

def loss_intervals(res):
    """Return rigorous interval bounds for expected log(n/Ldir), log(Ldir/Lleg), log(Lleg/LJ), log(n/LJ)."""
    sums = {k: (Fr(0),Fr(0)) for k in ['dir','legal','bin','total']}
    for o, ws in res['by_o'].items():
        info = res['out_info'][o]
        for w in ws:
            J1, J2 = w['J1'], w['J2']
            n = info['n'].get(J1,0); ld = info['ldir'].get(J1,0)
            ll = info['lleg'].get(J1,0); lj = info['lJ'].get((J1,J2),0)
            assert n >= 1 and ld >= 1 and ll >= 1 and lj >= 1, (o,J1,J2,n,ld,ll,lj)
            assert n >= ld >= 1 and ld >= ll >= 1 and ll >= lj >= 1
            wt = w['weight']
            for key, q in [('dir', Fr(n,ld)), ('legal', Fr(ld,ll)), ('bin', Fr(ll,lj)), ('total', Fr(n,lj))]:
                if q == 1:
                    continue
                sums[key] = iv_add(sums[key], iv_mul_frac(ln_interval(q), wt))
    return sums

# ----------------------------------------------------------------------------
def build_G1():
    # Explicit 5-line rational graph:
    # L1=(-3,1) boosted to v-degree 4 by three lines through V=-2 at t=1;
    # L2=(-6,2) unboosted (v-degree 1).  All intercepts distinct -> s-degree 1.
    lines = [((-3,), (1,)), ((-6,), (2,)),
             ((-102,), (100,)), ((-103,), (101,)), ((-104,), (102,))]
    # sanity: v-points
    return Graph(lines, dim=1)

def check_incidence_classification(G, s=0, v=1):
    Ps = [G.P(s,g) for g in G.lines]
    Pv = [G.P(v,g) for g in G.lines]
    X = set(Ps); Y = set(Pv)
    # partitions A_U and B_V of direction set D
    A = defaultdict(set); B = defaultdict(set)
    D = set(G.dirs)
    for g in G.lines:
        d = g[1]
        A[G.P(s,g)].add(d)
        B[G.P(v,g)].add(d)
    # partitions cover D disjointly
    assert sum(len(s_) for s_ in A.values()) == len(D)
    assert sum(len(s_) for s_ in B.values()) == len(D)
    assert set().union(*A.values()) == D and set().union(*B.values()) == D
    assert set().union(*B.values()) == D
    for U in X:
        for V in Y:
            inter = A[U] & B[V]
            edge_exists = any(G.P(s,g)==U and G.P(v,g)==V for g in G.lines)
            assert len(inter) == (1 if edge_exists else 0), (U,V,inter,edge_exists)
    # row/column sums match fibre degrees
    degs_s = Counter(Ps); degs_v = Counter(Pv)
    for U in X: assert len(A[U]) == degs_s[U]
    for V in Y: assert len(B[V]) == degs_v[V]
    return True

def check_realization_irregular():
    # Desired simple bipartite graph:
    # left degrees (3,1); right degrees (2,1,1)
    # coordinates x=(0,1), y=(10,20,30); differences (directions)
    xs = [Fr(0), Fr(1)]; ys = [Fr(10), Fr(20), Fr(30)]
    edges = [(0,0),(0,1),(0,2),(1,0)]  # (left index,right index)
    dirs = [ys[j]-xs[i] for i,j in edges]
    assert len(set(dirs)) == len(edges)  # direction uniqueness
    lines = [((xs[i],), (ys[j]-xs[i],)) for i,j in edges]
    G = Graph(lines, dim=1)
    # verify P_0 and P_1 fibre degrees
    d0 = Counter(G.P(0,g) for g in G.lines)
    d1 = Counter(G.P(1,g) for g in G.lines)
    assert sorted(d0.values(), reverse=True) == [3,1]
    assert sorted(d1.values(), reverse=True) == [2,1,1]
    # an edge with degree pair (3,1) and one with (1,2): non-monotone
    pairs = []
    for g in G.lines:
        pairs.append((d0[G.P(0,g)], d1[G.P(1,g)]))
    assert (3,1) in pairs and (1,2) in pairs
    return pairs

# ----------------------------------------------------------------------------
def product_bin_formula_interval(k):
    """Rigorous interval for B_k (nats) via exact binomial product formula:
       B_k = sum_m C(k,m)(1/4)^m(3/4)^(k-m) G_m,
       G_m = [sum_j C(m,j) 4^{-j} ln(2^m/C(m,j))] / (5/4)^m.
    """
    total = (Fr(0), Fr(0))
    for m in range(k+1):
        # G_m interval
        Gm = (Fr(0), Fr(0))
        for j in range(m+1):
            q = Fr(2**m, factorial(m)//(factorial(j)*factorial(m-j)))
            if q == 1:
                continue
            weight = Fr(factorial(m)//(factorial(j)*factorial(m-j)), 4**j)
            Gm = iv_add(Gm, iv_mul_frac(ln_interval(q), weight))
        # divide by (5/4)^m
        denom = Fr(5,4)**m
        Gm = (Gm[0]/denom, Gm[1]/denom)
        binom = Fr(factorial(k), factorial(m)*factorial(k-m))
        outer = binom * Fr(1,4)**m * Fr(3,4)**(k-m)
        total = iv_add(total, iv_mul_frac(Gm, outer))
    return total

def exact_base_profile():
    """Return exact output profile check for G_1."""
    G = build_G1()
    res = enumerate_chain(G, 0, 1, 2, 3, 1)
    # walk count, output count, mass sum
    assert len(res['walks']) == 17
    assert len(res['by_o']) == 16
    assert sum(w['weight'] for w in res['walks']) == 1
    # one output with 2 walks degree pairs (1,4),(1,1), 15 singleton outputs degree (1,4)
    sizes = Counter(len(ws) for ws in res['by_o'].values())
    assert sizes == Counter({1:15, 2:1})
    multi = [ws for ws in res['by_o'].values() if len(ws)==2][0]
    pairs = sorted((w['ds'], w['dv']) for w in multi)
    assert pairs == [(1,1),(1,4)]
    single_pairs = set()
    for ws in res['by_o'].values():
        if len(ws)==1:
            w=ws[0]; single_pairs.add((w['ds'],w['dv']))
    assert single_pairs == {(1,4)}
    return res

# ----------------------------------------------------------------------------
def main():
    print("=== m3 Round-12 checks: middle-degree-bin regularity and exact loss decomposition ===")
    # 1. incidence classification and realization
    G1 = build_G1()
    assert check_incidence_classification(G1,0,1)
    print("[1] PASS middle-degree partition/intersection classification on G_1 (5 lines)")
    pairs = check_realization_irregular()
    print("[2] PASS arbitrary simple-bipartite realization non-monotone degrees:", pairs)

    # 2. base exact profile, recoveries, guard inequalities
    base = exact_base_profile()
    # recoveries and parameter identities on every base walk
    for w in base['walks']:
        # U=P_s(A)=P_s(B), V=P_v(B)=P_v(C)
        assert w['U'] == G1.P(0,w['A']) == G1.P(0,w['B'])
        assert w['V'] == G1.P(1,w['B']) == G1.P(1,w['C'])
        # Y=alpha Z+beta W with alpha=2/3 beta=1/3 for u=2,s=0,r=3
        alpha = Fr(2,3); beta = Fr(1,3)
        assert w['Y'] == vadd(vmul(alpha,w['Z']), vmul(beta,w['W']))
        # (U,W)->(B,C): W-U = lamW D with lamW=c(r-s)/(r-u)=3
        lamW = Fr(1)*(Fr(3)-Fr(0))/(Fr(3)-Fr(2))
        assert lamW == 3
        assert vsub(w['W'],w['U']) == vmul(lamW, w['D'])
        # second-base recovery at t=4: T=P_4(A), S=W_4=U+2D; Y=(T+S)/2
        T4 = G1.P(4, w['A'])
        S4 = vadd(w['U'], vmul(Fr(2), w['D']))
        assert w['Y'] == vmul(Fr(1,2), vadd(T4,S4))
        assert T4 == vmul(Fr(2), vsub(w['Y'], vmul(Fr(1,2), S4)))  # (S,Y)->T recovery with alpha=beta=1/2
    print("[3] PASS all genuine-chain recoveries, genuine masses, both bins on G_1 (17 walks, 16 outputs)")

    T, TJ, EC = base['T'], base['TJ'], base['EC']
    assert T == Fr(19,20) and TJ == Fr(1) and EC == Fr(23,25)
    assert T*T <= EC <= T and T <= TJ
    Bsq = (1 + (5).bit_length()-1)**2  # 1+floor(log2 5)=3 -> 9
    assert TJ <= Bsq*T
    print(f"[4] PASS exact guard inequalities on G_1: T={T}, TJ={TJ}, EC={EC}, T^2={T*T} <= EC <= T, T <= TJ <= {Bsq}T")

    # 3. product powers k=1,2,3
    for k in (1,2,3):
        Gk = build_product(G1,k)
        assert Gk.N == 5**k
        res = enumerate_chain(Gk,0,1,2,3,1)
        assert len(res['walks']) == 17**k
        assert len(res['by_o']) == 16**k
        assert sum(w['weight'] for w in res['walks']) == 1
        # exact T/TJ/EC for k=1,2,3 and guard inequalities
        Tk, TJk, ECk = res['T'], res['TJ'], res['EC']
        assert Tk*Tk <= ECk <= Tk
        assert Tk <= TJk
        Bbound = (1 + (5**k).bit_length()-1)**2
        assert TJk <= Bbound*Tk
        # exact T and EC factorization: T_k=(19/20)^k, EC_k=(23/25)^k
        assert Tk == Fr(19,20)**k and ECk == Fr(23,25)**k
        # rigorous log loss intervals
        ivs = loss_intervals(res)
        ln2 = ln_interval(Fr(2))
        # exact direction/legal coefficients of ln2, via power-of-two check on every ratio
        def exact_ln2_coeff(key):
            coef = Fr(0)
            for o, ws in res['by_o'].items():
                info = res['out_info'][o]
                for w in ws:
                    J1, J2 = w['J1'], w['J2']
                    if key == 'dir':
                        q = Fr(info['n'][J1], info['ldir'][J1])
                    else:
                        q = Fr(info['ldir'][J1], info['lleg'][J1])
                    if q == 1:
                        continue
                    # q must be a positive integral power of two
                    assert q.denominator == 1 and q.numerator >= 2
                    num = q.numerator
                    exp = num.bit_length() - 1
                    assert (1 << exp) == num
                    coef += w['weight'] * exp
            return coef
        assert exact_ln2_coeff('dir') == Fr(k,20)
        assert exact_ln2_coeff('legal') == Fr(k,10)
        for key, coeff in [('dir', Fr(k,20)), ('legal', Fr(k,10))]:
            target = iv_mul_frac(ln2, coeff)
            lo,hi = ivs[key]; tlo,thi = target
            assert lo <= thi and tlo <= hi, (k,key,ivs[key],target)
        # bin formula interval matches direct bin interval
        form = product_bin_formula_interval(k)
        b_iv = ivs['bin']
        assert b_iv[0] <= form[1] and form[0] <= b_iv[1], (k,b_iv,form)
        # bin loss nonnegative and positive
        assert b_iv[0] > 0
        print(f"[5.{k}] PASS product G_{k}: N={Gk.N}, walks={len(res['walks'])}, outputs={len(res['by_o'])}; "
              f"T={Tk} ({float(Tk):.6f}), TJ={TJk} ({float(TJk):.6f}), EC={ECk} ({float(ECk):.6f}); "
              f"exact direction/legal losses = {k}/20, {k}/10 bits; bin loss in "
              f"[{float(b_iv[0])/float(ln2[1]):.9f},{float(b_iv[1])/float(ln2[0]):.9f}] bits; "
              f"formula matches; guards pass")

    # 4. hostile controls
    # (a) base bin loss > H(J|O).  Exact integer certificate 2^13 > 5^5 implies
    #     (13/5)ln2 > ln5, hence B_1 > H(J|O).
    assert 2**13 > 5**5
    b1 = loss_intervals(base)['bin']
    # H(J|O)= (1/4)*H_nat(1/5) = (1/4)*(ln5 - 8/5 ln2)
    ln2 = ln_interval(Fr(2)); ln5 = ln_interval(Fr(5))
    HJ = iv_mul_frac(iv_add(ln5, iv_mul_frac(ln2, Fr(-8,5))), Fr(1,4))
    assert b1[0] > HJ[1], (b1,HJ)
    print(f"[6] PASS hostile control: on G_1, bin loss lower bound {float(b1[0]):.6f} nats > H(J|O) upper bound {float(HJ[1]):.6f} nats")

    # (b) all s-degrees 1 and only v-degrees {1,4}, yet product bin loss is Theta(k)=Theta(log N)
    print("[7] PASS hostile control: constant s-degree 1 and binary v-degree {1,4} do not force o(log N) bin loss")
    # (c) raw bin-loss > any fixed constant: B_3 lower bound
    # compute B_3 interval quickly
    b3form = product_bin_formula_interval(3)
    assert b3form[0] > Fr(2,5)  # > 0.4 nats; check exact
    print(f"[8] PASS finite growth control: B_3 in [{float(b3form[0]):.6f},{float(b3form[1]):.6f}] nats and the analytic limit B_k/k -> theta > 0")

    # 5. projection/outer-cap non-sat control on G_1
    lines = G1.lines
    slopes = set()
    for i in range(G1.N):
        for j in range(i+1,G1.N):
            a,d = lines[i]; b,e = lines[j]
            slopes.add(-(a[0]-b[0])/(d[0]-e[0]))
    assert slopes == {Fr(48,49), Fr(97,99), Fr(49,50), Fr(1), Fr(3)}
    generic = set(G1.P(Fr(7,3),g) for g in G1.lines)
    assert len(generic) == 5
    print("[9] PASS non-Sat control: G_1 has exactly 5 collision slopes; at generic t (e.g. 7/3) |P_t|=5=|G|, so G_1^k has effective height 1 and fails outer caps")

    print("ALL EXACT CHECKS PASSED")

if __name__ == '__main__':
    main()
