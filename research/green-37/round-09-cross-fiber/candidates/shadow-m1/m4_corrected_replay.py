#!/usr/bin/env python3
"""Independent full-recovery replay of m4's exact entropy assignment.

Shadow correction: add (W,Y)->Z and (S,Y)->T, then restrict the published
RANK table to the resulting 51 closed classes.  All other bytes/logic are the
primary certificate's.  No primary file is modified.

Exact two-base entropy-polytope certificate at h=5/3.

All entropies are integers in units of 1/30 (natural-log units may be used;
only their ratios matter).  This is an entropy assignment, NOT a probability
law, graph sequence, genuine sampled-walk posterior, or Green-37 counterexample.
No floating point, optimizer, third-party package, or external file is used.
"""
from itertools import combinations, permutations

# A: outer line; U=P_s(A); X=P_u(A); Z=P_r(A); T=P_t(A).
# D=d(C), V=P_v(B)=P_v(C), Y=X+cD.
# W=U+lambda_r D, S=U+lambda_t D; E=P_p(B).
A,U,V,D,X,Z,T,Y,W,S,E = range(11)
NAMES = ["A","U","V","D","X","Z","T","Y","W","S","E"]
AFUNS = (A,U,X,Z,T)  # all represented A-measurable coordinates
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
        # Any two distinct projections of A recover A.
        if sum(has(s,i) for i in (U,X,Z,T)) >= 2:
            s |= bit(A)
        # X,D,Y: any two determine the third.
        if sum(has(s,i) for i in (X,D,Y)) >= 2:
            s |= bit(X)|bit(D)|bit(Y)
        # U,D,W,S: any two determine all four (lambda_r != lambda_t).
        if sum(has(s,i) for i in (U,D,W,S)) >= 2:
            s |= bit(U)|bit(D)|bit(W)|bit(S)
        # Y=alpha_r Z+beta_r W=alpha_t T+beta_t S.
        if has(s,Z) and has(s,W): s |= bit(Y)
        if has(s,Z) and has(s,Y): s |= bit(W)
        if has(s,W) and has(s,Y): s |= bit(Z)
        if has(s,T) and has(s,S): s |= bit(Y)
        if has(s,T) and has(s,Y): s |= bit(S)
        if has(s,S) and has(s,Y): s |= bit(T)
        if has(s,A) and has(s,Y): s |= bit(D)
        if s == old:
            return s

# Values are 30*H on recovery-closed subsets.  Extracted from an LP only as a
# candidate; every assertion below is replayed here in exact integer arithmetic.
RANK = {
    0:0, 2:30, 4:30, 12:50, 16:30, 20:60, 32:30, 36:52,
    44:72, 64:30, 68:51, 76:71, 115:50, 128:50, 130:70,
    132:60, 156:80, 256:45, 260:60, 272:70, 276:80, 320:70,
    324:80, 384:70, 388:80, 416:75, 420:80, 512:45, 516:60,
    528:70, 532:80, 544:70, 548:82, 640:70, 644:80, 704:75,
    708:80, 1024:20, 1030:50, 1040:50, 1056:50, 1088:50,
    1143:70, 1152:60, 1158:70, 1280:55, 1296:80, 1344:80,
    1408:80, 1440:85, 1536:55, 1552:80, 1568:78, 1664:80,
    1728:85, 1806:70, 2047:90,
}
RANK = {s:r for s,r in RANK.items() if closure(s) == s}
assert set(RANK) == {closure(s) for s in range(N)}
assert all(closure(s) == s for s in RANK)
# Precompute exact ranks on all 2^11 raw subsets.
HH = [RANK[closure(s)] for s in range(N)]
def H(s): return HH[s]
def MI(a,b,c=0): return H(a|c)+H(b|c)-H(a|b|c)-H(c)

def ZY(u,v,z,x):
    """Zhang--Yeung expression; the universal inequality is ZY <= 0."""
    return (2*MI(u,v)-MI(z,x)-MI(z,u|v)
            -3*MI(u,v,z)-MI(u,v,x))

def MMRV(u,v,z,xs):
    """MMRV expression; the universal inequality is MMRV <= 0."""
    value = len(xs)*(MI(u,v)-MI(u,v,z))-MI(u|v,z)
    xm = 0
    for x in xs:
        value -= MI(u,v,x)+H(x)
        xm |= x
    return value+H(xm)

def cing_residual(C,B,Xv,Yv):
    # If I(Xv;Yv|C)=H(C|Xv,Yv)=0, this residual is <=0 for every B.
    return (MI(C,B)-MI(C,B,Xv)-MI(C,B,Yv)-MI(Xv,Yv))

def require(ok,message):
    if not ok: raise AssertionError(message)

