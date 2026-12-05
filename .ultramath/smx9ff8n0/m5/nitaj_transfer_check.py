#!/usr/bin/env python3
"""Exact Nitaj seed check through the Martin--Miao binomial transfers, n=2..8."""
import math,sys
from sympy import binomial, factorint, isprime, primerange
sys.set_int_max_str_digits(0)
a=2**3*3**5*73**3
b=271**3
c=919**3
assert a+b==c and math.gcd(a,b)==1
print('NITAJ_SEED',a,b,c)
print('SEED_FACTORIZATIONS',factorint(a),factorint(b),factorint(c))
small=list(primerange(2,1000000))

def bad_small(n):
    t=n
    for p0 in small:
        p=int(p0)
        if t%p==0:
            e=0
            while t%p==0:t//=p;e+=1
            if e<4:return p,e
    return None

def bad_after_limited_factor(n):
    f=factorint(n,limit=1000000)
    for p0,e0 in f.items():
        p,e=int(p0),int(e0)
        if e<4 and isprime(p):return p,e,f
    return None

def terms(n,k):
    A=a**(n-k)*sum(binomial(n,j)*a**(k-j)*b**j for j in range(k+1))
    B=b**(k+1)*sum(binomial(n,k+1+j)*a**(n-k-1-j)*b**j for j in range(n-k))
    return int(A),int(B),int(c**n)

rejected=unresolved=0
for n in range(2,9):
    for k in range(n):
        A,B,C=terms(n,k)
        assert A+B==C and A>0 and B>0
        if A==B or math.gcd(A,B)!=1:
            print('STRUCTURAL_REJECT',n,k,'A_eq_B',A==B,'gcd',math.gcd(A,B),flush=True)
            rejected+=1;continue
        ba=bad_small(A);bb=bad_small(B)
        detail=('small',ba,bb)
        if ba is None and bb is None:
            # Look only where an exact reject is still possible. factorint(limit)
            # may leave composites; isprime is required before using a bad exponent.
            fa=bad_after_limited_factor(A)
            fb=bad_after_limited_factor(B)
            detail=('limited_factor',fa,fb)
            if fa is not None:ba=fa[:2]
            if fb is not None:bb=fb[:2]
        if ba is not None or bb is not None:
            print('VALUATION_REJECT',n,k,'A_bad',ba,'B_bad',bb,'detail',detail,flush=True)
            rejected+=1
        else:
            print('UNRESOLVED_NOT_A_NEGATIVE_CLAIM',n,k,detail,flush=True)
            unresolved+=1
print('DONE n=2..8 instances',35,'rejected',rejected,'unresolved',unresolved)
assert rejected==35 and unresolved==0
print('ALL_35_INSTANCES_HAVE_EXACT_REJECTS; NO_WITNESS_IN_THIS_SCOPED_FAMILY')
