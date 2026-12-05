#!/usr/bin/env python3
"""Exact independent Erdos-939 r=4 checker: verify_witness.py a b.
Trial division is deliberately used, so acceptance does not depend on floating
point, probabilistic primality testing, or a catalogue. On a 4-full n<=2^63,
all prime factors are at most n^(1/4), though adversarial non-full inputs can
be expensive. Exit 0 means a witness; exit 1 means a rejected candidate.
"""
import math
import sys
from decimal import Decimal,getcontext

def factor(n:int):
    f={};d=2
    while d*d<=n:
        while n%d==0:
            f[d]=f.get(d,0)+1
            n//=d
        d=3 if d==2 else d+2
    if n>1:f[n]=f.get(n,0)+1
    return f

def product_factor(f):return math.prod(p**e for p,e in f.items())
def fmt_factor(f):return "1" if not f else " * ".join(f"{p}^{e}" for p,e in sorted(f.items()))
def main():
    if len(sys.argv)!=3:raise SystemExit("usage: verify_witness.py a b")
    a,b=map(int,sys.argv[1:]);c=a+b
    if a<=0 or b<=0:
        print("CHECK positive False")
        raise SystemExit(1)
    fs=[factor(n) for n in (a,b,c)]
    for n,f in zip((a,b,c),fs):
        assert product_factor(f)==n
        print(f"FACTORIZATION {n} = {fmt_factor(f)}")
    tests={
        "positive":a>0 and b>0,
        "distinct":a!=b,
        "gcd(a,b)=1":math.gcd(a,b)==1,
        "a is 4-full":all(e>=4 for e in fs[0].values()),
        "b is 4-full":all(e>=4 for e in fs[1].values()),
        "c=a+b is 4-full":all(e>=4 for e in fs[2].values()),
    }
    for name,value in tests.items():print("CHECK",name,value)
    if not all(tests.values()):raise SystemExit(1)
    assert math.gcd(a,c)==math.gcd(b,c)==1
    rad=math.prod(set().union(*(set(f) for f in fs)))
    abc=a*b*c
    print("IDENTITY",a,"+",b,"=",c)
    print("GCDS",math.gcd(a,b),math.gcd(a,c),math.gcd(b,c))
    print("RAD_ABC",rad)
    print("ABC_PRODUCT",abc)
    assert rad**4<=abc
    assert 4*abc<c**3
    assert c**3>rad**4
    print("EXACT_QUALITY_BOUNDS rad^4<=abc, 4*abc<c^3, c^3>rad^4 all true")
    getcontext().prec=60
    quality=Decimal(c).ln()/Decimal(rad).ln()
    print("QUALITY_APPROX",quality,"(informational; acceptance used no floating point)")
    print("VALID_WITNESS")
if __name__=="__main__":main()
