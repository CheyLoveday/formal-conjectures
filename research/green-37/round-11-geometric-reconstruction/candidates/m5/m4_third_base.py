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
T2=[23,857,59,908,994,647]
S2=[81990,190595,188419,218115,126984,227524,196747,128136,222273]

def basis_of(rows):
    piv={}; out=[]
    for x in rows:
        y=x
        while y:
            p=y.bit_length()-1
            if p in piv: y^=piv[p]
            else:
                piv[p]=y; out.append(x); break
    return out
A_basis=basis_of(A); UD_basis=basis_of(U+D); Y_basis=basis_of(Y)
print("dims A,UD,Y:",len(A_basis),len(UD_basis),len(Y_basis))
A_span=[0]*(1<<10)
for m in range(1<<10):
    x=0
    for i,b in enumerate(A_basis):
        if m>>i&1: x^=b
    A_span[m]=x
UD_span=[0]*(1<<14)
for m in range(1<<14):
    x=0
    for i,b in enumerate(UD_basis):
        if m>>i&1: x^=b
    UD_span[m]=x

def rand_subspace_from_span(spanfunc, k, ambient_dim):
    rows=[]
    while len(rows)<k:
        x=spanfunc(random.randrange(1,1<<ambient_dim))
        if x and rank(rows+[x])>len(rows): rows.append(x)
    return rows

def rand_subspace_basis(basis,k):
    # random k-subspace via random k independent combos
    rows=[]
    d=len(basis)
    while len(rows)<k:
        coeff=random.randrange(1,1<<d)
        x=0
        for i in range(d):
            if coeff>>i&1: x^=basis[i]
        if x and rank(rows+[x])>len(rows): rows.append(x)
    return rows

found=0
for trial in range(200000):
    Z3=rand_subspace_basis(A_basis,6)
    if rank(Z3+U)!=10: continue
    # require Z3 with U and with Y? H(Z3,Y)=15 implies Z3 ∩ Y? rank(Z3+Y)=15 with Y rank10 => dim intersection1
    W3=rand_subspace_basis(UD_basis,9)
    if rank(W3+U)!=14: continue
    if rank(Z3+W3)!=15: continue
    if rank(Z3+Y)!=15: continue
    if rank(W3+Y)!=15: continue
    # Y inside span(Z3,W3) rank15 -> rank(Z3,W3,Y)=15
    if rank(Z3+W3+Y)!=15: continue
    found+=1
    print("FOUND third base:")
    print("Z3",Z3); print("W3",W3)
    print("ranks Z3,U,W3,Y",rank(Z3),rank(U),rank(W3),rank(Y),"Z3W3",rank(Z3+W3),"Z3Y",rank(Z3+Y),"W3Y",rank(W3+Y),"Z3W3Y",rank(Z3+W3+Y))
    break
print("found",found)
