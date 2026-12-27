#!/usr/bin/env python3
"""Export and exactly verify the full-lattice Shannon+ZY countermodel."""
import json
from itertools import combinations
import lattice_lp as l
import lattice_separate as sep


def exact_checks(h, verbose=True):
    assert len(h) == len(l.SPACES)
    zero = frozenset({0})
    assert h[l.INDEX[zero]] == 0
    for A in l.SPACES:
        assert h[l.INDEX[A]] == h[l.INDEX[l.swap_space(A)]]
        for B in l.SPACES:
            assert h[l.INDEX[join(A,B)]] >= h[l.INDEX[A]] if A < B else True
            assert h[l.INDEX[A]]+h[l.INDEX[B]] >= h[l.INDEX[l.join(A,B)]]+h[l.INDEX[A&B]]
    V1 = l.span_vectors([l.encode((1,0,0,0)),l.encode((0,1,0,0))])
    V2 = l.span_vectors([l.encode((0,0,1,0)),l.encode((0,0,0,1))])
    for A in [S for S in l.SPACES if S <= V1]:
        for B in [S for S in l.SPACES if S <= V2]:
            assert h[l.INDEX[l.join(A,B)]] == h[l.INDEX[A]]+h[l.INDEX[B]]
    for v in (l.encode((1,0,0,0)),l.encode((0,1,0,0)),l.encode((1,1,0,0))):
        assert h[l.INDEX[l.span_vectors([v])]] <= 1
    D = l.span_vectors([l.encode((1,-1,0,0))])
    assert h[l.INDEX[D]] == 2
    # All ZY instances, with U<V and X,Z the remaining ordered pair.
    count = 0
    min_rhs_minus_lhs = 10**9
    for iu,iv in combinations(range(len(sep.LINE_SPACES)),2):
        U,V = sep.LINE_SPACES[iu],sep.LINE_SPACES[iv]
        for iz in range(len(sep.LINE_SPACES)):
            if iz in (iu,iv):
                continue
            Z = sep.LINE_SPACES[iz]
            for ix in range(len(sep.LINE_SPACES)):
                if ix in (iu,iv,iz):
                    continue
                residual = -sum(c*h[s] for s,c in l.zy_terms(U,V,Z,sep.LINE_SPACES[ix]))
                min_rhs_minus_lhs = min(min_rhs_minus_lhs,residual)
                count += 1
    assert min_rhs_minus_lhs >= 0
    if verbose:
        print('exact Shannon/independence/swap checks passed')
        print('ZY instances',count,'minimum RHS-LHS',min_rhs_minus_lhs)
        print('controlled entropies <= 1; target = 2')


def join(A,B):
    return l.join(A,B)


if __name__ == '__main__':
    objective,res,additional = sep.run(2,5)
    assert objective == 2
    h = [int(round(x)) for x in res.x]
    assert all(abs(x-y)<1e-7 for x,y in zip(res.x,h))
    exact_checks(h)
    with open('zy_certificate.json','w') as f:
        json.dump({'field':3,'dimension':4,'space_count':len(h),'h':h},f,
                  separators=(',',':'))
        f.write('\n')
    print('wrote zy_certificate.json')
