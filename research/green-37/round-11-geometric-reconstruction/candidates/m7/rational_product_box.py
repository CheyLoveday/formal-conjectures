#!/usr/bin/env python3
"""
Exact rational product-box line graph: structural and entropy checks.

Line graph: V = prod_i {1,...,L_i} with P = diag(0,-1,-2) (or diag lam),
g_v = (a=P v, d=v).  Projection P_t(g_v) = (P+tI)v.
Genuine chain with s=0,u=2,v=1,r=1,c=1:
  B uniform on G; A uniform in P_s-fiber of B; C uniform in P_v-fiber of B.
All check walk variables are built directly from the line definitions.
"""
from collections import Counter, defaultdict
from fractions import Fraction
import sys, math
try:
    import mpmath as mp
    mp.mp.dps = 50
    LOG = lambda x: mp.log(mp.mpf(x))
    FLOAT = lambda x: float(x)
except Exception:
    mp = None
    LOG = math.log
    FLOAT = float

s_slope, u_slope, v_slope, r_slope, c_coeff = 0, 2, 1, 1, 1

def P_diag(v):
    # P=diag(0,-1,-2)
    return (0, -v[1], -2*v[2])

def add(x, y):
    return tuple(a+b for a, b in zip(x, y))

def sub(x, y):
    return tuple(a-b for a, b in zip(x, y))

def smul(q, x):
    # q exact int/Fraction
    return tuple(q*a for a in x)

def Pt(t, v):
    # base + t*direction for line g_v=(P v, v)
    return add(P_diag(v), smul(t, v))

def ent_from_counts(counts, total):
    # counts: Counter value->integer count; probability count/total
    h = mp.mpf(0) if mp else 0.0
    for cnt in counts.values():
        p = mp.mpf(cnt)/mp.mpf(total) if mp else cnt/total
        if p > 0:
            h -= p * LOG(p)
    return h

def entropy_of(vals):
    return ent_from_counts(Counter(vals), len(vals))

def pair_entropy(xs, ys):
    return entropy_of(list(zip(xs, ys)))

