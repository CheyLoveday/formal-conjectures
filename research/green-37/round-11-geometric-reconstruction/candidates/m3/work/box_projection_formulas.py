#!/usr/bin/env python3
"""
Exact projection cardinalities of the rational box S_{H,L} inside the m2 locus.
S_{H,L} = {0,...,H} x {0,...,L}^4 for (l,m,n,a,b).

Checks the exact formulas:
 |S|     = (H+1)(L+1)^4
 |P_0|   = (H+1)(L+1)^2
 |P_2|   = (L+1)^4
 (L+1)^2(H+1) <= |P_1| <= (L+1)^2(H+1+2 L^2)
 and, when H >= 2L, equality |P_1|=(L+1)^2(H+1+2L^2).
 For all t not in {0,1,2}, P_t is injective on S_{H,L}: |P_t|=|S|.
Also verifies balanced box H=L^2: |P_1|=(L+1)^2(3L^2+1) for 2<=L<=6.
"""
from collections import defaultdict

def cardinalities(H,L,slopes):
    counts={s:set() for s in slopes}
    for l in range(H+1):
      for m in range(L+1):
        for n in range(L+1):
          for a in range(L+1):
            for b in range(L+1):
              p0=(0,0,2*l,2*m,2*n)
              dd=(2*a,2*b,-l+2*a*m+2*b*n,-2*m,-2*n)
              for (p,q) in slopes:
                counts[(p,q)].add(tuple(q*p0[i]+p*dd[i] for i in range(5)))
    N=(H+1)*(L+1)**4
    return N,{s:len(v) for s,v in counts.items()}

if __name__=='__main__':
    print("=== balanced box H=L^2, exact projection cardinality formulas ===")
    slopes=[(0,1),(1,1),(2,1),(-1,1),(3,1),(1,2),(5,2),(1,3),(4,3)]
    for L in range(2,7):
        H=L*L
        N,st=cardinalities(H,L,slopes)
        assert st[(0,1)]==(H+1)*(L+1)**2
        assert st[(2,1)]==(L+1)**4
        assert st[(1,1)]==(L+1)**2*(3*L*L+1)
        for s in slopes[3:]:
            assert st[s]==N
        print(f"L={L} H={H} N={N} |P0|={st[(0,1)]} |P1|={st[(1,1)]} |P2|={st[(2,1)]} generic={st[slopes[3]]}")
    print("=== rectangular boxes: bounds and equality when H>=2L ===")
    for (H,L) in [(1,1),(2,2),(4,2),(5,3),(6,3),(9,4),(20,3),(8,3)]:
        N,st=cardinalities(H,L,[(0,1),(1,1),(2,1),(3,1)])
        assert st[(0,1)]==(H+1)*(L+1)**2
        assert st[(2,1)]==(L+1)**4
        lo=(L+1)**2*(H+1); hi=(L+1)**2*(H+1+2*L*L)
        assert lo<=st[(1,1)]<=hi, (H,L,st[(1,1)],lo,hi)
        if H>=2*L:
            assert st[(1,1)]==hi, (H,L,st[(1,1)],hi)
        assert st[(3,1)]==N
        print(f"H={H} L={L} N={N} |P1|={st[(1,1)]} bounds=[{lo},{hi}] eq={H>=2*L}")
    print("=== raw box H=L exact values (Corollary 2.3) ===")
    for L in range(2,7):
        N,st=cardinalities(L,L,[(0,1),(1,1),(2,1),(3,1)])
        assert st[(0,1)]==(L+1)**3 and st[(2,1)]==(L+1)**4 and st[(3,1)]==N
        print(f"raw L=H={L}: N={N} |P0|={st[(0,1)]} |P1|={st[(1,1)]} |P2|={st[(2,1)]} generic={st[(3,1)]}")
    print("=== gap lemma for the P_1 formula ===")
    # For fixed a,b in [0,L], consecutive values of {a m + b n : 0<=m,n<=L}
    # differ by at most L (checked for L<=39); hence for H>=2L the H+1 values
    # of l/2 move by intervals of length H/2>=L and leave no half-integer gap.
    for L in range(1,40):
        for a in range(L+1):
            for b in range(L+1):
                vals=sorted({a*m+b*n for m in range(L+1) for n in range(L+1)})
                gaps=[vals[i+1]-vals[i] for i in range(len(vals)-1)] or [0]
                assert max(gaps)<=L, (L,a,b,max(gaps))
    print("gap <= L verified for all 1<=L<=39 and 0<=a,b<=L")
    print("ALL BOX PROJECTION FORMULA CHECKS PASSED")
