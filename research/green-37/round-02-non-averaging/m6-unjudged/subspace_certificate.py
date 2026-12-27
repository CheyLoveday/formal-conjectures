#!/usr/bin/env python3
"""Exact checks for a non-entropic subspace countermodel to entropy LPs."""
from itertools import combinations, permutations
from functools import lru_cache
import sympy as sp
from functional_zy_lp import BASE, CROSS, OPTIONAL, mi_terms, zy_terms, mmrv_terms

V1_ZERO = (0,0)
D = ((1,-1,0,0),(0,0,1,-1))


class Score:
    def __init__(self,vectors):
        self.vectors = list(vectors)
        self.n = len(vectors)

    @lru_cache(None)
    def basis(self,s):
        rows = [self.vectors[i] for i in range(self.n) if s>>i&1]
        if not rows:
            return ()
        M = sp.Matrix(rows)
        return tuple(tuple(col[i, 0] for i in range(4))
                     for col in M.T.columnspace())

    @lru_cache(None)
    def rank(self,s):
        return len(self.basis(s))

    @lru_cache(None)
    def contains(self,s,v):
        if not self.basis(s):
            return False
        M = sp.Matrix(list(self.basis(s)))
        return M.rank() == sp.Matrix(list(self.basis(s))+[v]).rank()

    @lru_cache(None)
    def intersection_rank(self,s,copy):
        B = sp.Matrix(list(self.basis(s))).T if self.basis(s) else sp.zeros(4,0)
        if not B.cols:
            return 0
        # Coefficients c for which the other copy's coordinates vanish.
        Q = B[2:4,:] if copy == 1 else B[0:2,:]
        P = B[0:2,:] if copy == 1 else B[2:4,:]
        ns = Q.nullspace()
        return 0 if not ns else (P*sp.Matrix.hstack(*ns)).rank()

    @lru_cache(None)
    def exceptional(self,s,copy):
        return int(self.intersection_rank(s,copy) == 1 and
                   self.contains(s,D[copy-1]))

    def h(self,s):
        return min(4, self.rank(s)+self.exceptional(s,1)+self.exceptional(s,2))

    def value(self,terms):
        return sum(c*self.h(s) for s,c in terms)

    def check(self,mmrv_order=3):
        n = self.n
        assert self.h(0) == 0
        assert self.h(1) == self.h(2) == self.h(4) == 1
        assert self.h(8) == 2
        counts = {'monotone':0,'cmi':0,'zy':0,'mmrv':0}
        minres = {k:10**9 for k in counts}
        for i in range(n):
            for C in range(1<<n):
                if not C>>i&1:
                    r = self.h(C|1<<i)-self.h(C)
                    minres['monotone'] = min(minres['monotone'],r)
                    counts['monotone'] += 1
        for i,j in combinations(range(n),2):
            for C in range(1<<n):
                if not C&((1<<i)|(1<<j)):
                    r = self.h(C|1<<i)+self.h(C|1<<j)-self.h(C)-self.h(C|1<<i|1<<j)
                    minres['cmi'] = min(minres['cmi'],r)
                    counts['cmi'] += 1
        for u,v,z,x in permutations(range(n),4):
            r = -self.value(zy_terms(1<<u,1<<v,1<<z,1<<x))
            minres['zy'] = min(minres['zy'],r)
            counts['zy'] += 1
        if mmrv_order:
            for u,v in combinations(range(n),2):
                for z in range(n):
                    if z in (u,v):
                        continue
                    rest = [i for i in range(n) if i not in (u,v,z)]
                    for xs in combinations(rest,mmrv_order):
                        r = -self.value(mmrv_terms(1<<u,1<<v,1<<z,
                                                  tuple(1<<x for x in xs)))
                        minres['mmrv'] = min(minres['mmrv'],r)
                        counts['mmrv'] += 1
        else:
            minres.pop('mmrv');counts.pop('mmrv')
        return counts,minres


if __name__ == '__main__':
    import sys,time
    extra = int(sys.argv[1]) if len(sys.argv)>1 else 2
    order = int(sys.argv[2]) if len(sys.argv)>2 else 3
    vectors = BASE+CROSS[:extra]+OPTIONAL[:max(0,extra-2)]
    model = Score(vectors)
    t=time.time()
    print('n',model.n,'order',order)
    print(model.check(order))
    print('seconds',time.time()-t)
