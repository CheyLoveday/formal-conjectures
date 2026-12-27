#!/usr/bin/env python3
"""Counterexample to reading primary m1 Theorem 1's D!=D' at r=u.

This does not affect the theorem on the campaign domain r != s,u, nor the
same-Y partition.  It shows why rho=u must be handled separately there.
"""
from fractions import Fraction as F

def P(g, ell):
    a,d=g
    return (a[0]+ell*d[0], a[1]+ell*d[1])

# (intercept,direction), with s=0,u=r=1,v=2,c=1.
A=((8,0),(-8,0)); B=((8,0),(1,0)); C=((10,0),(0,0))
Ap=((6,0),(-6,0)); Bp=((6,0),(2,0)); Cp=C
G=[A,B,C,Ap,Bp]
assert len({g[1] for g in G})==len(G)
assert P(A,0)==P(B,0) and P(Ap,0)==P(Bp,0)
assert P(B,2)==P(C,2) and P(Bp,2)==P(Cp,2)
U,Uprime=P(A,0),P(Ap,0)
X,Xprime=P(A,1),P(Ap,1)
D,Dprime=C[1],Cp[1]
Y=(X[0]+D[0],X[1]+D[1]);Yprime=(Xprime[0]+Dprime[0],Xprime[1]+Dprime[1])
Z,Zprime=P(A,1),P(Ap,1)
assert U!=Uprime and D==Dprime
assert X==Xprime and Y==Yprime and Z==Zprime
assert A!=Ap
print('COUNTEREXAMPLE AT r=u: same O_r=(Z,Y), U!=Uprime, but D=Dprime.')
print('A,B,C =',A,B,C)
print('Aprime,Bprime,Cprime =',Ap,Bp,Cp)
print('Both atoms occur in the genuine chain on this five-line direction-unique graph.')
print('Repair: retain D!=Dprime only for r!=s,u; handle rho=u in Theorem 2 via (U,X)->A.')
