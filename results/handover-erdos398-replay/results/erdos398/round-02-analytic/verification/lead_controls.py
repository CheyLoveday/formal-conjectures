"""Lead-authored controls for smx7fgh1w/m2; no member imports."""
from fractions import Fraction
from math import factorial, gcd, log
from decimal import Decimal, getcontext
import json
from sympy import factorint, primerange, integer_nthroot, multiplicity
from sympy.ntheory.primetest import is_square
getcontext().prec=50
for n in range(2,101):
    assert len(list(primerange(2,n+1))) * log(n) <= 1.5*n + 1e-12
assert Fraction(1189208,10**6)**4 > 2
assert Fraction(1414213564,10**9)**2 > 2
# e is its Taylor sum through 10! plus a geometrically bounded tail.
e_hi=sum((Fraction(1,factorial(j)) for j in range(11)),Fraction(0))+Fraction(1,factorial(11))*Fraction(12,11)
assert e_hi < Fraction(27185,10000)
squarefree_hi=Fraction(1189208,10**6)*e_hi**4
prime_power_hi=Fraction(1414213564,10**9)*e_hi**2*625
k7_hi=Fraction(1189208,10**6)*e_hi**19
assert squarefree_hi < 65
assert prime_power_hi < 6532
assert k7_hi < 10**9
assert Fraction(63,50)**3 > 2 and Fraction(29,20)**3 > 3 and Fraction(21,10)**3 > 9
m1_cert=Fraction(63,50)*3*Fraction(29,20)*81*Fraction(21,10)**2
assert m1_cert==Fraction(195786801,100000)<2000
hits=[]; f=1
for n in range(1,6532):
    f*=n
    if is_square(f+1):
        x, exact = integer_nthroot(f+1,2)
        assert exact and x*x==f+1
        pp=[e for e in (-1,1) if len(factorint(x-e))==1]
        sf=[e for e in (-1,1) if max(factorint(x-e).values())==1]
        hits.append({'n':n,'x':x,'prime_power_signs':pp,'squarefree_signs':sf})
assert [(z['n'],z['x']) for z in hits]==[(4,5),(5,11),(7,71)]
assert [z['n'] for z in hits if z['prime_power_signs']]==[4]
assert [z['n'] for z in hits if z['squarefree_signs']]==[4,5,7]
divisor_checks=0
for n in range(2,11):
    f=factorial(n); factors=factorint(f); divisors=[1]
    for p,e in factors.items():
        divisors=[d*p**a for d in divisors for a in range(e+1)]
    for X in divisors:
        if X==1: continue
        fac=factorint(X); r=len(fac)
        assert X <= n**(max(fac.values())*len(factors))
        assert X**4 <= n**n * (4*r+1)**(4*n*r)
        divisor_checks+=1
allocation_checks=0
for n in range(4,15):
    f=factorial(n); factors=factorint(f)
    for a in range(1,min(f//4,10000)+1):
        b=a+1
        if a*b != f//4 or gcd(a,b)!=1: continue
        x=2*a+1; assert x*x==f+1
        for p,e in factors.items():
            assert multiplicity(p,x-1)+multiplicity(p,x+1)==e
            assert min(multiplicity(p,x-1),multiplicity(p,x+1))==(1 if p==2 else 0)
        allocation_checks+=1
B=Decimal(2).sqrt()*Decimal(1).exp()**2*Decimal(5)**4
print(json.dumps({'chebyshev_upper_domain_checked_numerically_not_source_proof':[2,100], 'rational_upper_certificates':{'squarefree':str(squarefree_hi),'prime_power':str(prime_power_hi),'seven_free':str(k7_hi),'m1_strict_upper':str(m1_cert)},'prime_power_real_decimal':str(B),'sympy_square_domain':[1,6531],'hits':hits,'exact_divisor_pairs_checked':divisor_checks,'small_consecutive_allocations_checked':allocation_checks,'controls':'rational strict inequalities use independently proved upper bounds for radicals and a Taylor/geometric estimate e<2.7185; no member imports'},indent=2))
