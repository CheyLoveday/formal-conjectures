#!/usr/bin/env python3
"""Shannon/Zhang--Yeung LP on linear forms of two independent copies."""
from itertools import combinations, permutations
from functools import lru_cache
from fractions import Fraction
import numpy as np
from scipy.sparse import coo_matrix
from scipy.optimize import linprog

BASE = [
    (1,0,0,0), (0,1,0,0), (1,1,0,0), (1,-1,0,0),
    (0,0,1,0), (0,0,0,1), (0,0,1,1), (0,0,1,-1),
]
CROSS = [(1,0,0,-1), (0,-1,1,0)]
OPTIONAL = [(0,1,0,-1), (1,1,-1,-1), (1,-1,-1,1)]


def swap_vec(v):
    a,b,c,d = v
    return (c,d,a,b)


def rref(vectors):
    rows = [[Fraction(x) for x in v] for v in vectors]
    rank = 0
    for col in range(4):
        pivot = next((i for i in range(rank, len(rows)) if rows[i][col]), None)
        if pivot is None:
            continue
        rows[rank], rows[pivot] = rows[pivot], rows[rank]
        q = rows[rank][col]
        rows[rank] = [x/q for x in rows[rank]]
        for i in range(len(rows)):
            if i != rank and rows[i][col]:
                q = rows[i][col]
                rows[i] = [x-q*y for x,y in zip(rows[i], rows[rank])]
        rank += 1
    return rank


def mi_terms(a,b,cond=0):
    return [(a|cond,1),(b|cond,1),(a|b|cond,-1),(cond,-1)]


def zy_terms(u,v,z,x):
    t = {}
    def add(terms,w=1):
        for s,c in terms:
            t[s] = t.get(s,0)+w*c
    add(mi_terms(u,v),2)
    add(mi_terms(z,x),-1)
    add(mi_terms(z,u|v),-1)
    add(mi_terms(u,v,z),-3)
    add(mi_terms(u,v,x),-1)
    return [(s,c) for s,c in t.items() if c]


def mmrv_terms(u,v,z,xs):
    """LHS-RHS of the MMRV inequality, with n=len(xs) >= 2."""
    n = len(xs)
    t = {}
    def add(terms,w=1):
        for s,c in terms:
            t[s] = t.get(s,0)+w*c
    add(mi_terms(u,v),n)
    add(mi_terms(u,v,z),-n)
    xm = 0
    for x in xs:
        add(mi_terms(u,v,x),-1)
        add([(x,1)],-1)
        xm |= x
    add([(xm,1)],1)
    add(mi_terms(u|v,z),-1)
    return [(s,c) for s,c in t.items() if c]


class FunctionalLP:
    def __init__(self, vectors):
        self.vectors = list(vectors)
        self.n = len(vectors)
        self.swaps = []
        for v in vectors:
            w = swap_vec(v)
            matches = [j for j,u in enumerate(vectors)
                       if u == w or u == tuple(-x for x in w)]
            assert len(matches) == 1, (v,w,matches)
            self.swaps.append(matches[0])
        self.pure = []
        for v in vectors:
            self.pure.append(1 if not any(v[2:]) else 2 if not any(v[:2]) else 0)

    def swap(self,s):
        out = 0
        for i,j in enumerate(self.swaps):
            if s>>i&1:
                out |= 1<<j
        return out

    @lru_cache(None)
    def closure(self,s):
        ids = [i for i in range(self.n) if s>>i&1]
        rank = rref([self.vectors[i] for i in ids]) if ids else 0
        out = s
        for j,v in enumerate(self.vectors):
            if not s>>j&1:
                newrank = rref([self.vectors[i] for i in ids]+[v])
                if newrank == rank:
                    out |= 1<<j
        return out

    def solve(self,use_zy=True,verbose=False,mmrv_order=0):
        n = self.n
        ri,ci,data,rhs = [],[],[],[]
        def add(terms,b=0,equality=False):
            for sign in ((1,-1) if equality else (1,)):
                r = len(rhs)
                accum = {}
                for s,c in terms:
                    accum[s] = accum.get(s,0)+sign*c
                for s,c in accum.items():
                    if c:
                        ri.append(r);ci.append(s);data.append(c)
                rhs.append(sign*b)
        add([(0,1)],equality=True)
        for i in range(n):
            for C in range(1<<n):
                if not C>>i&1:
                    add([(C|1<<i,-1),(C,1)])
        for i,j in combinations(range(n),2):
            for C in range(1<<n):
                if not C&((1<<i)|(1<<j)):
                    add([(C|1<<i,-1),(C|1<<j,-1),
                         (C,1),(C|1<<i|1<<j,1)])
        for s in range(1<<n):
            cl = self.closure(s)
            if cl != s:
                add([(s,1),(cl,-1)],equality=True)
            sw = self.swap(s)
            if sw != s:
                add([(s,1),(sw,-1)],equality=True)
            kinds = {self.pure[i] for i in range(n) if s>>i&1}
            if 0 not in kinds and kinds == {1,2}:
                left = sum(1<<i for i in range(n)
                           if s>>i&1 and self.pure[i] == 1)
                right = s^left
                add([(s,1),(left,-1),(right,-1)],equality=True)
        for s in (1,2,4):
            add([(s,1)],1)
        if use_zy:
            for u,v,z,x in permutations(range(n),4):
                add(zy_terms(1<<u,1<<v,1<<z,1<<x))
        if mmrv_order >= 2:
            for u,v in combinations(range(n),2):
                for z in range(n):
                    if z in (u,v):
                        continue
                    rest = [i for i in range(n) if i not in (u,v,z)]
                    for xs in combinations(rest,mmrv_order):
                        add(mmrv_terms(1<<u,1<<v,1<<z,
                                       tuple(1<<x for x in xs)))
        A = coo_matrix((data,(ri,ci)),shape=(len(rhs),1<<n)).tocsr()
        c = np.zeros(1<<n);c[8] = -1
        res = linprog(c,A_ub=A,b_ub=np.array(rhs),
                      bounds=[(None,None)]*(1<<n),method='highs')
        if not res.success:
            raise RuntimeError(res.message)
        if verbose:
            print('n',n,'rows',len(rhs),'nnz',A.nnz,'objective',-res.fun)
            for i,v in enumerate(self.vectors):
                print(i,v,res.x[1<<i])
        return -res.fun,res


if __name__ == '__main__':
    import sys,time
    extra = int(sys.argv[1]) if len(sys.argv)>1 else 2
    use_zy = bool(int(sys.argv[2])) if len(sys.argv)>2 else True
    mmrv_order = int(sys.argv[3]) if len(sys.argv)>3 else 0
    vectors = BASE + CROSS[:extra] + OPTIONAL[:max(0,extra-2)]
    model = FunctionalLP(vectors)
    t=time.time()
    print('vectors',vectors)
    label = f'MMRV-{mmrv_order}' if mmrv_order else 'ZY' if use_zy else 'Shannon'
    print(label,model.solve(use_zy,True,mmrv_order)[0],
          'seconds',time.time()-t)
