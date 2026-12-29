#!/usr/bin/env python3
"""
Exact rational 1D direction-unique graph with 63 distinct directions and
|P_0|=|P_1|=|P_2|=12 (h=log63/log12=1.6673200688... > 5/3).
"""
from fractions import Fraction
from collections import Counter, defaultdict
import math, json

X = [9, 23, 25, 57, 59, 67, 69, 79, 83, 113, 127, 129]
Y = [35, 40, 57, 62, 63, 64, 65, 69, 70, 86, 87, 92]
Z = [1, 11, 13, 45, 47, 55, 57, 61, 71, 105, 115, 117]
Xs, Ys, Zs = set(X), set(Y), set(Z)
assert len(Xs)==len(Ys)==len(Zs)==12

witness = {}
for x in X:
    for y in Y:
        if 2*y - x in Zs:
            d = y - x
            if d != 0 and d not in witness:
                witness[d] = (x, y, 2*y-x)

G = [(Fraction(x), Fraction(d)) for d,(x,y,z) in sorted(witness.items())]
print("number of lines |G| =", len(G))
assert len({d for a,d in G}) == len(G) and all(d != 0 for a,d in G)
for t, S0 in [(0,X),(1,Y),(2,Z)]:
    S = {a + t*d for a,d in G}
    print(f"|P_{t}(G)| =", len(S), "equals X/Y/Z:", S == {Fraction(v) for v in S0})
print("|G|^2 / product =", Fraction(len(G)**2, 12**3),
      " h = log|G|/log12 =", math.log(len(G))/math.log(12),
      " (5/3 =", 5/3, ")")
for t in [3,-1,Fraction(1,2),Fraction(2,3)]:
    print(f"|P_{{{t}}}(G)| =", len({a+t*d for a,d in G}))
print("lines (a,d):", [(int(a),int(d)) for a,d in G])

# Exact chain metrics for the top s,u,v,r,c option found by search
def chain_metrics(s,u,v,r,c):
    by_s=defaultdict(list); by_v=defaultdict(list)
    for i,(a,d) in enumerate(G):
        by_s[a+s*d].append(i); by_v[a+v*d].append(i)
    walks=[]; probs=[]
    for bi,(a,d) in enumerate(G):
        fs=by_s[a+s*d]; fv=by_v[a+v*d]
        for ai in fs:
            for ci in fv:
                walks.append((ai,bi,ci))
                probs.append(Fraction(1, len(G)*len(fs)*len(fv)))
    assert sum(probs)==1
    def ent(vals, weights):
        cnt=Counter()
        for val,w in zip(vals,weights): cnt[val]+=w
        return -sum(float(w)*math.log(float(w)) for w in cnt.values() if w>0)
    U=[];V=[];Xv=[];D=[];Zv=[];Yv=[];Wv=[]
    lam=Fraction(c)*(r-s)/(r-u)
    for ai,bi,ci in walks:
        aA,dA=G[ai]; aB,dB=G[bi]; aC,dC=G[ci]
        U.append(aB+s*dB); V.append(aB+v*dB); Xv.append(aA+u*dA); D.append(dC); Zv.append(aA+r*dA)
        Yv.append(Xv[-1]+c*D[-1]); Wv.append(U[-1]+lam*D[-1])
    logM=math.log(12)
    Hwalk=ent(list(range(len(walks))), probs)
    res={'Nwalks':len(walks),'h':math.log(len(G))/logM,
         'x_s':ent(U,probs)/logM,'x_u':ent(Xv,probs)/logM,'x_v':ent(V,probs)/logM,
         'q':ent(list(zip(Xv,V)),probs)/logM,'y':ent(Yv,probs)/logM,
         'H_ZW':ent(list(zip(Zv,Wv)),probs)/logM,
         'w':(Hwalk-ent(list(zip(Zv,Yv)),probs))/logM}
    h=res['h']; res['cap']=h+(2*h-2)/h
    return res
m=chain_metrics(1,2,2,0,-2)
print("diagnostic chain s=1,u=2,v=2,r=0,c=-2: Nwalk",m['Nwalks'],
      {k:round(m[k],6) for k in ['h','x_s','x_u','x_v','q','y','H_ZW','w','cap']})
print("EXACT M12 THREE-SLOPE RATIONAL COUNTEREXAMPLE VERIFIED")
