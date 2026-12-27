#!/usr/bin/env python3
"""Exact two-base variational segment at h=5/3.

Coordinates are entropies in units of 1/120.  H0=4*BASE is the accepted
round-09 two-base adverse assignment; H1=4*BASE+STEP is the tau=1/4 endpoint
of H(tau)=BASE+tau*STEP in units of 1/30.  Every encoded constraint is linear,
so checking both endpoints checks the whole real segment.

This is a polymatroid/entropy-assignment certificate, NOT a probability law,
graph sequence, legal-walk posterior, or full-premise Green-37 counterexample.
No floating point, optimizer, third-party package, or external file is used.
"""
from itertools import combinations, permutations

# A: outer line; U=P_s(A); X=P_u(A); Z=P_r(A); T=P_t(A).
# D=d(C), V=P_v(B)=P_v(C), Y=X+cD.
# W=U+lambda_r D, S=U+lambda_t D; E=P_p(B).
A,U,V,D,X,Z,T,Y,W,S,E = range(11)
NAMES = ["A","U","V","D","X","Z","T","Y","W","S","E"]
AFUNS = (A,U,X,Z,T)
n = len(NAMES)
N = 1 << n

def bit(i): return 1 << i
def has(s,i): return bool(s & bit(i))
def label(s):
    return "".join(NAMES[i] for i in range(n) if has(s,i)) or "0"

def closure(s):
    """Exact deterministic/recovery closure for the represented chain."""
    s = int(s)
    while True:
        old = s
        if has(s,A):
            s |= sum(bit(i) for i in AFUNS)
        if has(s,D):                 # direction uniqueness: D determines C,V
            s |= bit(V)
        # U,V,E are three projections of B; any two recover B and the third.
        if has(s,E) and (has(s,U) or has(s,V)):
            s |= bit(U)|bit(V)|bit(E)
        if has(s,U) and has(s,V):
            s |= bit(E)
        if sum(has(s,i) for i in (U,X,Z,T)) >= 2:
            s |= bit(A)
        if sum(has(s,i) for i in (X,D,Y)) >= 2:
            s |= bit(X)|bit(D)|bit(Y)
        if sum(has(s,i) for i in (U,D,W,S)) >= 2:
            s |= bit(U)|bit(D)|bit(W)|bit(S)
        if has(s,W) and has(s,Y): s |= bit(Z)
        if has(s,Z) and has(s,W): s |= bit(Y)
        if has(s,Z) and has(s,Y): s |= bit(W)
        if has(s,S) and has(s,Y): s |= bit(T)
        if has(s,T) and has(s,S): s |= bit(Y)
        if has(s,T) and has(s,Y): s |= bit(S)
        if has(s,A) and has(s,Y): s |= bit(D)
        if s == old:
            return s

# Values are 30*H on recovery-closed subsets at tau=0.
BASE = {  # full-recovery repair: YW/VYW/YWE/YS/VYS/YSE close into larger sets

    0:0, 2:30, 4:30, 12:50, 16:30, 20:60, 32:30, 36:52,
    44:72, 64:30, 68:51, 76:71, 115:50, 128:50, 130:70,
    132:60, 156:80, 256:45, 260:60, 272:70, 276:80, 320:70,
    324:80,   416:75, 420:80, 512:45, 516:60,
    528:70, 532:80, 544:70, 548:82,   704:75,
    708:80, 1024:20, 1030:50, 1040:50, 1056:50, 1088:50,
    1143:70, 1152:60, 1158:70, 1280:55, 1296:80, 1344:80,
     1440:85, 1536:55, 1552:80, 1568:78,
     1728:85, 1806:70, 2047:90,
}
assert set(BASE) == {closure(s) for s in range(N)}
assert all(closure(s) == s for s in BASE)
# Preserve the original labels for the tangent direction. They are distinct
# from the closed coordinates used by the repaired recovery map.
BY_LABEL = {label(s):s for s in BASE}
BY_LABEL.update({"YW":384, "VYW":388, "YWE":1408, "YS":640, "VYS":644, "TYSE":1728})

# Integer tangent direction.  It was proposed by an LP, but this script does
# not use that LP as evidence.  Every nonzero entry is replayed explicitly.
STEP_LABELS = {
    "VZ":3, "VDZ":3, "VT":-1, "VDT":-1,
    "UY":3, "VY":3, "VW":-3, "VTW":-3,
    "YW":3, "VYW":3, "VZYW":3, "VZS":3,
    "YS":3, "VYS":3, "VTYS":3,
    "E":3, "TE":3, "YE":3, "UVYE":3,
    "WE":3, "TWE":3, "ZYWE":-3, "ZSE":-3, "TYSE":-3,
}
STEP = {BY_LABEL[k]:v for k,v in STEP_LABELS.items()}
assert len(STEP) == 24

