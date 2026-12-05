# Exact Walsh-seed -> binomial-transfer search; run with Sage.
import sys, time, math
PMAX = int(sys.argv[1]) if len(sys.argv)>1 else 31
KMAX = int(sys.argv[2]) if len(sys.argv)>2 else 1
OUT = sys.argv[3] if len(sys.argv)>3 else 'results/walsh-transfer-candidates.txt'
small_primes = list(prime_range(2, 1000))

def bad_prime(n, r=4):
    # Exact certificate: returned p has 1 <= v_p(n) < r.
    n=abs(int(n))
    if n==0: return ('zero',0)
    if n==1: return None
    for p in small_primes:
        p=int(p)
        if n%p==0:
            e=0
            while n%p==0:
                n//=p;e+=1
            if e<r:return (p,e)
    return None

def split_terms(a,b,c,n,k):
    A=a**(n-k)*sum(binomial(n,j)*a**(k-j)*b**j for j in range(k+1))
    B=b**(k+1)*sum(binomial(n,k+1+j)*a**(n-k-1-j)*b**j for j in range(n-k))
    assert A+B==c**n
    return int(A),int(B),int(c**n)

def positive_seed(x,y,p,z):
    # x^3+y^3=p*z^3=C. Return positive 3-full a+b=c.
    C=p*z**3
    if x>0 and y>0:
        return (x**3,y**3,C)
    if x<0 and y>0:
        return (C,(-x)**3,y**3)
    if y<0 and x>0:
        return (C,(-y)**3,x**3)
    return None

out=open(OUT,'w')
out.write('# unresolved-after-small-prime-filter: p multiplier n k a b c A B C\n')
rank0=[]; inadmissible=[]; seeds=0;rejected=0;candidates=0;witnesses=0
start=time.time()
for p in list(primes(3,PMAX+1)):
    p=int(p)
    try:
        E=EllipticCurve([0,0,0,0,-432*p**2])
        gs=E.gens()
        print('CURVE',p,'gens',[(str(g[0]),str(g[1])) for g in gs],'elapsed',time.time()-start,flush=True)
    except Exception as e:
        print('GEN_ERROR',p,repr(e),flush=True);continue
    if not gs:
        rank0.append(p);continue
    P=gs[0]
    mults=sorted(set([m*k for m in [p,3*p] for k in range(1,KMAX+1)]))
    for mult in mults:
        Q=mult*P
        X,Y=Q[0],Q[1]
        u=int(X.numerator());d2=int(X.denominator());d=math.isqrt(d2)
        assert d*d==d2
        v=int(Y.numerator());assert int(Y.denominator())==d**3
        t=(36*p*d**3+v)/(6*u*d)
        s=(36*p*d**3-v)/(6*u*d)
        assert t.denominator()==s.denominator()
        x=int(t.numerator());y=int(s.numerator());z=int(t.denominator())
        assert x**3+y**3==p*z**3 and gcd(x,y)==1
        if z%p!=0:
            inadmissible.append((p,mult));continue
        seed=positive_seed(x,y,p,z)
        if seed is None:continue
        a,b,c=seed
        assert a>0 and b>0 and a+b==c and gcd(a,b)==1
        # All three seed legs are 3-full by their cube/p*z^3 forms and p|z.
        seeds+=1
        print('SEED',p,mult,'digits',len(str(a)),len(str(b)),len(str(c)),flush=True)
        for n in range(2,5):
            for k in range(n):
                A,B,C=split_terms(a,b,c,n,k)
                if A<=0 or B<=0 or A==B or gcd(A,B)!=1:
                    rejected+=1;continue
                ba=bad_prime(A);bb=bad_prime(B)
                if ba is not None or bb is not None:
                    rejected+=1;continue
                candidates+=1
                vals=[p,mult,n,k,a,b,c,A,B,C]
                out.write(' '.join(map(str,vals))+'\n');out.flush()
                print('UNRESOLVED_CANDIDATE',p,mult,n,k,'digits',len(str(A)),len(str(B)),len(str(C)),flush=True)
print('DONE pmax',PMAX,'kmax',KMAX,'seeds',seeds,'rejected_or_structural',rejected,'unresolved_candidates',candidates,'rank0',rank0,'inadmissible_count',len(inadmissible),'elapsed',time.time()-start,flush=True)
out.close()
