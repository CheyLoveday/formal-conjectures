#!/usr/bin/env python3
"""Resolve ABC transfer candidates by exact bad-prime certificates.
A 'candidate' is NOT rejected unless an explicit prime exponent 1..3 is found."""
import math, sys, time
sys.set_int_max_str_digits(0)
from sympy import primerange

inp=sys.argv[1]
pmax=int(sys.argv[2]) if len(sys.argv)>2 else 1000000
rows=[]
for line in open(inp):
    if line.startswith('#'): continue
    vals=list(map(int,line.split()))
    p,mult,n,k,a,b,c,A,B,C=vals
    assert a+b==c and A+B==C and A>0 and B>0
    rows.append(vals)

def bad_with_new_primes(n, start, stop):
    """Search primes in (start,stop] in product blocks; exact bad certificate."""
    lo=start
    while lo<stop:
        hi=min(lo+2000,stop)
        ps=list(primerange(lo+1,hi+1))
        if not ps: break
        # Small blocks keep gcd operations cheap.
        for off in range(0,len(ps),256):
            block=ps[off:off+256]
            prod=math.prod(block)
            g=math.gcd(n,prod)
            if g!=1:
                for p in block:
                    if n%p==0:
                        e=0;t=n
                        while t%p==0:t//=p;e+=1
                        if e<4:return p,e
        lo=hi
    return None

outname=inp.rsplit('.',1)[0]+f'-resolved-to-{pmax}.txt'
out=open(outname,'w')
start_time=time.time();counts={'bad':0,'unresolved':0,'possible_full':0}
for i,(p,mult,n,k,a,b,c,A,B,C) in enumerate(rows):
    statuses=[]
    of=0
    for name,x in [('A',A),('B',B)]:
        cert=bad_with_new_primes(x,of,pmax)
        statuses.append((name,cert))
        if cert is not None:
            break  # One bad summand already rejects the identity.
    if any(cert is not None for _,cert in statuses):
        counts['bad']+=1;status='CERTIFIED_NOT_4FULL'
    else:
        counts['unresolved']+=1;status='UNRESOLVED_NO_BAD_PRIME_TO_BOUND'
    out.write(f'{status} row={i} p={p} mult={mult} n={n} k={k} prime_bound={pmax} statuses={statuses}\n')
    out.flush()
    print(out.name,i,status,'elapsed',time.time()-start_time,flush=True)
out.write(f'DONE {counts}\n');out.close()
print('DONE',counts,'output',outname)
