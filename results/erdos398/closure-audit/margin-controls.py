#!/usr/bin/env python3
"""Small exact/numerical controls for the review-only closure audit.

No infinite-domain claim is delegated to this script. Decimal calculations are
sample/certificate checks; the written audit records the general arguments.
"""
from decimal import Decimal, getcontext
from fractions import Fraction
from math import factorial
getcontext().prec = 70
D = Decimal


def primes(k):
    out, x = [], 2
    while len(out) < k:
        if all(x % p for p in out if p*p <= x):
            out.append(x)
        x += 1 if x == 2 else 2
    return out

P = primes(100)
W = [D(0)]
for p in P:
    W.append(W[-1] + D(p).ln()/D(p-1))

def r_cut(n, r):
    return D(n).ln() <= D(1) + 2*W[r] + D(2).ln()/D(n)

print('Pell controls')
c = D(1)/D(2).ln()
print('1/log2 =', c)
for n,x,kernel,y,u,v,j in [
    (4,5,6,2,5,2,1), (5,11,30,2,11,2,1), (7,71,35,12,6,1,2),
]:
    assert kernel*y*y == factorial(n)
    assert u*u-kernel*v*v == 1
    cx,cy=1,0
    for _ in range(j):
        cx,cy = cx*u+kernel*cy*v, cx*v+cy*u
    assert (cx,cy)==(x,y)
    print((n,j),'upper index numerator j=',j,'log-upper=',c*D(n).ln(),'primitive-upper=',D(n)/2+1)
    assert D(j) < c*D(n).ln() + 1  # display only, not the general o(1) theorem
print('Required new direction: j >= A*log(n), A>', c, '— no such lower inequality present')

print('\nFixed-r exact cutoff controls')
table = {1:11,2:33,3:73,4:140,5:226,10:1156,20:5964,50:53151,100:272800}
for r,n in table.items():
    assert r_cut(n,r) and not r_cut(n+1,r)
    lhs_margin_at = D(1)+2*W[r]+D(2).ln()/D(n)-D(n).ln()
    lhs_margin_next = D(1)+2*W[r]+D(2).ln()/D(n+1)-D(n+1).ln()
    print((r,n),'pass, next fails; RHS-LHS margins',lhs_margin_at,lhs_margin_next)
expected_signed_gains = {1:-1,2:-1,3:25,4:156,5:664}
for r, expected_gain in expected_signed_gains.items():
    m4_last = 11*3**(r-1)-1
    signed_gain = m4_last-table[r]
    assert signed_gain == expected_gain
    print('r=',r,'m1 N_r=',table[r],'m4 integer upper range n<=',m4_last,'m4-minus-m1=',signed_gain)
print('m4 is sharper at r=1,2; m1 is sharper at r=3,4,5. Same orientation, no second closure bound')

print('\nMatveev sign-condition controls at selected finite n')
def block_exponents(n):
    return {p:sum(n//(p**i) for i in range(1,n.bit_length()+1))-(2 if p==2 else 0) for p in P if p<=n}
for n in (4,100):
    ex=block_exponents(n)
    q=len(ex); B=max(ex.values())
    logHprod=sum(max(D(1),D(p).ln()).ln() for p in ex)
    # Directly use the source formula in stable logarithmic form.
    logM = (D(1)-D(2).ln()+D(q).ln()*D('4.5')+(q+3)*D(30).ln()+logHprod
            +(D(1)+D(B).ln()).ln())
    L_value = sum(e*D(p).ln() for p,e in ex.items())/2
    logL = L_value.ln()
    print(n,'logM=',logM,'logL=',logL,'difference=',logM-logL)
    assert logM>logL
print('The tested log(M_n)-log(L_n)>0, equivalently M_n/L_n>1; M_n<=L_n is not available as a second inequality')

print('\nTwo-adic/local adverse controls')
assert abs(63-32*5)==97
assert 637-125==512==2**9
print('n=8 congruence target with difference 97; n=15 complete-block collision modulo 512')
# Small-D Wilson valuation guard used by Theorem 4.
for delta,t in [(1,1),(5,3),(20,5)]:
    e=2**t+1
    assert e-1==2**t
    assert (2**t-1)%2==1
    print('D=',delta,'t=',t,'e=',e,'v2(C_e)=2^t-1=',2**t-1,'odd')

print('\nOdd-height window controls')
for H in range(1,8):
    allowed=[h for h in range(1,H,2)]
    print('H=',H,'odd h<=H-1:',allowed)
assert 19*19-1==3*factorial(5) and 19*19<=4*factorial(5)

print('\nShadow local CRT certificate')
y=939714049
minus=(2**9)*(3**5)*7*13*83
plus=2*(5**2)*11*1708571
assert y-1==minus and y+1==plus and y>factorial(12)
assert (y*y-1)//factorial(12)==1843548109
print('y=',y,'K,omega(y-1)=(9,5), K,omega(y+1)=(2,4), quotient=1843548109')

print('\nALL AUDIT NUMERIC CONTROLS PASSED; NO GLOBAL SECOND INFERENCE ADDED')
