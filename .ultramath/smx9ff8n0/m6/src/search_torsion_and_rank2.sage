from sage.all import *
import re,sys,time,signal
from math import gcd
K=int(sys.argv[1]) if len(sys.argv)>1 else 20
L=int(sys.argv[2]) if len(sys.argv)>2 else 4
TRIAL=int(sys.argv[3]) if len(sys.argv)>3 else 1000000
MAXBITS=int(sys.argv[4]) if len(sys.argv)>4 else 8192
CACHE=sys.argv[5] if len(sys.argv)>5 else ''
ps=list(primes(TRIAL+1))
rows=[]
for line in open('logs/scan_jacobians_1000000.log'):
 m=re.match(r'POSSIBLE (\d+) (\d+) d (\S+) rank_bound (\d+) analytic (\d+)',line)
 if m:rows.append((ZZ(m.group(1)),ZZ(m.group(2)),int(m.group(5))))
pat=re.compile(r'GENERATOR (\d+) (\d+) \(([^:]+) : ([^:]+) : 1\)')
cache={}
for line in (open(CACHE) if CACHE else []):
 m=pat.match(line)
 if m:cache[(ZZ(m.group(1)),ZZ(m.group(2)))]=(QQ(m.group(3).strip()),QQ(m.group(4).strip()))
def fourth_form(n,A):
 if n%A:return None
 q,exact=(n//A).nth_root(4,truncate_mode=True)
 return q if exact else None
def squareful_screen(S):
 m=S; fac=[]
 if m==1:return True,('one',)
 for p in ps:
  if p*p>m:break
  if m%p==0:
   e=0
   while m%p==0:m//=p;e+=1
   fac.append((p,e))
   if e==1:return False,(p,1)
 if m==1:return True,fac
 if m.is_prime():return False,(m,1)
 if m.is_perfect_power():return True,('perfect_power_residual',m)
 if m.nbits()<=384:
  try:
   ff=factor(m);fac.extend((ZZ(p),int(e)) for p,e in ff)
   if all(e>=2 for p,e in fac):return True,fac
   return False,('completed',fac)
  except Exception as e:return None,('factor_error',repr(e))
 return None,('remaining_bits',m.nbits(),fac)
st=time.time();stats={'curves':0,'rank1':0,'rank2':0,'gens_error':0,'raw_points':0,'duplicate_ratio':0,'trivial':0,'skip_bits':0,'two_leg':0,'reject':0,'unresolved':0,'witness':0}
for A,B,rank in rows:
 d=QQ(A)/QQ(B);E=EllipticCurve(QQ,[0,0,0,-4*d,0])
 try:
  if rank==1 and (A,B) in cache:
   x0,y0=cache[(A,B)];G=[E.point([x0,y0])]
  else:G=E.gens(proof=False)
  if len(G)!=rank:raise ValueError('gens length %d expected %d'%(len(G),rank))
  if rank==2:print('RANK2_GENERATORS',A,B,G,flush=True)
 except Exception as e:
  stats['gens_error']+=1;print('GENS_ERROR',A,B,repr(e),flush=True);continue
 if rank==1:basepoints=[(k*G[0],('k',k)) for k in range(1,K+1)]
 else:
  basepoints=[]
  for i in range(-L,L+1):
   for j in range(-L,L+1):
    if i==0 and j==0:continue
    # Keep one of Q and -Q: the candidate ratio is invariant under negation.
    if j<0 or (j==0 and i<0):continue
    basepoints.append((i*G[0]+j*G[1],('ij',i,j)))
 Ts=E.torsion_points()
 seen=set()
 for base,label in basepoints:
  for T in Ts:
   Q=base+T;stats['raw_points']+=1
   if Q.is_zero() or Q[0]==0 or Q[1]==0:
    stats['trivial']+=1;continue
   X,Y=Q[0],Q[1];r=QQ(A)/QQ(B)*(2*X/Y)**4
   if r in seen:
    stats['duplicate_ratio']+=1;continue
   seen.add(r)
   u=Y/(2*X);v=(X*X+4*d)/(4*X);assert v*v==u**4+d
   a=ZZ(r.numerator());b=ZZ(r.denominator());c=a+b
   if max(a.nbits(),b.nbits(),c.nbits())>MAXBITS:
    stats['skip_bits']+=1;print('SKIP_BITS',A,B,rank,label,'maxbits',max(a.nbits(),b.nbits(),c.nbits()),flush=True);continue
   x=fourth_form(a,A);y=fourth_form(b,B)
   if x is None or y is None:continue
   assert a==A*x**4 and b==B*y**4 and gcd(a,b)==1 and a!=b
   stats['two_leg']+=1
   assert c.is_square()
   S=c.sqrt();ok,det=squareful_screen(S)
   if ok is True:
    # Full certification before any witness claim.
    fa,fb,fc=factor(a),factor(b),factor(c)
    assert all(e>=4 for p,e in fa) and all(e>=4 for p,e in fb) and all(e>=4 for p,e in fc)
    stats['witness']+=1
    print('WITNESS',a,b,c,'A,B,rank,label',A,B,rank,label,'x,y,S',x,y,S,'factors',fa,fb,fc,flush=True)
    sys.exit(0)
   elif ok is False:stats['reject']+=1;print('REJECT_TWO_LEG',A,B,rank,label,'x,y,Sbits',x,y,S.nbits(),'obstruction',det,flush=True)
   else:stats['unresolved']+=1;print('UNRESOLVED_TWO_LEG',A,B,rank,label,'x,y,S',x,y,S,'detail',det,flush=True)
 stats['curves']+=1;stats['rank%d'%rank]+=1
 if stats['curves']%25==0:print('PROGRESS',stats,'elapsed',round(time.time()-st,2),flush=True)
print('DONE',stats,'elapsed',time.time()-st,flush=True)
