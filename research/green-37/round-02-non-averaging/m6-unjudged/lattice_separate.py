#!/usr/bin/env python3
"""Separation loop for ZY/MMRV constraints on the full F_3^4 lattice."""
from itertools import combinations, permutations
import time
import lattice_lp as l

LINE_SPACES = [l.span_vectors([v]) for v in l.LINES]


def violations(h, order=2, limit=20000):
    """Return violated inequalities, using U<V and distinct other variables."""
    out = []
    best = (0,None)
    for iu,iv in combinations(range(len(LINE_SPACES)),2):
        U,V = LINE_SPACES[iu],LINE_SPACES[iv]
        rest_z = [i for i in range(len(LINE_SPACES)) if i not in (iu,iv)]
        for iz in rest_z:
            Z = LINE_SPACES[iz]
            rest_x = [i for i in rest_z if i != iz]
            if order == 2:
                for ix in rest_x:
                    terms = l.zy_terms(U,V,Z,LINE_SPACES[ix])
                    value = sum(c*h[s] for s,c in terms)
                    if value > best[0]:
                        best = (value,(iu,iv,iz,ix))
                    if value > 1e-7:
                        out.append((value,terms,(iu,iv,iz,ix)))
                        if len(out) >= limit:
                            return out,best
            else:
                for xs in combinations(rest_x,order):
                    terms = l.mmrv_terms(U,V,Z,tuple(LINE_SPACES[i] for i in xs))
                    value = sum(c*h[s] for s,c in terms)
                    if value > best[0]:
                        best = (value,(iu,iv,iz,xs))
                    if value > 1e-7:
                        out.append((value,terms,(iu,iv,iz,xs)))
                        if len(out) >= limit:
                            return out,best
    return out,best


def run(order=2,rounds=5):
    additional = []
    for iteration in range(rounds):
        t=time.time()
        objective,res = l.solve(additional,verbose=True)
        found,best = violations(res.x,order)
        print('iteration',iteration,'order',order,'objective',objective,
              'violations',len(found),'largest',best,'seconds',time.time()-t,flush=True)
        if not found:
            return objective,res,additional
        # Add the largest violated cuts first.
        found.sort(key=lambda x:x[0],reverse=True)
        additional.extend((terms,0,False) for value,terms,witness in found)
    return objective,res,additional


if __name__ == '__main__':
    import sys
    order = int(sys.argv[1]) if len(sys.argv)>1 else 2
    rounds = int(sys.argv[2]) if len(sys.argv)>2 else 5
    run(order,rounds)
