from sage.all import *
from math import gcd
import time,sys

def full4(n,fac=True):
    n=abs(ZZ(n))
    if n==1:return True
    if n<16:return False
    return all(e>=4 for p,e in factor(n))

def cores(N):
    # Linear smallest-prime-factor sieve; exact valuation test for every n<=N.
    from array import array
    spf=array('I',range(N+1))
    spf[0]=0
    if N>=1: spf[1]=1
    for i in range(2,ZZ(N).isqrt()+1):
        if spf[i]==i:
            for j in range(i*i,N+1,i):
                if spf[j]==j: spf[j]=i
    out=[ZZ(1)]
    for n in range(16,int(N)+1):
        m=n; ok=True
        while m>1:
            p=spf[m];e=0
            while m%p==0:
                m//=p;e+=1
            if e<4:
                ok=False;break
        if ok:out.append(ZZ(n))
    return out

N=ZZ(sys.argv[1]) if len(sys.argv)>1 else 10000
AA=cores(N)
BB=[n for n in AA if n.is_square()]
print('cores',N,len(AA),'square cores',len(BB),flush=True)
rows=[]; st=time.time(); test=0
for A in AA:
 for B in BB:
  if gcd(A,B)>1:continue
  d=QQ(A)/QQ(B)
  E=EllipticCurve(QQ,[0,0,0,-4*d,0])
  test+=1
  try: rb=E.rank_bound()
  except Exception as e:
   print('ERROR',A,B,repr(e),flush=True);continue
  if rb>0:
   try: ar=E.analytic_rank()
   except: ar=-1
   print('POSSIBLE',A,B,'d',d,'rank_bound',rb,'analytic',ar,flush=True)
   rows.append((A,B,rb,ar))
  if test%100==0:print('PROGRESS',test,'seconds',round(time.time()-st,2),'possible',len(rows),flush=True)
print('DONE curves',test,'possible',len(rows),'seconds',time.time()-st,flush=True)
