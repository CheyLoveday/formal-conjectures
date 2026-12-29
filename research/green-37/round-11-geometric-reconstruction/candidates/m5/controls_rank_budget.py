#!/usr/bin/env python3
"""Exact controls for the first-cut linear-interface rank-drop budget.

Lemma: Let F be a field, U,D: F^n -> F^m linear, with D surjective
(rank D = m). Let r_D = rowspace(D), r_U = rowspace(U) in F^n and
rho = dim(r_U cap r_D) = rank(U) + rank(D) - rank(U,D stacked).
Then sum_{lambda in F^x} (m - rank(U + lambda D)) <= rho (so in
particular #{lambda : rank(U+lambda D)<m} <= rho).

All ranks are exact Gaussian elimination over F_p. Random tests are
sanity checks only; the proof is in THEOREM.md.
"""
import random
from itertools import product

def rank_mod(rows,p):
    A=[[x%p for x in r] for r in rows]
    A=[r for r in A if any(r)]
    m=len(A); n=len(A[0]) if m else 0
    r=0
    for c in range(n):
        piv=None
        for i in range(r,m):
            if A[i][c]%p: piv=i; break
        if piv is None: continue
        A[r],A[piv]=A[piv],A[r]
        iv=pow(A[r][c],p-2,p)
        A[r]=[(x*iv)%p for x in A[r]]
        for i in range(m):
            if i!=r and A[i][c]%p:
                f=A[i][c]
                A[i]=[(A[i][j]-f*A[r][j])%p for j in range(n)]
        r+=1
        if r==m: break
    return r

def mat_add(A,B,lam,p):
    return [[(A[i][j]+lam*B[i][j])%p for j in range(len(A[0]))] for i in range(len(A))]

def rand_mat(m,n,p): return [[random.randrange(p) for _ in range(n)] for _ in range(m)]

def random_full_rank_matrix(m,n,p):
    # m <= n, rank m
    while True:
        A=rand_mat(m,n,p)
        if rank_mod(A,p)==m: return A

random.seed(20261229)
p=101
violations=0; trials=0; max_gap=0; histogram={}
for _ in range(500):
    n=random.randint(3,9)
    m=random.randint(1,min(5,n))
    D=random_full_rank_matrix(m,n,p)
    U=rand_mat(m,n,p)
    u=rank_mod(U,p); d=m
    # rank of stacked (U,D): 2m x n rows
    h=rank_mod(U+D,p)
    rho=u+d-h
    count=0; corank_sum=0
    for lam in range(1,p):
        rk=rank_mod(mat_add(U,D,lam,p),p)
        if rk<m:
            count+=1; corank_sum+=(m-rk)
    trials+=1
    histogram[(u,d,h,rho,count,corank_sum)]=histogram.get((u,d,h,rho,count,corank_sum),0)+1
    if count>rho or corank_sum>rho:
        violations+=1
        print("VIOLATION",u,d,h,rho,count,corank_sum)
    max_gap=max(max_gap,rho-count)
print("random trials:",trials,"violations:",violations,"max(rho-count):",max_gap)

# Sharpness: D=[I_10|0] (10x18), U with rowspace intersect D in 2 dims,
# two eigenvalues -1,-2; exactly two lambda drop rank from 10 to 9.
d=10; n=18; p=101
D=[[1 if j==i else 0 for j in range(n)] for i in range(d)]
def e(i):
    v=[0]*n; v[i]=1; return v
U=[]
# row 1 = -1*e0, row2=-2*e1, rows3-6=e10..e13, rest 0
U.append([(-1*x)%p for x in e(0)])
U.append([(-2*x)%p for x in e(1)])
for k in range(4):
    U.append(e(10+k))
while len(U)<d: U.append([0]*n)
u=rank_mod(U,p); h=rank_mod(U+D,p); rho=u+d-h
drops={}
for lam in range(1,p):
    rk=rank_mod(mat_add(U,D,lam,p),p)
    if rk<d: drops[lam]=d-rk
print("sharp construction: ranks U,D,(U,D),rho =",u,d,h,rho,"drop lambdas->coranks =",drops,
      "sum coranks =",sum(drops.values()))

# Profile arithmetic for the Sat(h) boundary at h=5/3 with 6 bits per unit:
# u=6, d=10, h_UD=14 -> rho=2.
print("m4-profile intersection dimension (h=5/3, logM=6 bits, F_2 ranks):", 6+10-14)

# Rational exact identity check for the intersection dimension:
# rho = H(U)+H(D)-H(U,D) normalized; under Sat(h) x_s=1, H(D)=h, H(U,D)=2h-1
from fractions import Fraction
h=Fraction(5,3)
print("normalized rho = x_s + h - (2h-1) =", 1+h-(2*h-1), "= (2-h) at x_s=1:", 2-h)
