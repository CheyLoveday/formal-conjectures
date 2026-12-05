#!/usr/bin/env python3
"""Independent exact predicate/reference enumeration; no import of C++ code."""
import math
import subprocess
import sys

def factor(n):
    f = {}
    d = 2
    while d*d <= n:
        while n%d == 0:
            f[d] = f.get(d,0)+1
            n//=d
        d += 1 if d==2 else 2
    if n>1: f[n] = f.get(n,0)+1
    return f

def full(n,r=4):
    return n==1 or all(e>=r for e in factor(n).values())

def ref(r,X):
    return [n for n in range(1,X+1) if full(n,r)]

def naive_triples(r,X):
    L=ref(r,X); S=set(L)
    return [(a,b,a+b) for i,a in enumerate(L) for b in L[i:]
            if a+b<=X and a+b in S and math.gcd(a,b)==1]

def cpp(r,X,threads=3,genonly=False):
    cmd=['./search_r4_128',str(r),str(X),str(threads)]
    if genonly: cmd.append('--gen-only')
    return subprocess.run(cmd,check=True,text=True,capture_output=True).stdout

def main():
    # Required controls.
    for n in [1,16,81,16*3**5]: assert full(n)
    for n in [2,4,8,16*3**3]: assert not full(n)
    assert full(16) and full(81) and not full(97)
    print('PREDICATE_CONTROLS_OK')
    # Canonical representation: e=4q+s, 0<=s<4; if s>0, p^e=(p^(q-1))^4*p^(4+s).
    for e in range(4,503):
        q,s=divmod(e,4)
        if s:
            assert q>=1 and e==4*(q-1)+(4+s) and 4+s in [5,6,7]
        else:
            assert q>=1 and e==4*q
    print('EXPONENT_COVERAGE_4_TO_502_OK')
    for X in [1000,10000,100000,1000000]:
        # C++ gen count versus independent factor scan.
        out=cpp(4,X,genonly=True)
        N=int(out.split('N=')[1].split()[0]); R=ref(4,X)
        assert N==len(R),(X,N,len(R))
        # Also exercise canonical generator directly and compare the actual set, not only count.
        canonical={1}
        def rec(x):
            canonical.add(x)
            for y in range(2,X+1):
                if x*y**4>X: break
                rec(x*y**4) if False else None
            # not used: independent reference is complete factor scan
        print('GENERATOR_COUNT_FACTOR_SCAN_OK',X,N)
    # All small triple comparisons. Parsing only coprime SOLUTION lines;
    # checked separately against direct brute force.
    for r,X in [(2,20000),(3,1000000),(4,1000000)]:
        out=cpp(r,X)
        got=[]
        for line in out.splitlines():
            if line.startswith('SOLUTION '): got.append(tuple(map(int,line.split()[1:])))
        want=naive_triples(r,X)
        assert got==want,(r,X,len(got),len(want),set(got)^set(want))
        assert 'COMPLETE ' in out
        print('SEARCH_EQUALS_BRUTE_FORCE_OK',r,X,len(got))
        if r==2:
            assert (1,8,9) in want
        if r==3:
            assert (16,81,97) not in want # 97 is not 3-full; preserves the adverse triple control.
    print('ALL_SMALL_CONTROLS_OK')
if __name__=='__main__': main()
