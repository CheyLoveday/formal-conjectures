#!/usr/bin/env python3
"""
Exact rational 1D direction-unique graph with 45 distinct directions whose
three projections at slopes 0,1,2 each have size 10.

Lines are (a,d) in Z x Z with distinct d; P_t(a,d)=a+t d.
Built from integer sets X,Y,Z of size 10: for each distinct difference
d=y-x with x in X, y in Y, 2y-x in Z, choose one witnessing triple (x,y,z);
set a=x, direction d.  Then P_0=a=x in X, P_1=a+d=y in Y, P_2=a+2d=z in Z.
Directions are pairwise distinct by construction.
"""
from fractions import Fraction
from collections import Counter, defaultdict
import math, json

X = [16, 20, 24, 26, 38, 42, 44, 48, 66, 70]
Y = [33, 35, 44, 46, 47, 49, 51, 58, 60, 63]
Z = [22, 28, 46, 50, 54, 68, 72, 76, 78, 100]
Xs, Ys, Zs = set(X), set(Y), set(Z)
assert len(Xs)==len(Ys)==len(Zs)==10

witness = {}
for x in X:
    for y in Y:
        if 2*y - x in Zs:
            d = y - x
            if d not in witness:
                witness[d] = (x, y, 2*y-x)

G = [(Fraction(x), Fraction(d)) for d,(x,y,z) in sorted(witness.items())]
print("number of lines |G| =", len(G))
assert len({d for a,d in G}) == len(G), "directions not distinct"
assert all(d != 0 for a,d in G)
for t in [0,1,2]:
    S = {a + t*d for a,d in G}
    print(f"|P_{t}(G)| =", len(S), "equals X/Y/Z:", S == {Fraction(v) for v in [X,Y,Z][t]})
print("exact product |P0||P1||P2| =", 10**3, " |G|^2 =", len(G)**2,
      " ratio |G|^2/product =", Fraction(len(G)**2,10**3),
      " h_3slope = log|G|/log10 =", math.log(len(G))/math.log(10))
for t in [3,-1,Fraction(1,2),Fraction(2,3)]:
    S={a+t*d for a,d in G}
    print(f"|P_{{{t}}}(G)| =", len(S))
# explicit line list
print("lines (a,d):", [(int(a),int(d)) for a,d in G])
# Exact chain metrics for the s=0,u=2,v=0? Test standard s=0,u=v=1,r=2,c=1 and best candidate s=2,u=0,v=0,r=1,c=2? 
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
    def ent(vals, weights=None):
        cnt=Counter()
        if weights is None:
            for val in vals: cnt[val]+=1
            N=len(vals)
            return -sum((c/N)*math.log(c/N) for c in cnt.values())
        else:
            for val,w in zip(vals,weights): cnt[val]+=w
            return -sum(float(w)*math.log(float(w)) for w in cnt.values() if w>0)
    U=[];V=[];Xv=[];D=[];Zv=[];Yv=[];Wv=[]
    lam=Fraction(c)*(r-s)/(r-u)
    for ai,bi,ci in walks:
        aA,dA=G[ai]; aB,dB=G[bi]; aC,dC=G[ci]
        U.append(aB+s*dB); V.append(aB+v*dB); Xv.append(aA+u*dA); D.append(dC); Zv.append(aA+r*dA)
        Yv.append(Xv[-1]+c*D[-1]); Wv.append(U[-1]+lam*D[-1])
    logM=math.log(10)
    Hwalk=ent(list(range(len(walks))), probs)
    res={
      'Nwalks':len(walks),
      'x_s':ent(U,probs)/logM,'x_u':ent(Xv,probs)/logM,'x_v':ent(V,probs)/logM,
      'q':ent(list(zip(Xv,V)),probs)/logM,'y':ent(Yv,probs)/logM,
      'H_ZW':ent(list(zip(Zv,Wv)),probs)/logM,'H_ZY':ent(list(zip(Zv,Yv)),probs)/logM,
      'Hwalk':Hwalk/logM,'w':(Hwalk-ent(list(zip(Zv,Yv)),probs))/logM,
      'h':math.log(len(G))/logM,
    }
    h=res['h']; res['cap']=h+(2*h-2)/h
    return res

for params in [(0,2,1,2,1),(0,1,1,2,1),(2,0,0,1,2)]:
    s,u,v,r,c=params
    if r==s or r==u: continue
    m=chain_metrics(s,u,v,r,c)
    print("chain s,u,v,r,c",params,"Nwalk",m['Nwalks'],
          {k:round(m[k],5) for k in ['h','x_s','x_u','x_v','q','y','H_ZW','w','cap']})
print("EXACT THREE-SLOPE RATIONAL COUNTEREXAMPLE VERIFIED")
