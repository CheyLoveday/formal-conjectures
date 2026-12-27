#!/usr/bin/env python3
"""Full F_3^4 two-copy subspace-lattice entropy LP.

The 40 lines are all projective linear forms on (X1,Y1,X2,Y2); the 212
subspaces represent every joint collection of such forms.  This avoids a
2^40 subset LP: functional determinacy identifies the joint entropy of a
collection with the entropy of its linear span.
"""
from itertools import product, combinations
from functools import lru_cache
import numpy as np
from scipy.sparse import coo_matrix
from scipy.optimize import linprog

P = 3
DIM = 4
VECTORS = list(range(P**DIM))


def digits(v):
    return tuple((v//(P**i)) % P for i in range(DIM))


def encode(ds):
    return sum((d % P)*P**i for i,d in enumerate(ds))


def addv(a,b,scale=1):
    return encode(tuple((x+scale*y) % P for x,y in zip(digits(a),digits(b))))


def canonical(v):
    ds = digits(v)
    first = next(d for d in ds if d)
    inv = 1 if first == 1 else 2  # only used at p=3
    return encode(tuple((inv*d) % P for d in ds))


LINES = sorted({canonical(v) for v in VECTORS if v})
LINE_VECTORS = {l: digits(l) for l in LINES}


def span_vectors(vectors):
    out = {0}
    for v in vectors:
        if not v or v in out:
            continue
        old = list(out)
        out.update(addv(a,v,t) for a in old for t in (1,2))
    return frozenset(out)


def build_spaces():
    """Enumerate reduced row-echelon bases, hence every subspace once."""
    spaces = {frozenset({0})}
    for rank in range(1,DIM+1):
        for pivots in combinations(range(DIM),rank):
            free = [(i,j) for i in range(rank) for j in range(DIM)
                    if j > pivots[i] and j not in pivots]
            for values in product(range(P),repeat=len(free)):
                rows = [[0]*DIM for _ in range(rank)]
                for i,p in enumerate(pivots):
                    rows[i][p] = 1
                for (i,j),value in zip(free,values):
                    rows[i][j] = value
                spaces.add(span_vectors(encode(row) for row in rows))
    return sorted(spaces,key=lambda S:(len(S),sorted(S)))


SPACES = build_spaces()
INDEX = {S:i for i,S in enumerate(SPACES)}


@lru_cache(None)
def join(A,B):
    return span_vectors(list(A|B))


@lru_cache(None)
def line_join(lines):
    return span_vectors(lines)


def swap_vec(v):
    a,b,c,d = digits(v)
    return encode((c,d,a,b))


def swap_space(S):
    return frozenset(swap_vec(v) for v in S)


def entropy_terms_for_mask(lines):
    return [(INDEX[line_join(lines)],1)]


def mi_terms(A,B,C=frozenset({0})):
    # A,B,C are subspaces; return I(A;B|C) in entropy coordinates.
    return [(INDEX[join(A,C)],1),(INDEX[join(B,C)],1),
            (INDEX[join(A,join(B,C))],-1),(INDEX[C],-1)]


def combine_terms(term_groups):
    out = {}
    for terms,w in term_groups:
        for s,c in terms:
            out[s] = out.get(s,0)+w*c
    return [(s,c) for s,c in out.items() if c]


def zy_terms(U,V,Z,X):
    return combine_terms([
        (mi_terms(U,V),2),(mi_terms(Z,X),-1),
        (mi_terms(Z,join(U,V)),-1),(mi_terms(U,V,Z),-3),
        (mi_terms(U,V,X),-1)])


def mmrv_terms(U,V,Z,Xs):
    n = len(Xs)
    groups = [(mi_terms(U,V),n),(mi_terms(U,V,Z),-n),
              (mi_terms(join(U,V),Z),-1)]
    XM = frozenset({0})
    for X in Xs:
        groups.append((mi_terms(U,V,X),-1))
        groups.append(([(INDEX[X],1)],-1))
        XM = join(XM,X)
    groups.append(([(INDEX[XM],1)],1))
    return combine_terms(groups)


def solve(additional=(),verbose=True):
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
    zero = frozenset({0})
    add([(INDEX[zero],1)],equality=True)
    for A in SPACES:
        for B in SPACES:
            if A < B:
                add([(INDEX[B],-1),(INDEX[A],1)])
            add([(INDEX[A],-1),(INDEX[B],-1),
                 (INDEX[join(A,B)],1),(INDEX[A&B],1)])
    V1 = span_vectors([encode((1,0,0,0)),encode((0,1,0,0))])
    V2 = span_vectors([encode((0,0,1,0)),encode((0,0,0,1))])
    subs1 = [S for S in SPACES if S <= V1]
    subs2 = [S for S in SPACES if S <= V2]
    for A in subs1:
        for B in subs2:
            add([(INDEX[join(A,B)],1),(INDEX[A],-1),(INDEX[B],-1)],equality=True)
    for A in SPACES:
        add([(INDEX[A],1),(INDEX[swap_space(A)],-1)],equality=True)
    for v in (encode((1,0,0,0)),encode((0,1,0,0)),encode((1,1,0,0))):
        add([(INDEX[span_vectors([v])],1)],1)
    for terms,b,equality in additional:
        add(terms,b,equality)
    A = coo_matrix((data,(ri,ci)),shape=(len(rhs),len(SPACES))).tocsr()
    c = np.zeros(len(SPACES));c[INDEX[span_vectors([encode((1,-1,0,0))])]] = -1
    res = linprog(c,A_ub=A,b_ub=np.array(rhs),bounds=[(None,None)]*len(SPACES),method='highs')
    if not res.success:
        raise RuntimeError(res.message)
    if verbose:
        print('lines',len(LINES),'spaces',len(SPACES),'rows',len(rhs),
              'objective',-res.fun,'values',sorted(set(np.round(res.x,8))))
    return -res.fun,res


if __name__ == '__main__':
    print('space counts by rank',{r:sum(len(S)==P**r for S in SPACES) for r in range(5)})
    solve()