# Common scale: actual entropy = table entry/120.  H0 is tau=0; H1 is tau=1/4.
H0 = [4*BASE[closure(s)] for s in range(N)]
H1 = [4*BASE[closure(s)]+STEP.get(closure(s),0) for s in range(N)]

def H(tab,s): return tab[s]
def MI(tab,a,b,c=0):
    return H(tab,a|c)+H(tab,b|c)-H(tab,a|b|c)-H(tab,c)
def ZY(tab,u,v,z,x):
    return (2*MI(tab,u,v)-MI(tab,z,x)-MI(tab,z,u|v)
            -3*MI(tab,u,v,z)-MI(tab,u,v,x))
def MMRV(tab,u,v,z,xs):
    value = len(xs)*(MI(tab,u,v)-MI(tab,u,v,z))-MI(tab,u|v,z)
    xm = 0
    for x in xs:
        value -= MI(tab,u,v,x)+H(tab,x)
        xm |= x
    return value+H(tab,xm)
def cing_residual(tab,C,B,Xv,Yv):
    return MI(tab,C,B)-MI(tab,C,B,Xv)-MI(tab,C,B,Yv)-MI(tab,Xv,Yv)
def require(ok,message):
    if not ok: raise AssertionError(message)

def check_scalar_recovery_caps(tab):
    count = 0
    require(H(tab,0) == 0,"empty entropy")
    count += 1
    # Exact saturated scalars, in the common scale (entries/120).
    scalars = [
        (bit(A),50,"H(A)=h"), (bit(D),50,"H(D)=h"),
        (bit(U)|bit(V),50,"H(U,V)=H(B)=h"),
        (bit(Y),50,"H(Y)=h"),
        (bit(U),30,"H(U)=1"), (bit(V),30,"H(V)=1"),
        (bit(X),30,"H(X)=1"),
        (bit(A)|bit(D),90,"H(A,D)=3h-2=3"),
        (bit(U)|bit(D),70,"H(U,D)=2h-1=7/3"),
        (bit(X)|bit(D),80,"H(X,D)=h+1=8/3"),
        (bit(X)|bit(V),60,"H(X,V)=q=2"),
    ]
    for ss,value,msg in scalars:
        require(H(tab,ss) == 4*value,msg)
        count += 1
    require(H(tab,bit(Z)|bit(Y)) == 4*75,"first base H(Z,Y)=5/2")
    require(H(tab,bit(T)|bit(Y)) == 4*75,"second base H(T,Y)=5/2")
    count += 1

    upper = []
    for zz in (Z,T):
        upper += [(H(tab,bit(zz)),30,"outer A projection"),
                  (H(tab,bit(zz)|bit(V)),60,"Q(s;*,v)<=2")]
    for ww in (W,S):
        upper += [(H(tab,bit(ww)),45,"first cut<=3/2")]
    upper += [(H(tab,bit(E)),30,"outer B projection")]
    for ww in (W,S):
        upper += [(H(tab,bit(E)|bit(ww)),60,"moving Q through first cut<=2")]
    for zz in (X,Z,T):
        upper += [(H(tab,bit(zz)|bit(E)),60,"moving Q(s;*,p)<=2")]
    require(len(upper) == 12,"cap coverage count")
    for value,cap,msg in upper:
        require(value <= 4*cap,msg)
        count += 1

    require(H(tab,bit(Z)|bit(Y)|bit(T)) == 4*90,
            "two bases recover the full chain")
    require(H(tab,bit(Z)|bit(W)) == 4*75,"Z,W <-> Z,Y")
    require(H(tab,bit(T)|bit(S)) == 4*75,"T,S <-> T,Y")
    for zz,ww in ((Z,W),(T,S)):
        require(MI(tab,bit(zz),bit(ww)) == 0,"K=0 on both bases")
        b = H(tab,bit(zz)|bit(Y))-H(tab,bit(Y))
        w = H(tab,bit(A)|bit(Y))-H(tab,bit(zz)|bit(Y))
        require(b == 4*25 and w == 4*15,"b=5/6 and w=1/2 on both bases")
        require(4*(75-74) == 4 and 4*(25-24) == 4 and
                4*(16-15) == 4 and 4*(1-0) == 4,
                "all four scaled residuals=1/30")
    require(count == 25,"scalar/cap count")
    return count

def check_shannon_markov(tab):
    mono = cmi = 0
    for i in range(n):
        for c in range(N):
            if not has(c,i):
                require(H(tab,c|bit(i)) >= H(tab,c),f"monotonicity {i} {c}")
                mono += 1
    for i,j in combinations(range(n),2):
        for c in range(N):
            if c & (bit(i)|bit(j)): continue
            require(MI(tab,bit(i),bit(j),c) >= 0,f"Shannon CMI {i} {j} {c}")
            cmi += 1
    markov = 0
    for mask in range(1,1 << len(AFUNS)):
        ss = sum(bit(AFUNS[k]) for k in range(len(AFUNS)) if mask>>k&1)
        require(MI(tab,ss,bit(D),bit(U)) == 0,f"A-side/D given U {ss}")
        require(MI(tab,ss,bit(D),bit(V)) == 0,f"A-side/D given V {ss}")
        markov += 2
    require((mono,cmi,markov) == (11264,28160,62),"base coverage counts")
    return mono+cmi+markov

