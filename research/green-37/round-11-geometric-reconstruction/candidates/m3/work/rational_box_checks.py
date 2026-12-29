#!/usr/bin/env python3
"""
Exact checks for the rational/integer box lift of the Round-10 m2 nonlinear
saturated-chain family.

Family over Q (same formulas as m2 over F_p, with 2 invertible):
  parameters (l,m,n,a,b)
  P_0 = (0,0,l,m,n)
  d   = (a,b,-l/2 + a*m + b*n, -m, -n)
  P_t = P_0 + t*d
We restrict parameters to a box: l in [0,H], m,n,a,b in [0,L].

All projections are hashed exactly through the integer vector
  2*q*P_t = 2*q*P_0 + 2*p*d   for t = p/q in lowest terms, q>0.
"""
import sys, math, json
from fractions import Fraction
from collections import defaultdict

def fmt(x, nd=10):
    return f"{x:.{nd}f}"

def box_lines(L, H):
    """Return list of parameter tuples and their exact line data."""
    lines = []
    for l in range(H+1):
        for m in range(L+1):
            for n in range(L+1):
                for a in range(L+1):
                    for b in range(L+1):
                        lines.append((l,m,n,a,b))
    return lines

def P0_int(l,m,n,a,b):
    return (0,0,2*l,2*m,2*n)  # 2*P_0

def d2_int(l,m,n,a,b):
    # 2*d
    return (2*a, 2*b, -l + 2*a*m + 2*b*n, -2*m, -2*n)

def Pt_key(l,m,n,a,b,p,q):
    # 2*q*P_t = q*(2P_0) + p*(2d)
    p0 = P0_int(l,m,n,a,b)
    dd = d2_int(l,m,n,a,b)
    return tuple(q*p0[i] + p*dd[i] for i in range(5))

def projection_stats(lines, slopes):
    """Exact |P_t(G)| for each rational slope t=(p,q) reduced."""
    out = {}
    for p,q in slopes:
        s = set()
        for L in lines:
            s.add(Pt_key(*L,p,q))
        out[(p,q)] = len(s)
    return out

def entropy_from_weights(weights):
    """weights: dict key -> positive float total probability."""
    tot = 0.0
    for w in weights.values():
        tot += w
    assert abs(tot-1.0) < 1e-9, tot
    h = 0.0
    for w in weights.values():
        if w > 0:
            h -= w*math.log(w, 2)
    return h

def analyze_box(L, H, verbose=True):
    lines = box_lines(L, H)
    N = len(lines)
    idx = {line:i for i,line in enumerate(lines)}
    # direction uniqueness
    dirs = {}
    for Lp in lines:
        d2 = d2_int(*Lp)
        if d2 in dirs:
            raise AssertionError("direction not unique")
        dirs[d2] = Lp
    # special slopes and generic slopes around them
    slopes = [(0,1),(1,1),(2,1),(-1,1),(3,1),(1,2),(3,2),(-1,2),(2,3),(5,2),(1,3)]
    stats = projection_stats(lines, slopes)
    if verbose:
        print(f"BOX L={L} H={H}: N=|G|={N}, max|P_0|..., dirs unique OK")
        for (p,q) in slopes:
            print(f"  |P_{{{p}/{q}}}| = {stats[(p,q)]}")
    return lines, N, stats

