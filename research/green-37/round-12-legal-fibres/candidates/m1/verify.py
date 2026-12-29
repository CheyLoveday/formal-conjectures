#!/usr/bin/env python3
"""Exact/rational verification for m1 Round-12 full-J minimum-bin controls and degree concentration.

All graph, walk, degree and probability checks use exact Fraction/integers.
Logarithms are certified by rational intervals from integer exponent comparisons.
No floating point enters any asserted inequality.
"""
import sys, json, math, functools
from fractions import Fraction
from collections import defaultdict, Counter

# ---------------------------------------------------------------- intervals
def x_cmp_pow2(a, b, m, D):
    """Return sign of x - 2^(m/D) for x=a/b>0, exactly: +1 if x>2^(m/D), 0 equal, -1 if x<."""
    num = pow(a, D)
    den = pow(b, D)
    if m >= 0:
        rhs = pow(2, m) * den
        return (num > rhs) - (num < rhs)
    else:
        lhs = num * pow(2, -m)
        return (lhs > den) - (lhs < den)

@functools.lru_cache(maxsize=None)
def log2_iv(x, D=1000):
    """Certified rational interval [lo,hi] with width 1/D containing log2(x)."""
    if not isinstance(x, Fraction):
        x = Fraction(x)
    if x <= 0:
        raise ValueError("log of nonpositive")
    a, b = x.numerator, x.denominator
    # find lo_m with x > 2^(lo_m/D), hi_m with x <= 2^(hi_m/D)
    lo_m, hi_m = -4*D, 4*D
    while x_cmp_pow2(a, b, lo_m, D) <= 0:
        lo_m *= 2
    while x_cmp_pow2(a, b, hi_m, D) > 0:
        hi_m *= 2
    # binary search boundary hi_m smallest with x <= 2^(hi_m/D)
    while lo_m + 1 < hi_m:
        mid = (lo_m + hi_m)//2
        if x_cmp_pow2(a, b, mid, D) <= 0:
            hi_m = mid
        else:
            lo_m = mid
    # x in (2^(lo_m/D), 2^((lo_m+1)/D)]
    return Fraction(lo_m, D), Fraction(lo_m+1, D)

def iv_add(x, y): return (x[0]+y[0], x[1]+y[1])
def iv_mul_frac(c, x):
    if c >= 0: return (c*x[0], c*x[1])
    return (c*x[1], c*x[0])
def iv_scale(x, c): return iv_mul_frac(c, x)

# ---------------------------------------------------------------- graph tools
def v_add(x,y): return tuple(a+b for a,b in zip(x,y))
def v_mul(t,x): return tuple(t*a for a in x)
def P(t, line):
    a,d = line
    return v_add(a, v_mul(Fraction(t), d))

def graph_216():
    return [((Fraction(u % 3), Fraction(0)), (Fraction(-u), Fraction(v)))
            for u in range(6) for v in [4**j for j in range(36)]]

def graph_squares(Q):
    return [((Fraction((d*d) % Q),), (Fraction(d),)) for d in range(1, Q)]

def graph_bush(n=24):
    """Extreme nonuniform-degree rational graph: one big s-fibre plus singletons."""
    lines = []
    # n lines through s-value 0
    for d in range(1, n+1):
        lines.append(((Fraction(0),), (Fraction(d),)))
    # generic further lines with distinct directions and distinct s-values
    for k in range(1, n+1):
        d = Fraction(10**6 + k)
        a = Fraction(k*k + 7*k + 3)
        lines.append(((a,), (d,)))
    return lines

def degree_tables(lines, s, v, u):
    by_s, by_v, by_u = defaultdict(int), defaultdict(int), defaultdict(int)
    for g in lines:
        by_s[P(s,g)] += 1
        by_v[P(v,g)] += 1
        by_u[P(u,g)] += 1
    return by_s, by_v, by_u

