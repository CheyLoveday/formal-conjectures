"""Exhibit a cube-full odd-index control with an exact-depth failure off the panel."""
import json
from math import gcd, isqrt, prod


def prime(n):
    return n >= 2 and all(n % d for d in range(2,isqrt(n)+1))


def valuation(n,p):
    e=0
    while n%p == 0:
        n//=p
        e+=1
    return e


def crt(congruences):
    x, modulus = 0,1
    for a,m in congruences:
        assert gcd(modulus,m) == 1
        x += modulus*((a-x)*pow(modulus,-1,m)%m)
        modulus *= m
    return x,modulus


def first_prime(congruences):
    x,m = crt(congruences)
    while not prime(x):
        x += m
    return x


def chebyshev(s,n):
    t,u = 1,s
    for _ in range(n):
        t,u = u,2*s*u-t
    return t


def q(s,p):
    prev,cur=1,2*s-1
    for _ in range((p-3)//2):
        prev,cur=cur,2*s*cur-prev
    return cur


def run():
    panel=[8,9,37,19**3]
    h=first_prime([(1,8),(1,9),(1,37**2),(20,19**2),(6,25)])
    H=h**3
    L=H-1
    S=2*H-1
    Q=q(S,19)
    roots=[r for r in range(1,19**3,19) if (r*r-Q) % (19**3)==0]
    assert len(roots)==1
    z=first_prime([(1,8),(1,9),(1,37),(roots[0],19**3)])
    assert (S+1)*Q**2 == chebyshev(S,19)+1
    assert Q % prod(panel) == z*z % prod(panel) and Q != z*z
    assert z % 38 == 1 and prime(z)
    assert prime(h) and isqrt(H)**2 != H
    left={p:valuation(L,p) for p in [2,3,5,19,37]}
    assert all(left[p]>=2 for p in [2,3,37]) and left[19]==left[5]==1
    assert q(1,19)==1 and q(-1,19)==-19 and q(0,19)==-1 and q(3,7)==13**2
    return {"prime_powers":panel,"h":h,"H":H,"L":L,"S":S,"prime_z":z,
            "Q19":Q,"local_left_depths":left,"failed_left_prime_outside_panel":5}


if __name__=="__main__":
    print(json.dumps(run(),indent=2))
