from sage.all import *
from math import gcd
import sys,time,json

def is_full4(n):
    n=abs(ZZ(n))
    if n==1:return True,[]
    f=factor(n)
    return all(e>=4 for p,e in f),f

def candidate(A,B,P):
    if P.is_zero():return None
    X,Y=P[0],P[1]
    if X==0 or Y==0:return None
    r=QQ(A)/QQ(B)*(2*X/Y)**4
    if r<=0:return None
    a=ZZ(r.numerator());b=ZZ(r.denominator());c=a+b
    return a,b,c
cases=[(1,729),(16,729),(128,1),(243,16),(3125,256),(2048,81)]
K=ZZ(sys.argv[1]) if len(sys.argv)>1 else 12
for A,B in cases:
 d=QQ(A)/QQ(B);E=EllipticCurve(QQ,[0,0,0,-4*d,0])
 print('CASE',A,B,'E',E,flush=True)
 try:G=E.gens()
 except Exception as e:print('GENS_ERROR',repr(e),flush=True);continue
 print('GENS',G,flush=True)
 if not G:continue
 P=G[0]
 for k in range(1,K+1):
  Q=k*P
  ca=candidate(A,B,Q)
  if ca is None:continue
  a,b,c=ca
  fa=is_full4(a);fb=is_full4(b);fc=is_full4(c)
  print('POINT',k,'bits',a.nbits(),b.nbits(),c.nbits(),'full',fa[0],fb[0],fc[0], 'gcd',gcd(a,b),'distinct',a!=b,flush=True)
  if fa[0] and fb[0]:
   print('TWO_LEGS',a,b,c,fa[1],fb[1],fc[1],flush=True)
  if fa[0] and fb[0] and fc[0] and a!=b and gcd(a,b)==1:
   print('WITNESS',a,b,c,fa[1],fb[1],fc[1],flush=True)
   sys.exit(0)