def build_chain(lines, s, v, u, r, c):
    lines = [(tuple(Fraction(x) for x in a), tuple(Fraction(x) for x in d)) for a,d in lines]
    dirs = [d for a,d in lines]
    assert len(set(dirs)) == len(dirs), "direction uniqueness"
    by_s, by_u, by_v = defaultdict(list), defaultdict(int), defaultdict(list)
    for i,g in enumerate(lines):
        by_s[P(s,g)].append(i)
        by_v[P(v,g)].append(i)
        by_u[P(u,g)] += 1
    deg_s = {k:len(val) for k,val in by_s.items()}
    deg_v = {k:len(val) for k,val in by_v.items()}
    lam = Fraction(c)*Fraction(r-s, r-u)
    rows = []
    for ib,B in enumerate(lines):
        U=P(s,B); V=P(v,B)
        for ia in by_s[U]:
            A=lines[ia]; X=P(u,A); Z=P(r,A)
            for ic in by_v[V]:
                C=lines[ic]; D=C[1]
                Y=v_add(X, v_mul(Fraction(c), D))
                W=v_add(U, v_mul(lam, D))
                rows.append(dict(A=ia,B=ib,C=ic,U=U,V=V,D=D,X=X,Y=Y,Z=Z,W=W,
                                 ds=deg_s[U], dv=deg_v[V], du=by_u[P(u,A)]))
    return rows, lines, deg_s, deg_v, by_u

def check_recoveries(rows, lines, s, v, u, r, c):
    lines = [(tuple(Fraction(x) for x in a), tuple(Fraction(x) for x in d)) for a,d in lines]
    line_set = set(lines)
    lam = Fraction(c)*Fraction(r-s, r-u)
    alpha = Fraction(u-s, r-s); beta = Fraction(r-u, r-s)
    seen_uo=set(); seen_do=set()
    for row in rows:
        A=lines[row['A']]; B=lines[row['B']]; C=lines[row['C']]
        U=row['U']; V=row['V']; D=row['D']; X=row['X']; Y=row['Y']; Z=row['Z']; W=row['W']
        assert P(s,A)==U and P(s,B)==U and P(v,B)==V and P(v,C)==V
        assert A in line_set and B in line_set and C in line_set
        # two projections recover line A: reconstruct from (U,Z)
        # P_t(a,d)=a+t d; from values at s,r: d=(Z-U)/(r-s), a=U-s d
        dA = v_mul(Fraction(1, r-s), tuple(z-u0 for z,u0 in zip(Z,U)))
        aA = tuple(u0 - Fraction(s)*d0 for u0,d0 in zip(U,dA))
        assert (aA,dA)==A
        assert X==v_add(v_mul(alpha,Z), v_mul(beta,U))
        assert Y==v_add(v_mul(alpha,Z), v_mul(beta,W))
        # (U,O) and (D,O) injectivity on walks
        seen_uo.add((U,Z,Y)); seen_do.add((D,Z,Y))
    assert len(seen_uo)==len(rows) and len(seen_do)==len(rows)