def chain_analysis(L, H):
    """Enumerate the genuine sampled chain for s=0, v=1, u=1, r=2, c=1.
    Returns exact cardinalities and entropies (base-2 floats) plus rational
    probability denominators for independent verification."""
    lines = box_lines(L, H)
    N = len(lines)
    # group lines by P_0 value (exact; P_0=(0,0,l,m,n))
    fib0 = defaultdict(list)
    for i,(l,m,n,a,b) in enumerate(lines):
        fib0[(l,m,n)].append(i)
    # group by P_1 value: P_1=(a,b,l/2+a m+b n,0,0); use exact 2*P_1 key = (2a,2b,l+2am+2bn)
    fib1 = defaultdict(list)
    for i,Lp in enumerate(lines):
        l,m,n,a,b = Lp
        key = (2*a, 2*b, l + 2*a*m + 2*b*n, 0, 0)
        fib1[key].append(i)
    # sanity: every P_0 fiber size (L+1)^2; P_1 fiber sizes vary
    for k,v in fib0.items():
        assert len(v)==(L+1)**2
    deg1 = {i: len(fib1[(2*Lp[3],2*Lp[4],Lp[0]+2*Lp[3]*Lp[1]+2*Lp[4]*Lp[2],0,0)])
            for i,Lp in enumerate(lines)}

    # Walk enumeration: B index i, A in fib0[P_0(B)], C in fib1[P_1(B)].
    # Probability of a walk = 1/N * 1/|fib0| * 1/deg1[B].
    # Accumulate marginal/joint distributions needed.
    # Keys:
    #  U = P_0(B) (tuple (l,m,n))
    #  Z = P_2(A) = (2aA,2bA,2(aA mA+bA nA),-mA,-nA) determine exact key 2*P_2? use scaled:
    #      P_2 = (2a,2b,2(am+bn),-m,-n).  key = (2a,2b,2(am+bn),-m,-n) exact ints.
    #  X = P_1(A) = (aA,bA,lA/2+aA mA+bA nA,0,0); key half-int: 2*X=(2aA,2bA,lA+2aA mA+2bA nA)
    #  D = direction of C: d2(C) (2*d exact)
    #  V = P_1(C), same as P_1(B): key of B's P_1
    #  Y = X + c*D (c=1) with 2*Y = 2X + 2D
    #  W = U + lam*D, lam=2 for r=2: 2W = 2U + 2*lam*D = 2U + 4D = 2U + 2*d2(C)
    #  O = (Z,Y)
    # Build weights dictionaries.

    w_ABC = 1.0/(N*(L+1)**2)
    total_prob = 0.0
    dist_U = defaultdict(float)
    dist_Z = defaultdict(float)   # P_2(A)
    dist_X = defaultdict(float)   # P_1(A)
    dist_V = defaultdict(float)   # P_1(B)
    dist_D = defaultdict(float)
    dist_XV = defaultdict(float)
    dist_ZW = defaultdict(float)
    dist_Y = defaultdict(float)
    dist_W = defaultdict(float)
    dist_Z = defaultdict(float)
    dist_Kjoint = defaultdict(float)  # (Z,W)
    dist_UO = defaultdict(float)      # (U,O) = walk recovery
    dist_O = defaultdict(float)
    dist_OY = defaultdict(float)
    dist_UO = defaultdict(float)

    for i,B in enumerate(lines):
        l,m,n,a,b = B
        Ukey = (l,m,n)
        Vkey = (2*a,2*b,l+2*a*m+2*b*n,0,0)
        degB = deg1[i]
        A_list = fib0[Ukey]
        C_list = fib1[Vkey]
        # base probability of (B)
        pB = 1.0/N
        pA = 1.0/len(A_list)
        pC = 1.0/len(C_list)
        # B marginals
        dist_U[Ukey]+=pB
        dist_V[Vkey]+=pB
        for ia in A_list:
            lA,mA,nA,aA,bA = lines[ia]
            Xkey = (2*aA,2*bA,lA+2*aA*mA+2*bA*nA,0,0)   # 2*P_1(A)
            # Z=P_2(A)
            Zkey = (2*aA,2*bA,2*(aA*mA+bA*nA),-mA,-nA)
            pAB = pB*pA
            dist_X[Xkey]+=pAB
            dist_Z[Zkey]+=pAB
            for ic in C_list:
                lC,mC,nC,aC,bC = lines[ic]
                Dkey = (2*aC,2*bC,-lC+2*aC*mC+2*bC*nC,-2*mC,-2*nC)  # 2*d(C)
                pwalk = pAB*pC
                total_prob += pwalk
                dist_D[Dkey]+=pwalk
                # Y = X + D ; 2Y = 2X + 2D?  X key is 2X, D key is 2D -> 2Y=2X+2D
                Ykey = tuple(Xkey[j]+Dkey[j] for j in range(5))
                # W = U + 2D ; Ukey is U (P_0 vector (0,0,l,m,n)) -> 2U=(0,0,2l,2m,2n); 2W = 2U + 4D = (0,0,2l,2m,2n)+ 2*Dkey
                U2 = (0,0,2*l,2*m,2*n)
                Wkey = tuple(U2[j]+2*Dkey[j] for j in range(5))
                dist_XV[(Xkey,Vkey)]+=pwalk
                dist_Y[Ykey]+=pwalk
                dist_W[Wkey]+=pwalk
                dist_ZW[(Zkey,Wkey)]+=pwalk
                Okey=(Zkey,Ykey)
                dist_O[Okey]+=pwalk
                dist_UO[(Ukey,Okey)]+=pwalk
                dist_OY[(Okey,Ykey)]+=pwalk
    assert abs(total_prob-1.0)<1e-7, total_prob
    E = {}
    E['H_ABC']=entropy_from_weights({0:1.0})  # placeholder
    # H(ABC): entropy of walk = N*(L+1)^2*distribution? compute directly
    # P(walk)=1/(N*(L+1)^2*deg1[B]); we can compute from distribution of deg1
    # E[log deg1(B)] under B uniform:
    avg_log_deg = sum(math.log2(deg1[i]) for i in range(N))/N
    E['H_ABC'] = math.log2(N) + math.log2((L+1)**2) + avg_log_deg
    E['H_U']=entropy_from_weights(dist_U)
    E['H_V']=entropy_from_weights(dist_V)
    E['H_X']=entropy_from_weights(dist_X)
    E['H_Z']=entropy_from_weights(dist_Z)
    E['H_D']=entropy_from_weights(dist_D)
    E['H_XV']=entropy_from_weights(dist_XV)
    E['H_Y']=entropy_from_weights(dist_Y)
    E['H_W']=entropy_from_weights(dist_W)
    E['H_ZW']=entropy_from_weights(dist_ZW)
    E['H_O']=entropy_from_weights(dist_O)
    E['H_UO']=entropy_from_weights(dist_UO)
    E['H_U_given_O']=E['H_U']+E['H_O']-E['H_UO']
    E['K_ZW']=E['H_Z']+E['H_W']-E['H_ZW']
    E['I_ZU']=E['H_Z']+E['H_U']-entropy_from_weights(defaultdict(float)) if False else 0.0
    # cardinalities
    card = {k:len(v) for k,v in [('U',dist_U),('V',dist_V),('X',dist_X),('Z',dist_Z),('D',dist_D),('XV',dist_XV),('Y',dist_Y),('W',dist_W),('ZW',dist_ZW),('O',dist_O)]}
    # log2 M normalization: define log M = log2 N? For Davis, M is scale. Here compare multiple choices.
    # report raw entropies and normalized by log2 N and by (1/3)log2 N (F_p L=p convention M=p^3)
    return E, card, deg1

