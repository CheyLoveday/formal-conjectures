#!/usr/bin/env python3
"""Independent small-bound audit for transfer_lifted_seed_search.cpp."""
import hashlib, math, struct, sys

def factor_exponents(n):
    f={}
    p=2
    while p*p<=n:
        while n%p==0:
            f[p]=f.get(p,0)+1;n//=p
        p+=1 if p==2 else 2
    if n>1:f[n]=f.get(n,0)+1
    return f

def full_factor(n,r):
    return n==1 or (n>1 and all(e>=r for e in factor_exponents(n).values()))

def generated(bound, exponents):
    vals={1}
    def rec(i,cur):
        if i==len(exponents):return
        e=exponents[i];v=1
        while True:
            pw=v**e
            if cur*pw>bound:break
            vals.add(cur*pw)
            rec(i+1,cur*pw)
            v+=1
        rec(i+1,cur)
    rec(0,1)
    return vals

def liftable(bound):
    f4=generated(bound,(4,5,6,7))
    ans=set(f4)
    for m in f4:
        if m&1:
            if 4*m<=bound:ans.add(4*m)
            if 8*m<=bound:ans.add(8*m)
    return sorted(ans)

def seed_rows(bound):
    p2=generated(2*bound,(2,3))
    vals=liftable(bound);rows=[];pairs=0
    for i,a in enumerate(vals):
        for b in vals[i+1:]:
            pairs+=1
            if (a&1)==(b&1):continue
            c=a+b
            if c not in p2 or math.gcd(a,b)!=1:continue
            d=b-a
            rows.append((a,b,c,d,int(d in p2)))
    return vals,p2,pairs,rows

def digest(vals):
    h=hashlib.sha256()
    for x in sorted(vals):h.update(struct.pack('<Q',x))
    return h.hexdigest()

def compare_native(rows,path):
    expected=[r for r in (tuple(map(int,l.split())) for l in open(path) if not l.startswith('#'))]
    assert rows==expected,(rows,expected)
    return len(expected)

def main():
    for n,want in [(1,True),(16,True),(81,True),(2**4*3**5,True),
                   (2,False),(4,False),(8,False),(2**4*3**3,False)]:
        got=full_factor(n,4);assert got==want,(n,got,want)
        print('PREDICATE_CONTROL',n,got)
    assert full_factor(16,4) and full_factor(81,4) and not full_factor(97,4)
    assert 16+81==97
    print('TRIPLE_CONTROL (16,81,97) two summands pass; sum fails: PASS')
    for r in (2,3,4):
        g=generated(200000,tuple(range(r,2*r)))
        brute={n for n in range(1,200001) if full_factor(n,r)}
        assert g==brute,(r,len(g),len(brute),sorted(g^brute)[:10])
        print('FACTOR_GENERATOR_AUDIT',r,'bound=200000','count',len(g),'sha256',digest(g),'PASS')
        if r==4:
            for e in range(4,41):
                n=2**e
                assert n in generated(n,(4,5,6,7))
            print('EXPONENT_SIGNATURE_CONTROLS e=4..40 at n=2^e: PASS')
    for bound,path in [(100000000,'results/transfer-lifted-seeds-B1e8.txt'),
                       (10000000000,'results/transfer-lifted-seeds-B1e10.txt')]:
        vals,p2,pairs,rows=seed_rows(bound)
        f4=generated(bound,(4,5,6,7))
        assert vals==sorted(set(f4)|{k*m for m in f4 if m&1 for k in (4,8) if k*m<=bound})
        print('UNPRUNED_SCAN','B',bound,'liftable',len(vals),'f4',len(f4),'powerful',len(p2),
              'all_unordered_distinct_pairs',pairs,'coprime_powerful_sum_seeds',len(rows),
              'transfer_witnesses',sum(r[-1] for r in rows),'seed_sha256',
              hashlib.sha256(''.join(' '.join(map(str,r))+'\n' for r in rows).encode()).hexdigest())
        compare_native(rows,path)
        print('NATIVE_EXACT_LIST_MATCH',path,'PASS')
    print('ALL_AUDITS_PASS')

if __name__=='__main__':main()