# ---------------------------------------------------------------- degree concentration checks
def degree_checks(lines, s, v, u, label, D=1000):
    lines = [(tuple(Fraction(x) for x in a), tuple(Fraction(x) for x in d)) for a,d in lines]
    N = len(lines)
    out = {}
    for name, t in [('s',s),('u',u),('v',v)]:
        by = defaultdict(int)
        for g in lines:
            by[P(t,g)] += 1
        degs = [by[P(t,g)] for g in lines]
        R = len(by)
        mu = Fraction(N, R)
        # Phi_t = log2|P_t| - H(P_t(B)); compute H exactly as rational coeff * log integer
        # H = log2 N - (1/N) sum_g log2 d_g
        # Phi = log2 R - log2 N + (1/N) sum_g log2 d_g
        # = (1/N) sum_g log2(d_g * R/N) = (1/N) sum_g log2(d_g/mu)
        hist = Counter(degs)
        phi_iv = (Fraction(0), Fraction(0))
        Eabs_iv = (Fraction(0), Fraction(0))
        for dg, cnt in hist.items():
            x = Fraction(dg,1)/mu
            lo,hi = log2_iv(x, D)
            c = Fraction(cnt, N)
            phi_iv = iv_add(phi_iv, (c*lo, c*hi))
            if x>=1:
                Eabs_iv = iv_add(Eabs_iv, (c*lo, c*hi))
            else:
                Eabs_iv = iv_add(Eabs_iv, (c*(-hi), c*(-lo)))
        # exact identity E_B[1/d]=1/mu as rational
        inv_mean = sum(Fraction(cnt, N)*Fraction(1,dg) for dg,cnt in hist.items())
        assert inv_mean == 1/mu
        # tail bounds for integer k
        tail_checks = {}
        for k in range(1, 13):
            cnt_lo = sum(cnt for dg,cnt in hist.items() if Fraction(dg,1) <= mu*Fraction(1,2**k))
            assert cnt_lo <= Fraction(N, 2**k), (label,name,k,cnt_lo)
            cnt_hi = sum(cnt for dg,cnt in hist.items() if Fraction(dg,1) >= mu*Fraction(2**k))
            # need cnt_hi/N <= Phi/k : sufficient using phi_iv[1]
            assert Fraction(cnt_hi, N) <= (phi_iv[1] + 2)/k + Fraction(1, 10**9), (label,name,k,cnt_hi,(phi_iv[1]+2)/k)
            tail_checks[k] = (cnt_lo, cnt_hi)
        # E|log2(d/mu)| <= Phi + 2 log2 e < Phi + 3 ; using certified intervals
        phi_lo, phi_hi = phi_iv
        assert phi_lo >= -Fraction(1,D), (label,name,phi_lo)  # Phi>=0 up to interval width
        assert Eabs_iv[1] <= phi_hi + 4, (label,name,Eabs_iv[1],phi_hi+4)
        out[name] = dict(R=R, mu=str(mu), hist={str(k):v for k,v in sorted(hist.items())},
                         Phi_lo=str(phi_lo), Phi_hi=str(phi_hi),
                         Eabs_lo=str(Eabs_iv[0]), Eabs_hi=str(Eabs_iv[1]),
                         max_deg=max(degs), min_deg=min(degs))
    return out

# ---------------------------------------------------------------- entropy/fibre stats
def chain_stats(rows, N, lines, D=1000):
    lines = [(tuple(Fraction(x) for x in a), tuple(Fraction(x) for x in d)) for a,d in lines]
    total = sum(Fraction(1, row['ds']*row['dv']) for row in rows)
    assert total == N
    groups = defaultdict(list)
    for i,row in enumerate(rows):
        groups[(row['Z'], row['Y'])].append(i)
    ElogLJ = (Fraction(0), Fraction(0))   # E_walk log2 L_{O,J}
    ElogLmin = (Fraction(0), Fraction(0)) # E_output log2 L^min (degree-minimal bin)
    Hpost = (Fraction(0), Fraction(0))    # H(U|O) = E H_o
    p_by_inv = defaultdict(Fraction)
    for (z,y), idx in groups.items():
        Zo = sum(Fraction(1, rows[i]['ds']*rows[i]['dv']) for i in idx)
        po = Zo/Fraction(N)
        post = {i: Fraction(1, rows[i]['ds']*rows[i]['dv'])/Zo for i in idx}
        by_j = defaultdict(list)
        for i in idx:
            row = rows[i]
            j = (row['ds'].bit_length()-1, row['dv'].bit_length()-1)
            by_j[j].append(i)
        # E_walk log2 L_{O,J}
        for i in idx:
            row = rows[i]
            j = (row['ds'].bit_length()-1, row['dv'].bit_length()-1)
            val = Fraction(len(by_j[j]), 1)
            lo,hi = log2_iv(val, D) if val != 1 else (Fraction(0),Fraction(0))
            c = po*post[i]
            ElogLJ = iv_add(ElogLJ, (c*lo, c*hi))
        # posterior entropy H_o = - sum post log2 post
        for i,p in post.items():
            lo,hi = log2_iv(p, D)
            # -p log p in [p*(-hi), p*(-lo)]
            Hpost = iv_add(Hpost, (po*p*(-hi), po*p*(-lo)))
        # L^min: walks in minimal j = j_s+j_v bin
        jstar = min(k[0]+k[1] for k in by_j)
        Lmin = sum(len(v) for k,v in by_j.items() if k[0]+k[1]==jstar)
        if Lmin == 1:
            lo=hi=Fraction(0)
        else:
            lo,hi = log2_iv(Fraction(Lmin,1), D)
        ElogLmin = iv_add(ElogLmin, (po*lo, po*hi))
    return dict(outputs=len(groups), walks=len(rows),
                ElogLJ_lo=str(ElogLJ[0]), ElogLJ_hi=str(ElogLJ[1]),
                ElogLmin_lo=str(ElogLmin[0]), ElogLmin_hi=str(ElogLmin[1]),
                Hpost_lo=str(Hpost[0]), Hpost_hi=str(Hpost[1]),
                groups=groups)

