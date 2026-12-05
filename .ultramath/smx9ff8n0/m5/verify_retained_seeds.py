#!/usr/bin/env python3
"""Independent full-factor verification of every retained B=10^16 seed row."""
import math
from collections import Counter
from sympy import factorint

def product(f):
    n=1
    for p,e in f.items():n*=int(p)**int(e)
    return n

def full(f,r):return all(int(e)>=r for e in f.values())
rows=[tuple(map(int,l.split())) for l in open('results/transfer-lifted-seeds-B1e16.txt') if not l.startswith('#')]
assert len(rows)==10
for i,(a,b,c,d,flag) in enumerate(rows):
    fa,fb,fc,fd=map(factorint,(a,b,c,d))
    assert product(fa)==a and product(fb)==b and product(fc)==c and product(fd)==d
    assert a+b==c and b-a==d and math.gcd(a,b)==1 and (a&1)!=(b&1)
    fm=Counter(fa);fm.update(fb);fm[2]+=2
    assert product(fm)==4*a*b
    assert full(fm,4) and full(fc,2) and not full(fd,2) and flag==0
    assert math.gcd(d*d,4*a*b)==1 and d*d!=4*a*b and d*d+4*a*b==c*c
    print('ROW',i,'PASS','a',dict(fa),'b',dict(fb),'c',dict(fc),'d_NOT_2FULL',dict(fd))
print('ALL_10_RETAINED_SEEDS_PASS_INDEPENDENT_FACTOR_CHECKS; ZERO_TRANSFER_WITNESSES_AMONG_ROWS')
