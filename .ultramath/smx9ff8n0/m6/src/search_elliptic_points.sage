from sage.all import *
import re,sys,time,signal,json
from math import gcd

SRC=sys.argv[1] if len(sys.argv)>1 else 'logs/scan_jacobians_1000000.log'
KMAX=int(sys.argv[2]) if len(sys.argv)>2 else 8
LIMIT=int(sys.argv[3]) if len(sys.argv)>3 else 1000000
TRIAL=int(sys.argv[4]) if len(sys.argv)>4 else 1000
MAXBITS=int(sys.argv[5]) if len(sys.argv)>5 else 4096
CACHE=sys.argv[6] if len(sys.argv)>6 else ''
cache={}
if CACHE:
 pat=re.compile(r'GENERATOR (\d+) (\d+) \(([^:]+) : ([^:]+) : 1\)')
 for line in open(CACHE):
  m=pat.match(line)
  if m:cache[(ZZ(m.group(1)),ZZ(m.group(2)))]=(QQ(m.group(3).strip()),QQ(m.group(4).strip()))
rows=[]
for line in open(SRC):
 m=re.match(r'POSSIBLE (\d+) (\d+) d (\S+) rank_bound (\d+) analytic (\d+)',line)
 if m and int(m.group(5))==1:
  rows.append((ZZ(m.group(1)),ZZ(m.group(2)),int(m.group(4)),int(m.group(5))))
print('CONFIG source',SRC,'K',KMAX,'rank1_rows',len(rows),'trial',TRIAL,'maxbits',MAXBITS,flush=True)
primes_list=list(primes(TRIAL+1))
stats=dict(curves_done=0,curves_error=0,points=0,skip_torsion=0,skip_bits=0,two_leg=0,not_square_sum=0,sum_rejected_small=0,sum_rejected_factored=0,sum_unresolved=0,witness=0)
first_unresolved=[]

def fourth_form(n,A):
 if n%A:return None
 q,r=(n//A).nth_root(4,truncate_mode=True)
 return q if r else None

def squareful_screen(S):
 # True: certified squareful. False: certified obstruction p^1||S.
 # None: no small exponent-one factor found; full factorization unresolved.
 m=ZZ(S); fac=[]
 if m==1:return True,fac
 for p in primes_list:
  if p*p>m:break
  if m%p==0:
   e=0
   while m%p==0:m//=p;e+=1
   fac.append((p,e))
   if e==1:return False,(p,1)
 # Fast decisive structural cases.  A prime residual has exponent one;
 # a perfect-power residual has every exponent at least two.
 if m>1:
  if m.is_prime():return False,(m,1)
  if m.is_perfect_power():return True,('perfect_power_residual',m)
  if m.nbits()<=384:
   try:
    ff=factor(m)
    fac.extend((ZZ(p),int(e)) for p,e in ff)
    for p,e in ff:
     if e==1 and ZZ(p).is_prime():return False,(ZZ(p),1)
    # factor() returns prime factors for these completed calls.
    if all(e>=2 for p,e in fac):return True,fac
    return False,('completed_factorization_has_exponent_one',fac)
   except Exception as e:
    return None,('factor_error',repr(e))
  return None,('remaining_bits',m.nbits())
 return True,fac

st=time.time()
for A,B,rb,ar in rows:
 d=QQ(A)/QQ(B); E=EllipticCurve(QQ,[0,0,0,-4*d,0])
 try:
  if (A,B) in cache:
   xx,yy=cache[(A,B)];P=E.point([xx,yy])
  else:
   G=E.gens(proof=False)
   if len(G)!=1:raise ValueError('expected one generator, got %d'%len(G))
   P=G[0]
  print('GENERATOR',A,B,P,flush=True)
 except Exception as e:
  stats['curves_error']+=1;print('GENS_ERROR',A,B,repr(e),flush=True);continue
 for k in range(1,KMAX+1):
  Q=k*P; stats['points']+=1
  if Q.is_zero() or Q[0]==0 or Q[1]==0:
   stats['skip_torsion']+=1;continue
  X,Y=Q[0],Q[1]
  u=Y/(2*X);v=(X*X+4*d)/(4*X)
  assert v*v==u**4+d
  r=QQ(A)/QQ(B)*(2*X/Y)**4
  a=ZZ(r.numerator());b=ZZ(r.denominator());c=a+b
  if max(a.nbits(),b.nbits(),c.nbits())>MAXBITS:
   stats['skip_bits']+=1;continue
  x=fourth_form(a,A);y=fourth_form(b,B)
  if x is None or y is None:continue
  assert a==A*x**4 and b==B*y**4 and gcd(a,b)==1
  stats['two_leg']+=1
  if not c.is_square():
   stats['not_square_sum']+=1;print('MAP_DEFECT nonsquare',A,B,k,a,b,c,flush=True);continue
  S=c.sqrt()
  ok,det=squareful_screen(S)
  if ok is True:
   # Final independent-by-definition checks before reporting a hit.
   ff=factor(S)
   assert all(e>=2 for p,e in ff)
   assert a+b==c and a!=b and gcd(a,b)==1
   assert all(e>=4 for p,e in factor(a))
   assert all(e>=4 for p,e in factor(b))
   assert all(e>=4 for p,e in factor(c))
   stats['witness']+=1
   print('WITNESS',a,b,c,'A,B,k',A,B,k,'x,y,S',x,y,S,'factors',factor(a),factor(b),factor(c),flush=True)
   sys.exit(0)
  elif ok is False:
   if isinstance(det,tuple) and len(det)==2 and det[0] in ZZ and det[1]==1:
    stats['sum_rejected_small']+=1
   else:stats['sum_rejected_factored']+=1
   if stats['two_leg']<=20:
    print('TWO_LEG_REJECT',A,B,k,'x,y,S',x,y,S,'obstruction',det,'bits',c.nbits(),flush=True)
  else:
   stats['sum_unresolved']+=1
   if len(first_unresolved)<20:first_unresolved.append((str(A),str(B),k,str(S)))
   print('UNRESOLVED',A,B,k,'Sbits',S.nbits(),'det',det,flush=True)
 stats['curves_done']+=1
 if stats['curves_done']%25==0:
  print('PROGRESS',stats,'elapsed',round(time.time()-st,2),flush=True)
print('DONE',stats,'elapsed',time.time()-st,'FIRST_UNRESOLVED',first_unresolved,flush=True)