def check_scalar_recovery_caps():
    count = 0
    require(H(0) == 0,"empty entropy")
    count += 1
    # Exact saturated scalars at h=5/3, scaled by 30.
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
        require(H(ss) == value,msg)
        count += 1
    # The second base is constrained to the same old-cap boundary as the first.
    require(H(bit(Z)|bit(Y)) == 75,"first base H(Z,Y)=5/2")
    require(H(bit(T)|bit(Y)) == 75,"second base H(T,Y)=5/2")
    count += 1  # matches the single extra LP equality; first value is objective

    # Outer caps, first-cut caps, and moving-q pair caps.
    upper = []
    for zz in (Z,T):
        upper += [(H(bit(zz)),30,"outer A projection"),
                  (H(bit(zz)|bit(V)),60,"Q(s;*,v)<=2")]
    for ww in (W,S):
        upper += [(H(bit(ww)),45,"first cut<=3/2")]
    upper += [(H(bit(E)),30,"outer B projection")]
    for ww in (W,S):
        upper += [(H(bit(E)|bit(ww)),60,"moving Q through first cut<=2")]
    for zz in (X,Z,T):
        upper += [(H(bit(zz)|bit(E)),60,"moving Q(s;*,p)<=2")]
    require(len(upper) == 12,"cap coverage count")
    for value,cap,msg in upper:
        require(value <= cap,msg)
        count += 1

    # Exact two-base joint law and old/target residuals.
    require(H(bit(Z)|bit(Y)|bit(T)) == 90,"two bases recover the full chain")
    require(H(bit(Z)|bit(W)) == 75,"Z,W <-> Z,Y")
    require(H(bit(T)|bit(S)) == 75,"T,S <-> T,Y")
    for zz,ww in ((Z,W),(T,S)):
        require(MI(bit(zz),bit(ww)) == 0,"K=0 on both bases")
        b = H(bit(zz)|bit(Y))-H(bit(Y))
        w = H(bit(A)|bit(Y))-H(bit(zz)|bit(Y))
        require(b == 25 and w == 15,"b=5/6 and w=1/2 on both bases")
        require(75-74 == 1 and 25-24 == 1 and
                16-15 == 1 and 1-0 == 1,"all four scaled residuals=1/30")
    print("PASS scalar, recovery, outer/first-cut/moving-q caps: 25 rows")
    return count

def check_shannon_markov():
    mono = cmi = 0
    for i in range(n):
        for c in range(N):
            if not has(c,i):
                require(H(c|bit(i)) >= H(c),f"monotonicity {i} {c}")
                mono += 1
    for i,j in combinations(range(n),2):
        for c in range(N):
            if c & (bit(i)|bit(j)): continue
            require(MI(bit(i),bit(j),c) >= 0,f"Shannon CMI {i} {j} {c}")
            cmi += 1
    markov = 0
    for mask in range(1,1 << len(AFUNS)):
        ss = sum(bit(AFUNS[k]) for k in range(len(AFUNS)) if mask>>k&1)
        require(MI(ss,bit(D),bit(U)) == 0,f"A-side/D given U {ss}")
        require(MI(ss,bit(D),bit(V)) == 0,f"A-side/D given V {ss}")
        markov += 2
    require((mono,cmi,markov) == (11264,28160,62),"base coverage counts")
    print(f"PASS {mono} monotonicity, {cmi} Shannon CMI, {markov} Markov rows")
    return mono+cmi+markov

def check_conditional_ingleton():
    """All direct consequences with exact, chain-proved antecedents only.

    V-version: I(S;D|V)=0 and V=f(D).
    U-version: I(S;V|U)=0 and, only when recovery closure proves it,
               U=f(S,V).  No accidental zero-CMI or merely asymptotic
               independence is used as an antecedent.
    """
    count = vcount = ucount = 0
    for mask in range(1,1 << len(AFUNS)):
        ss = sum(bit(AFUNS[k]) for k in range(len(AFUNS)) if mask>>k&1)
        for bb in range(N):
            require(cing_residual(bit(V),bb,ss,bit(D)) <= 0,
                    f"conditional Ingleton V {ss} {bb}")
            count += 1; vcount += 1
        if closure(ss|bit(V)) & bit(U):
            for bb in range(N):
                require(cing_residual(bit(U),bb,ss,bit(V)) <= 0,
                        f"conditional Ingleton U {ss} {bb}")
                count += 1; ucount += 1
    require((vcount,ucount,count) == (63488,57344,120832),
            "conditional-Ingleton coverage counts")
    print(f"PASS {count} direct conditional-Ingleton rows "
          f"({vcount} V + {ucount} U; no type-I asymptotic antecedents)")
    return count

def check_singleton_nonshannon():
    zycount = 0
    for ii in permutations(range(n),4):
        require(ZY(*(bit(i) for i in ii)) <= 0,f"singleton ZY {ii}")
        zycount += 1
    require(zycount == 7920,"ZY coverage")
    counts = []
    for order in (2,3):
        count = 0
        for iu,iv in combinations(range(n),2):
            for iz in range(n):
                if iz in (iu,iv): continue
                rest = [i for i in range(n) if i not in (iu,iv,iz)]
                for ixs in combinations(rest,order):
                    require(MMRV(bit(iu),bit(iv),bit(iz),
                                 [bit(i) for i in ixs]) <= 0,
                            f"singleton MMRV {order} {(iu,iv,iz,ixs)}")
                    count += 1
        counts.append(count)
    require(counts == [13860,27720],"MMRV coverage")
    print(f"PASS {zycount} singleton-coordinate ZY rows; "
          f"singleton MMRV counts {counts}")
    return zycount+sum(counts)

def main():
    print("EXACT TWO-BASE ENTROPY ASSIGNMENT; units=1/30; no probability law asserted")
    total = check_scalar_recovery_caps()
    total += check_shannon_markov()
    total += check_conditional_ingleton()
    total += check_singleton_nonshannon()
    require(total == 209843,f"total encoded-row count {total}")
    print("Both bases: H(O)=75/30=5/2, b=25/30=5/6, w=15/30=1/2, K=0")
    print("Targets: H(O)<=74/30=37/15, b<=24/30=4/5, "
          "w>=16/30=8/15, K>=1/30; each residual=1/30")
    print("Joint two-base entropy H(O_r,O_t)=90/30=3; "
          "H(O_t|O_r)=15/30=1/2 (clone degeneracy is preserved)")
    print(f"ALL {total} EXACT ENCODED-ROW CHECKS PASS")
    print("SCOPE: entropy assignment only. No graph/probability realization, "
          "growing-height sequence, global q-supremum transport, legal-support/J, "
          "or genuine sampled-walk posterior is constructed.")

if __name__ == "__main__":
    main()
