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
# basis of span(U,V) dim10
basis=[]
for x in U+V:
    if rank(basis+[x])>len(basis): basis.append(x)
print("basis dim",len(basis),rank(basis))
def rand_subspace():
    # choose 6 random combinations of basis -> 6x10 random matrix, row space in ambient
    rows=[]
    while len(rows)<6:
        coeff=random.randrange(1,1<<10)
        x=0
        for i in range(10):
            if coeff>>i&1: x^=basis[i]
        if rank(rows+[x])>len(rows): rows.append(x)
    return rows
best=99; cnt=0; dist={}
for trial in range(30000):
    sel=rand_subspace()
    if rank(sel+U)!=10 or rank(sel+V)!=10: continue
    rw=rank(sel+W)
    dist[rw]=dist.get(rw,0)+1
    if rw<best: best=rw; bsel=sel
    if rw<=12: cnt+=1
print("trials satisfying rank(P,U)=rank(P,V)=10:",sum(dist.values()),"min rank(P,W)",best,"dist",dist,"count<=12",cnt)
# Also check H(P,Y), H(P,D), H(P,Z), H(P,X)
if best<99:
    print("best P ranks: P",rank(bsel),"P+W",rank(bsel+W),"P+Y",rank(bsel+Y),"P+D",rank(bsel+D),"P+Z",rank(bsel+Z),"P+X",rank(bsel+X))
