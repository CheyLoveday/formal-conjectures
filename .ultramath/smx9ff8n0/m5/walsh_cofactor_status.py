#!/usr/bin/env python3
"""Exact status of the two Walsh survivors after the 10^6 bad-prime search."""
import sys,time
from sympy import isprime,perfect_power
sys.set_int_max_str_digits(0)
rows=[list(map(int,l.split())) for l in open('results/walsh-transfer-candidates-p17-k1.txt') if not l.startswith('#')]
for i in (0,3):
    p,m,n,k,a,b,c,A,B,C=rows[i]
    assert (n,k)==(4,1)
    HA=a+4*b
    HB=6*a*a+4*a*b+b*b
    assert A%a**(n-k)==0 and B%b**(k+1)==0
    assert A//a**(n-k)==HA and B//b**(k+1)==HB
    print('ROW',i,'p_mult_n_k',p,m,n,k)
    for name,H in [('HA',HA),('HB',HB)]:
        start=time.time()
        prime=isprime(H)
        pp=perfect_power(H)
        print(name,'digits',len(str(H)),'isprime',prime,'perfect_power',pp,'elapsed',time.time()-start)
        assert not prime and not pp
print('BOTH_COFACTOR_PAIRS_ARE_COMPOSITE_AND_NOT_PERFECT_POWERS; THIS_IS_NOT_A_4FULL_NEGATIVE_CERTIFICATE')
