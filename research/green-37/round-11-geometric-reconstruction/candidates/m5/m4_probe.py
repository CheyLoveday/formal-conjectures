#!/usr/bin/env python3
"""Probe whether m4's abstract F2 law satisfies genuine projection-pair caps
H(P_t(B),W)<=2 (12 bits) for some extra B-projection P of entropy 6 bits."""
def rank(rows):
    piv={}
    for x in rows:
        while x:
            p=x.bit_length()-1
            if p in piv: x^=piv[p]
            else: piv[p]=x; break
    return len(piv)

def coordinates(indices): return [1<<i for i in indices]
Q=coordinates(range(0,2)); P=coordinates(range(2,4)); R=coordinates(range(4,6))
S=coordinates(range(6,8)); T=coordinates(range(8,10)); K=coordinates(range(10,14)); E=coordinates(range(14,18))
G=[S[i]^T[i] for i in range(2)]
A=Q+P+R+S+T
U=Q+P+S
Z=Q+R+T
X=P+R+G
D=Q+K+E
V=Q+K
Y=K+[Q[0]^P[0],Q[1]^R[0],E[0]^P[1],E[1]^R[1],E[2]^G[0],E[3]^G[1]]
W=[234693,92237,73794,11270,129100,88142,217290,2053,22537]
T2=[23,857,59,908,994,647]
S2=[81990,190595,188419,218115,126984,227524,196747,128136,222273]
E2=[7176,1221,4173,15555]
print("ranks: A,U,V,D,X,Z,Y,W,T2,S2,E2",
      [rank(x) for x in [A,U,V,D,X,Z,Y,W,T2,S2,E2]])
print("H(U,V)=",rank(U+V)," H(X,V)=",rank(X+V)," H(U,D)=",rank(U+D))
print("H(W,V)=",rank(W+V)," H(W,U)=",rank(W+U)," H(W,D)=",rank(W+D)," H(S2,V)=",rank(S2+V))
print("H(W,S2)=",rank(W+S2)," H(W,T2)=",rank(W+T2)," H(S2,U)=",rank(S2+U))

# candidate B-projection P_t(B): any nonzero linear combo of U and V coordinates?
# B=(U,V) where U,V are 6-bit vectors; a linear functional on B valued in F2^m
# that is a coordinatewise linear combo a*U+b*V (a,b in F2): U, V, U^V.
# Also arbitrary linear maps from span(U,V) (10 dims) to F2^6 via choosing 6 row combos of U,V.
# Genuine P_t(B) is scalar linear combination of U and V in the actual value group;
# in F2 only U, V, U+V are possible at value level.
for name, Pc in [("U",U),("V",V),("U+V",[u^v for u,v in zip(U,V)])]:
    print(name, "rank",rank(Pc), "rank(Pc,U)",rank(Pc+U), "rank(Pc,W)",rank(Pc+W),
          "rank(Pc,Y)",rank(Pc+Y), "rank(Pc,D)",rank(Pc+D))
# search all row combos of U,V of 6 rows for min rank(Pc,W) with rank(Pc)=6 and rank(Pc,U)=10
allr=U+V
import itertools, random
best=None
# brute force over 6-dimensional subspaces? sample combos
rowsU=U; rowsV=V
# There are 2^12 linear functionals on span(U,V); choose 6-dim subspace Pc of dual.
# Coordinatewise U+V is fixed; but general B-linear functions allowed as per "projection of B".
# sample random 6-subsets of the 12 nonzero basis combos
basis={}
for i,u in enumerate(rowsU): basis[f"u{i}"]=u
for i,v in enumerate(rowsV): basis[f"v{i}"]=v
pool=list(basis.values())
for trial in range(20000):
    sel=random.sample(pool,6)
    rp=rank(sel)
    if rp!=6: continue
    ru=rank(sel+U)
    if ru!=10: continue
    rw=rank(sel+W)
    if best is None or rw<best: best=rw; bestsel=sel
print("random subspace search min rank(Pc,W) with rank Pc=6, rank(Pc,U)=10:", best)
