#!/usr/bin/env python3
import random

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
A=Q+P+R+S+T; U=Q+P+S; Z=Q+R+T; X=P+R+G; D=Q+K+E; V=Q+K
Y=K+[Q[0]^P[0],Q[1]^R[0],E[0]^P[1],E[1]^R[1],E[2]^G[0],E[3]^G[1]]
W=[234693,92237,73794,11270,129100,88142,217290,2053,22537]
S2=[81990,190595,188419,218115,126984,227524,196747,128136,222273]
T2=[23,857,59,908,994,647]
basis=[]
for x in U+V:
    if rank(basis+[x])>len(basis): basis.append(x)
def rand_subspace():
    rows=[]
    while len(rows)<6:
        coeff=random.randrange(1,1<<10)
        x=0
        for i in range(10):
            if coeff>>i&1: x^=basis[i]
        if rank(rows+[x])>len(rows): rows.append(x)
    return rows
def minexpr(sel):
    rw=rank(sel+W); rs=rank(sel+S2); ry=rank(sel+Y); rd=rank(sel+D); rz=rank(sel+Z); rx=rank(sel+X)
    return rw,rs,ry,rd,rz,rx
best=99; found=[]
for trial in range(60000):
    sel=rand_subspace()
    if rank(sel+U)!=10 or rank(sel+V)!=10: continue
    rw,rs,ry,rd,rz,rx=minexpr(sel)
    score=rw+rs
    if score<best:
        best=score; b=(rw,rs,ry,rd,rz,rx,sel)
    if rw<=12 and rs<=12:
        found.append((rw,rs,ry,rd,rz,rx))
        if len(found)>=5: break
print("found P with rank(P,W)<=12 and rank(P,S2)<=12:",len(found))
for f in found[:5]: print(f)
print("best score sum:",best,"example:",b[:6] if best<99 else None)
# distribution of (rank W, rank S2) for a smaller sample
from collections import Counter
dist=Counter()
for trial in range(20000):
    sel=rand_subspace()
    if rank(sel+U)!=10 or rank(sel+V)!=10: continue
    rw,rs,ry,rd,rz,rx=minexpr(sel)
    dist[(rw<=12,rs<=12)]+=1
print(dist)