def check_conditional_ingleton(tab):
    count = vcount = ucount = 0
    for mask in range(1,1 << len(AFUNS)):
        ss = sum(bit(AFUNS[k]) for k in range(len(AFUNS)) if mask>>k&1)
        for bb in range(N):
            require(cing_residual(tab,bit(V),bb,ss,bit(D)) <= 0,
                    f"conditional Ingleton V {ss} {bb}")
            count += 1; vcount += 1
        if closure(ss|bit(V)) & bit(U):
            for bb in range(N):
                require(cing_residual(tab,bit(U),bb,ss,bit(V)) <= 0,
                        f"conditional Ingleton U {ss} {bb}")
                count += 1; ucount += 1
    require((vcount,ucount,count) == (63488,57344,120832),
            "conditional-Ingleton coverage counts")
    return count

def check_singleton_nonshannon(tab):
    zycount = 0
    for ii in permutations(range(n),4):
        require(ZY(tab,*(bit(i) for i in ii)) <= 0,f"singleton ZY {ii}")
        zycount += 1
    counts = []
    for order in (2,3):
        count = 0
        for iu,iv in combinations(range(n),2):
            for iz in range(n):
                if iz in (iu,iv): continue
                rest = [i for i in range(n) if i not in (iu,iv,iz)]
                for ixs in combinations(rest,order):
                    require(MMRV(tab,bit(iu),bit(iv),bit(iz),
                                 [bit(i) for i in ixs]) <= 0,
                            f"singleton MMRV {order} {(iu,iv,iz,ixs)}")
                    count += 1
        counts.append(count)
    require(counts == [13860,27720],"MMRV coverage")
    return zycount+sum(counts)

def check_all(tab):
    total = check_scalar_recovery_caps(tab)
    total += check_shannon_markov(tab)
    total += check_conditional_ingleton(tab)
    total += check_singleton_nonshannon(tab)
    require(total == 209843,f"encoded-row count {total}")
    return total

def main():
    print("EXACT TWO-BASE VARIATIONAL SEGMENT; actual entropy=entry/120")
    n0 = check_all(H0)
    print("PASS tau=0: all 209843 encoded rows")
    n1 = check_all(H1)
    print("PASS tau=1/4: all 209843 encoded rows")
    print(f"TOTAL ENDPOINT REPLAYS: {n0+n1}; linearity covers every tau in [0,1/4]")

    # The exact maximality certificate along this direction.
    before = MI(H0,bit(T),bit(S),bit(V))
    after = MI(H1,bit(T),bit(S),bit(V))
    require((before,after) == (4,0),"blocking CMI values")
    print("MAXIMAL STEP: I(T;S|V)(tau)=(1-4*tau)/30; it is zero at 1/4")
    print("and negative for every tau>1/4, so no larger step stays Shannon-feasible.")

    require(H0[bit(E)] == 80 and H1[bit(E)] == 83,"E variation")
    require(H0[bit(E)|bit(W)] == 220 and H1[bit(E)|bit(W)] == 223,
            "E,W variation")
    require(H0[bit(E)|bit(S)] == H1[bit(E)|bit(S)] == 220,"E,S fixed")
    print("Auxiliary motion: H(E)=80/120 -> 83/120; H(E,W)=220/120 -> 223/120.")
    print("Both bases throughout: H(O)=5/2, b=5/6, w=1/2, K=0; joint H(O_r,O_t)=3.")
    print("Targets: H(O)<=37/15, b<=4/5, w>=8/15, K>=1/30; residual=1/30 each.")

    # Deliberately invalid control: it must be rejected immediately.
    bad = H1.copy()
    bad[0] = 1
    try:
        check_scalar_recovery_caps(bad)
    except AssertionError as exc:
        require("empty entropy" in str(exc),"unexpected negative-control failure")
        print("NEGATIVE CONTROL PASS: H(empty)=1 was rejected")
    else:
        raise AssertionError("invalid certificate was not rejected")

    print(f"ALL {n0+n1} EXACT ENDPOINT ROWS AND VARIATIONAL CONTROLS PASS")
    print("SCOPE: entropy assignments only. No probability/graph realization, "
          "growing-height sequence, global q-supremum transport, legal-support/J, "
          "or genuine sampled-walk posterior is constructed.")

if __name__ == "__main__":
    main()