def analyze(L0, L1, L2, exhaustive_recoveries=True, label=""):
    print(f"=== {label} box sizes ({L0},{L1},{L2}) ===")
    # Build G as list of line parameters v (the line is (P v, v))
    G = [(a, b, c) for a in range(1, L0+1)
                     for b in range(1, L1+1)
                     for c in range(1, L2+1)]
    ng = len(G)
    print("lines |G| =", ng)
    # direction uniqueness: d=v -> line
    assert len({v for v in G}) == ng
    # projection support sizes
    for t in [0,1,2,3,4,5,-1]:
        S = {Pt(t, v) for v in G}
        print(f"  |P_{t}(G)| = {len(S)}")
    # fibers of P_s and P_v
    by_s, by_v = defaultdict(list), defaultdict(list)
    for v in G:
        by_s[Pt(s_slope, v)].append(v)
        by_v[Pt(v_slope, v)].append(v)
    fib_s_sizes = Counter(len(x) for x in by_s.values())
    fib_v_sizes = Counter(len(x) for x in by_v.values())
    print("  P_s fiber-size histogram:", dict(fib_s_sizes))
    print("  P_v fiber-size histogram:", dict(fib_v_sizes))
    # lambda_r = c (r-s)/(r-u) = -1
    lam_r = Fraction(c_coeff*(r_slope-s_slope), (r_slope-u_slope))
    lam_3 = Fraction(c_coeff*(3-s_slope), (3-u_slope))
    print("  lambda_r =", lam_r, " lambda_3 =", lam_3)
    # Build genuine chain walks: each B and each A in fiber_s, C in fiber_v
    walks = []
    for b in G:
        for a in by_s[Pt(s_slope, b)]:
            for cc in by_v[Pt(v_slope, b)]:
                walks.append((a, b, cc))
    total = len(walks)
    print("  genuine walks =", total)
    # check all probs uniform? B uniform and fibers constant -> every walk weight 1/total
    # Build variables and check all recoveries on every walk
    U=[]; V=[]; X=[]; D=[]; Z=[]; Y=[]; W=[]
    # second base t=3
    T3=[]; S3=[]
    # also track A-line direction to test recovery (U,Z)->A and (U,D)->B,C
    ok_recoveries = True
    for a, b, cc in walks:
        # projections/definitions
        U_i = Pt(s_slope, b)       # = Pt(s_slope,a)
        V_i = Pt(v_slope, b)
        X_i = Pt(u_slope, a)
        D_i = cc                   # d(C) = v_C = cc
        Z_i = Pt(r_slope, a)
        Y_i = add(X_i, smul(c_coeff, D_i))
        W_i = add(U_i, smul(lam_r, D_i))
        U.append(U_i); V.append(V_i); X.append(X_i); D.append(D_i); Z.append(Z_i); Y.append(Y_i); W.append(W_i)
        T3_i = Pt(3, a)
        S3_i = add(U_i, smul(lam_3, D_i))
        T3.append(T3_i); S3.append(S3_i)
        if exhaustive_recoveries:
            # legal support
            if Pt(s_slope, a) != Pt(s_slope, b): ok_recoveries=False
            if Pt(v_slope, cc) != Pt(v_slope, b): ok_recoveries=False
            # direction uniqueness: D determines line C=(P D, D)
            if P_diag(D_i) != P_diag(cc): ok_recoveries=False
            # (W,Y) -> Z: Y = 2 Z - W
            if Y_i != sub(smul(2, Z_i), W_i): ok_recoveries=False
            if Z_i != tuple(Fraction(y+w,2) for y,w in zip(Y_i, W_i)): ok_recoveries=False
            # (S,Y) -> T at t=3: Y = (2/3) T + (1/3) S => T=(3Y-S)/2
            if smul(3,Y_i) != add(smul(2,T3_i), S3_i): ok_recoveries=False
            if T3_i != tuple(Fraction(3*y - ss, 2) for y,ss in zip(Y_i,S3_i)): ok_recoveries=False
            # (U,Z)-> direction d_A: Z-U = a (line parameter/direction of A)
            if sub(Z_i, U_i) != a: ok_recoveries=False
            # (U,D)-> B: U=P_0(B)=(0,-b1,-2b2), D=cc=(b0,c1,b2). U does not give b0; wait check source map (U,D)
            # Source: U=P_s(A)=P_s(B); D=d(C). To recover B we need V=P_v(C)? But C direction D gives C line (P D,D), so V=P_v(C). Then (U,V) gives B. Check:
            C_line = D_i
            V_from_C = Pt(v_slope, C_line)  # this is P_v(C)=P_v(B)
            if V_from_C != V_i: ok_recoveries=False
            # (U,V) -> B direction d_B = V-U? P_1(B)-P_0(B)=b since s=0,v=1 difference1*b
            if sub(V_i, U_i) != b: ok_recoveries=False
            # (D,O_r) with O=(Z,Y) -> A: X=Y-cD; X=P_u(A), Z=P_r(A); difference Z-X=(r-u)a => a=(Z-X)/(r-u)
            X_rec = sub(Y_i, smul(c_coeff, D_i))
            if X_rec != X_i: ok_recoveries=False
            a_rec = tuple(Fraction(z - x, r_slope-u_slope) for z,x in zip(Z_i,X_rec))
            if a_rec != a: ok_recoveries=False
            # (A,Y)->D: X=P_u(A) from a; D=(Y-X)/c
            X_from_a = Pt(u_slope, a)
            D_rec = tuple(Fraction(y - x, c_coeff) for y,x in zip(Y_i,X_from_a))
            if D_rec != D_i: ok_recoveries=False
    print("  exhaustive recovery checks:", "PASS" if ok_recoveries else "FAIL")
    if exhaustive_recoveries:
        assert ok_recoveries
    # exact entropies by counters
    names = [('U',U),('V',V),('X',X),('D',D),('Z',Z),('Y',Y),('W',W),('T3',T3),('S3',S3)]
    ents = {}
    for name, vals in names:
        cnt = Counter(vals); h = ent_from_counts(cnt, total)
        ents[name] = h
        print(f"  H({name}) = {FLOAT(h):.12f}   support {len(cnt)}")
    HXV = pair_entropy(X,V); HZW = pair_entropy(Z,W); HZY = pair_entropy(Z,Y); HZ3W3 = pair_entropy(T3,S3)
    print(f"  H(X,V) = {FLOAT(HXV):.12f}")
    print(f"  H(Z,W) = {FLOAT(HZW):.12f}")
    print(f"  H(Z,Y) = {FLOAT(HZY):.12f}")
    print(f"  H(T3,S3) = {FLOAT(HZ3W3):.12f}")
    logM = LOG(L0*L1)  # natural; for equal boxes L^2
    h_est = LOG(ng)/logM
    print(f"  h_est = log|G|/logM = {FLOAT(h_est):.12f}")
    print(f"  x_s=H(U)/logM = {FLOAT(ents['U']/logM):.12f}")
    print(f"  x_u=H(X)/logM = {FLOAT(ents['X']/logM):.12f}")
    print(f"  x_v=H(V)/logM = {FLOAT(ents['V']/logM):.12f}")
    qv = HXV/logM
    pred = 2*h_est - ents['U']/logM
    print(f"  q=H(X,V)/logM = {FLOAT(qv):.12f}   predicted 2h-x_s = {FLOAT(pred):.12f}")
    assert abs(qv-pred) < mp.mpf('1e-40') if mp else abs(float(qv-pred))<1e-12
    print(f"  y=H(Y)/logM = {FLOAT(ents['Y']/logM):.12f}")
    print(f"  H(Z,W)/logM = {FLOAT(HZW/logM):.12f}")
    print(f"  H(Z,Y)/logM = {FLOAT(HZY/logM):.12f}")
    print(f"  H(T3,S3)/logM = {FLOAT(HZ3W3/logM):.12f}")
    if L0==L1==L2:
        hval = mp.mpf(3)/2 if mp else 1.5
        cap = hval + (2*hval-2)/hval
        target = cap * logM
        margin = target - HZW
        print(f"  h=3/2 cap = 13/6 = {FLOAT(cap):.12f}; cap*logM - H(Z,W) = {FLOAT(margin):.12f}")
        # reverse w = (Hwalk - H(O))/logM, Hwalk=log(total)
        Hwalk = LOG(total)
        w = (Hwalk - HZY)/logM
        print(f"  Hwalk/logM = {FLOAT(Hwalk/logM):.12f};  w=H(U|O_r)/logM = {FLOAT(w):.12f}; R(3/2)=1/3")
        # off-diagonal D distinct on O fibers: check all walks sharing O have distinct D
        by_o = defaultdict(set)
        for i in range(total):
            # include D in set; if same D occurs twice for same O -> violation
            key=(Z[i],Y[i])
            if D[i] in by_o[key]:
                print("  OFF-DIAG D COLLISION!")
                assert False
            by_o[key].add(D[i])
        print("  off-diagonal D!=D' on O_r fibers: PASS")
        print("  output fiber size histogram:", dict(Counter(len(v) for v in by_o.values())))
    print()

# unequal small boxes: verify exact entropy formulas
analyze(2,3,4, exhaustive_recoveries=True, label="weighted")
analyze(3,4,5, exhaustive_recoveries=True, label="weighted")
# equal boxes L=3,5,7,11
for L in [3,5,7,9,11]:
    analyze(L,L,L, exhaustive_recoveries=True, label=f"equal L={L}")
print("ALL CHECKS DONE")
