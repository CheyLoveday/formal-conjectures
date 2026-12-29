#!/usr/bin/env python3
"""Exact entropy lab for the nonlinear F_p family (p=3), genuine chain."""
import sys, math
from collections import Counter, defaultdict
from fractions import Fraction

p=3
inv2=(p+1)//2
M=p**3; N=p**5
def add(x,y,mult=1): return tuple((a+mult*b)%p for a,b in zip(x,y))
lines=[]
for l in range(p):
  for m in range(p):
    for n in range(p):
      for a in range(p):
        for b in range(p):
          F=(a*m+b*n)%p
          p0=(0,0,l,m,n)
          d=(a,b,(-l*inv2+F)%p,(-m)%p,(-n)%p)
          p1=add(p0,d); p2=add(p0,d,2)
          lines.append(dict(p0=p0,p1=p1,p2=p2,d=d,params=(l,m,n,a,b)))
assert len(lines)==N
def proj(t,g):
    t=Fraction(t)
    # need same field F_p; t mod p
    tp=(t.numerator*pow(t.denominator,-1,p))%p
    return tuple((int(a)+tp*int(d))%p for a,d in zip(g['p0'],g['d']))
# fibers at s=0,v=1
fs=defaultdict(list); fv=defaultdict(list)
for g in lines:
    fs[g['p0']].append(g); fv[g['p1']].append(g)
assert set(len(x) for x in fs.values())=={p**2}
assert set(len(x) for x in fv.values())=={p**2}
# Build chains: B uniform 1/N, A uniform fiber s (p^2), C uniform fiber v (p^2): each atom 1/p^9
# Use counts * unit mass 1/p^9 for speed
walks=[]
for B in lines:
    U=B['p0']; V=B['p1']
    for A in fs[U]:
        for C in fv[V]:
            walks.append((A,B,C,U,V))
print("walks",len(walks), "p^9",p**9)
def H_from_counts(counter):
    tot=sum(counter.values())
    return -sum((v/tot)*math.log2(v/tot) for v in counter.values() if v)
def H(vals):
    c=Counter(vals); return H_from_counts(c)
def Hj(list_of_vals):
    return H(list(zip(*list_of_vals)))

s=Fraction(0); v=Fraction(1); u=Fraction(1); c=Fraction(1)
U=[w[3] for w in walks]; V=[w[4] for w in walks]
A=[w[0] for w in walks]; B=[w[1] for w in walks]; C=[w[2] for w in walks]
D=[g['d'] for g in B] # placeholder fixed below
D=[w[2]['d'] for w in walks]
X=[proj(u,w[0]) for w in walks]
def vadd(x,y,mult=1): return tuple((a+mult*b)%p for a,b in zip(x,y))
Y=[vadd(x,d,c) for x,d in zip(X,D)]
logM=math.log2(M); logN=math.log2(N)
print("basic (normalized by log2 M=%.6f):"%logM)
for name,val in [("U",U),("V",V),("X",X),("Y",Y),("D",D)]:
    print(f" H({name})/logM={H(val)/logM:.6f}")
print(f" H(X,D)/logM={Hj([X,D])/logM:.6f}  H(U,D)/logM={Hj([U,D])/logM:.6f}  H(X,V)/logM={Hj([X,V])/logM:.6f}")
iXY=H(X)+H(Y)-Hj([X,Y])
print(f" I(X;Y)/logM={iXY/logM:.6f}")
for r in [Fraction(-1),Fraction(1,2),Fraction(2),Fraction(3),Fraction(-2)]:
    if r in (s,u): continue
    lam=c*(r-s)/(r-u); theta=(r-s)/(u-s)
    Z=[proj(r,w[0]) for w in walks]
    W=[vadd(uv,dv,lam) for uv,dv in zip(U,D)]
    x=H(Z); z=H(W); Hzw=Hj([Z,W]); K=x+z-Hzw
    Huz=Hj([U,Z]); Huzw=Hj([U,Z,W]); J=Huz+Hzw-H(Z)-Huzw; w=Huzw-Hzw
    # check x_u etc
    print(f"r={r} lam={lam} theta={theta}: x={x/logM:.6f} z={z/logM:.6f} Hzw={Hzw/logM:.6f} K={K/logM:.6f} J={J/logM:.6f} w={w/logM:.6f} x+z={((x+z)/logM):.6f}")