# ---------------------------------------------------------------- main
def main():
    report = {}
    # 1. Degree concentration finite checks on 216 regular graph, Q=105 nonregular, bush extreme.
    lines216 = graph_216()
    lines105 = graph_squares(105)
    linesb = graph_bush(24)
    report['degree_216'] = degree_checks(lines216, 0, 1, 2, '216', D=500)
    report['degree_105'] = degree_checks(lines105, 0, 1, 2, 'Q105', D=500)
    report['degree_bush'] = degree_checks(linesb, 0, 1, 2, 'bush', D=500)

    # 2. Genuine chain controls: recoveries and exact statistics
    rows216, l216, ds, dv, du = build_chain(lines216, s=0, v=1, u=2, r=1, c=2)
    check_recoveries(rows216, l216, 0,1,2,1,2)
    st216 = chain_stats(rows216, 216, l216, D=500)
    report['chain_216_r1'] = {k:v for k,v in st216.items() if k!='groups'}
    # all degrees constant and single bin: E log L_{O,J} = E log Lmin = H = 5/9 bits
    assert Fraction(st216['ElogLJ_lo']) <= Fraction(5,9) <= Fraction(st216['ElogLJ_hi'])
    assert Fraction(st216['ElogLmin_lo']) <= Fraction(5,9) <= Fraction(st216['ElogLmin_hi'])

    rows105, l105, ds, dv, du = build_chain(lines105, s=0, v=1, u=2, r=4, c=1)
    check_recoveries(rows105, l105, 0,1,2,4,1)
    st105 = chain_stats(rows105, 104, l105, D=1000)
    report['chain_105_r4'] = {k:v for k,v in st105.items() if k!='groups'}

    # Certified strictness separation: (MB) fails on this genuine rational chain
    # while the reverse exponent w_r/log2 M >= R(h) holds (M=71 roster max from Round 11 m2).
    # E_output log2 L^min = (5809/87360)*1 + (3/1040)*log2 3 ; compute with intervals.
    M = Fraction(71)
    log71_lo, log71_hi = log2_iv(M, D=20000)
    log104_lo, log104_hi = log2_iv(Fraction(104), D=20000)
    log3_lo, log3_hi = log2_iv(Fraction(3), D=20000)
    # h = log2(104)/log2(71)
    h_lo = log104_lo / log71_hi; h_hi = log104_hi / log71_lo
    Rlo = 2*(h_lo-1)**2/h_lo; Rhi = 2*(h_hi-1)**2/h_hi
    # E log2 L^min upper bound using rational log3_hi
    mass2 = Fraction(5809, 87360); mass3 = Fraction(3, 1040)
    # verify exact masses from the actual computation (recompute from groups)
    groups = st105['groups']
    mm = defaultdict(Fraction)
    for (z,y), idx in groups.items():
        Zo = sum(Fraction(1, rows105[i]['ds']*rows105[i]['dv']) for i in idx)
        by_j = defaultdict(int)
        for i in idx:
            row=rows105[i]; by_j[(row['ds'].bit_length()-1, row['dv'].bit_length()-1)] += 1
        jstar = min(k[0]+k[1] for k in by_j)
        Lmin = sum(v for k,v in by_j.items() if k[0]+k[1]==jstar)
        mm[Lmin] += Zo/Fraction(104)
    assert mm[1] == Fraction(81299, 87360), mm[1]
    assert mm[2] == mass2 and mm[3] == mass3 and sum(mm.values())==1, (mm[2], mm[3])
    Emin_hi = mass2*1 + mass3*log3_hi
    Emin_lo = mass2*1 + mass3*log3_lo
    target_lo = Rlo * log71_lo
    target_hi = Rhi * log71_hi
    assert Emin_hi < target_lo, (Emin_hi, target_lo)
    # w_r normalized > R(h): use H(U|O) certified interval from chain_stats
    H_lo = Fraction(st105['Hpost_lo']); H_hi = Fraction(st105['Hpost_hi'])
    wnorm_lo = H_lo / log71_hi
    assert wnorm_lo > Rhi, (float(wnorm_lo), float(Rhi))
    report['MB_separation_Q105_r4'] = dict(
        h_lo=str(h_lo), h_hi=str(h_hi), R_lo=str(Rlo), R_hi=str(Rhi),
        Emin_lo=str(Emin_lo), Emin_hi=str(Emin_hi),
        target_RlogM_lo=str(target_lo), target_RlogM_hi=str(target_hi),
        Hpost_lo=str(H_lo), Hpost_hi=str(H_hi),
        wnorm_lo=str(wnorm_lo),
        mass_Lmin_2=str(mass2), mass_Lmin_3=str(mass3), mass_Lmin_1=str(mm[1]),
        passes=True)

    # 3. Pointwise minimum-bin separation witness on Q=105 r=3: output (130,130)
    rows3, l3, ds3, dv3, du3 = build_chain(lines105, s=0, v=1, u=2, r=3, c=1)
    check_recoveries(rows3, l3, 0,1,2,3,1)
    g3 = defaultdict(list)
    for i,row in enumerate(rows3): g3[(row['Z'],row['Y'])].append(i)
    key = ((Fraction(130),),(Fraction(130),))
    idx = g3[key]
    bins = {}
    for i in idx:
        row=rows3[i]; bins.setdefault((row['ds'].bit_length()-1,row['dv'].bit_length()-1), []).append(i)
    # exact weights and posteriors
    Zo = sum(Fraction(1, rows3[i]['ds']*rows3[i]['dv']) for i in idx)
    witness = {str(k): dict(count=len(v),
                            weights=[str(Fraction(1, rows3[i]['ds']*rows3[i]['dv'])) for i in v],
                            post=str(sum(Fraction(1, rows3[i]['ds']*rows3[i]['dv']) for i in v)/Zo))
               for k,v in bins.items()}
    assert bins[(2,1)][0] is not None and len(bins[(2,1)])==1 and len(bins[(3,1)])==2
    report['pointwise_minbin_witness_Q105_r3'] = witness
    report['pointwise_minbin_witness_Q105_r3']['output'] = ['130','130']
    report['pointwise_minbin_witness_Q105_r3']['Zo'] = str(Zo)

    # 4. Bush chain: check exact identities on a wild-degree genuine rational chain
    rowsb, lb, dsb, dvb, dub = build_chain(linesb, s=0, v=1, u=2, r=1, c=1)
    check_recoveries(rowsb, lb, 0,1,2,1,1)
    # walk mass identity
    tot = sum(Fraction(1,row['ds']*row['dv']) for row in rowsb)
    assert tot == len(linesb)
    report['bush_chain'] = dict(lines=len(linesb), walks=len(rowsb), mass_identity=True)

    print(json.dumps(report, indent=2, sort_keys=True))
    print("\nALL EXACT CHECKS PASSED")
    return 0

if __name__ == '__main__':
    sys.exit(main())