if __name__ == '__main__':
    print("=== Projection cardinalities: raw rational box and balanced box ===")
    for (L,H) in [(2,2),(3,3),(2,4),(3,9),(4,16)]:
        lines,N,stats = analyze_box(L,H,verbose=False)
        M012=max(stats[(0,1)],stats[(1,1)],stats[(2,1)])
        print(f"L={L} H={H} N={N} |P0|={stats[(0,1)]} |P1|={stats[(1,1)]} |P2|={stats[(2,1)]} "
              f"|P_{-1}|={stats[(-1,1)]} |P_3|={stats[(3,1)]} |P_{{1/2}}|={stats[(1,2)]} M012={M012}")
    print()
    print("=== Genuine sampled-chain entropy diagnostics (s=0,v=1,u=1,r=2,c=1) ===")
    print("    (floating diagnostics; exact law/cardinalities checked; M012=max_{i=0,1,2}|P_i|)")
    for (L,H) in [(2,2),(3,3),(2,4),(3,9),(4,16)]:
        E,card,deg1 = chain_analysis(L,H)
        N=(H+1)*(L+1)**4
        stats=projection_stats(box_lines(L,H),[(0,1),(1,1),(2,1)])
        M012=max(stats[(0,1)],stats[(1,1)],stats[(2,1)])
        lm=math.log2(M012); ln=math.log2(N)
        h=ln/lm
        target=h+(2*h-2)/h
        print(f"L={L} H={H}: N={N} M012={M012} logN/logM={h:.6f}")
        print(f"   x0={math.log2(stats[(0,1)])/lm:.6f} x1={math.log2(stats[(1,1)])/lm:.6f} x2={math.log2(stats[(2,1)])/lm:.6f}")
        print(f"   q=H(X,V)/logM={E['H_XV']/lm:.6f}  y=H(Y)/logM={E['H_Y']/lm:.6f} (h={h:.6f})")
        print(f"   H(Z,W)/logM={E['H_ZW']/lm:.6f} (target h+(2h-2)/h={target:.6f})  w=H(U|O)/logM={E['H_U_given_O']/lm:.6f}")
        print(f"   K=I(Z;W)/logM={E['K_ZW']/lm:.6f}  H(ABC)/logM={E['H_ABC']/lm:.6f}  (3h-2={3*h-2:.6f})")
        print(f"   exact identity checks: H(ABC)=H(U,O) diff={E['H_ABC']-E['H_UO']:.2e}; H(Z,W)=H(O) diff={E['H_ZW']-E['H_O']:.2e}")
        print(f"   supports: U={card['U']} V={card['V']} X={card['X']} Z={card['Z']} D={card['D']} XV={card['XV']} Y={card['Y']} W={card['W']} ZW={card['ZW']} O={card['O']}")
