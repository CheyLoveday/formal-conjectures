from sage.all import *
import signal
import re,time
def alarm(n):
 signal.alarm(n)
def cancel_alarm():
 signal.alarm(0)
def _timeout(signum,frame):raise KeyboardInterrupt()
signal.signal(signal.SIGALRM,_timeout)
keys=[]
for line in open('logs/unresolved_keys.tsv'):
 A,B,k,bits=map(int,line.split());keys.append((ZZ(A),ZZ(B),int(k),bits))
pat=re.compile(r'GENERATOR (\d+) (\d+) \(([^:]+) : ([^:]+) : 1\)')
cache={}
for line in open('logs/search_elliptic_points_pilot.log'):
 m=pat.match(line)
 if m:cache[(ZZ(m.group(1)),ZZ(m.group(2)))]=(QQ(m.group(3).strip()),QQ(m.group(4).strip()))
byS={}
for A,B,k,oldbits in keys:
 xx,yy=cache[(A,B)];d=QQ(A)/QQ(B);E=EllipticCurve(QQ,[0,0,0,-4*d,0]);P=E.point([xx,yy]);Q=k*P
 X,Y=Q[0],Q[1];r=QQ(A)/QQ(B)*(2*X/Y)**4;a=ZZ(r.numerator());b=ZZ(r.denominator());c=a+b;S=c.sqrt()
 xa=(a//A).nth_root(4);yb=(b//B).nth_root(4)
 assert a==A*xa**4 and b==B*yb**4 and c==S*S and S.nbits()==oldbits
 byS.setdefault(S,[]).append((A,B,k))
print('RECONSTRUCTED rows',len(keys),'unique_S',len(byS),flush=True)
with open('logs/unresolved_values.tsv','w') as f:
 for S,ks in byS.items():f.write(str(S)+'\t'+';'.join('%d,%d,%d'%k for k in ks)+'\n')
ps=list(primes(1000001));stats={'reject_prime_val1':0,'accept_squareful':0,'factor_completed_reject':0,'factor_completed_accept':0,'timeout':0,'unresolved':0}
st=time.time()
for idx,(S,ks) in enumerate(byS.items(),1):
 m=S;fac=[];status=None
 for p in ps:
  if p*p>m:break
  if m%p==0:
   e=0
   while m%p==0:m//=p;e+=1
   fac.append((p,e))
   if e==1:status=('REJECT_PRIME_VAL1',p);break
 if status is None:
  if m==1:status=('SQUAREFUL',fac)
  elif m.is_prime():status=('REJECT_PRIME_VAL1',m)
  elif m.is_perfect_power():status=('SQUAREFUL_PERFECT_POWER_RESIDUAL',m)
  else:
   try:
    alarm(8);ff=factor(m);cancel_alarm()
    fac.extend((ZZ(p),int(e)) for p,e in ff)
    simple=[p for p,e in ff if e==1]
    if simple:status=('REJECT_COMPLETED_FACTOR',simple[0],ff)
    elif all(e>=2 for p,e in fac):status=('SQUAREFUL_COMPLETED_FACTOR',fac)
    else:status=('REJECT_COMPLETED_FACTOR',fac)
   except KeyboardInterrupt:
    cancel_alarm();status=('TIMEOUT_RESIDUAL',m.nbits(),fac)
   except Exception as e:
    cancel_alarm();status=('ERROR_RESIDUAL',m.nbits(),repr(e),fac)
 print('REFINED',idx,'keys',ks,'Sbits',S.nbits(),'status',status,flush=True)
 tag=status[0]
 if tag.startswith('REJECT_PRIME'):stats['reject_prime_val1']+=1
 elif tag.startswith('REJECT_COMPLETED'):stats['factor_completed_reject']+=1
 elif tag.startswith('SQUAREFUL_COMPLETED'):stats['factor_completed_accept']+=1
 elif tag.startswith('SQUAREFUL'):stats['accept_squareful']+=1
 elif tag=='TIMEOUT_RESIDUAL':stats['timeout']+=1
 else:stats['unresolved']+=1
print('DONE',stats,'elapsed',time.time()-st,flush=True)
