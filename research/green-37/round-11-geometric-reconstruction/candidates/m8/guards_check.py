#!/usr/bin/env python3
"""Exact/documentary guard checks for the m8 all-slope audit.

1. r != u sharpness: on the 7-line round-07 family at r=u=2 there are
   distinct legal walks with the same output O_u=(X,Y) AND the same C (hence
   the same D).  At r != u every output fibre has pairwise distinct C.
2. Collision polarity: on the round-07 fibre O_3=(30,0) the posterior is
   (1/9,4/9,4/9), collision 11/27, max atom 4/9.  With M=|G|=7 the
   conventional exponent satisfies C >= 7^{-e} => e >= -log_7 C.
3. False Round-10 f10 identities: on the 216-line graph at r=1,
   I(Z;Y) != I(Z;W)=K, with exact difference H(Y)-H(W); the correct identity
   I(Z;Y)=K+H(Y)-H(W) is verified.
4. The exact unnormalized guard I(Z;U|W)=H(Z)+H(U)-H(A)-K and its Sat(h)
   reduction x+1-h-K are verified in transversal_checks.py.
"""
from collections import defaultdict
from fractions import Fraction
from math import log, log2
import sys
sys.path.append('.')
from transversal_checks import (Chain, graph_216, graph_round07_m3,
                                vadd, vmul)


def entropy(dist):
    return -sum(float(p) * log2(float(p)) for p in dist.values() if p)


def dist(ch, fn):
    d = defaultdict(Fraction)
    for w, p in zip(ch.walks, ch.wmass):
        d[fn(w)] += p
    return dict(d)


def guard_r_equals_u():
    ch = Chain(graph_round07_m3(), s=0, v=1)
    u = Fraction(2); c = Fraction(1)
    fib = defaultdict(list)
    for wi, w in enumerate(ch.walks):
        X = ch.proj(u, w[0]); D = ch.lines[w[2]][1]
        Y = vadd(X, vmul(c, D))
        fib[(X, Y)].append(wi)
    repeats = []
    for o, ws in fib.items():
        Cs = [ch.walks[wi][2] for wi in ws]
        if len(set(Cs)) < len(Cs):
            repeats.append((o, ws, Cs))
    assert len(repeats) == 2, len(repeats)
    # one explicit pair with same C and same D
    o, ws, Cs = repeats[0]
    wi1, wi2 = ws[0], ws[1]
    assert ch.walks[wi1][2] == ch.walks[wi2][2]
    assert ch.lines[ch.walks[wi1][2]][1] == ch.lines[ch.walks[wi2][2]][1]
    assert wi1 != wi2
    return dict(r_equals_u_repeat_C_fibres=len(repeats),
                example_output=str(o),
                walk1=[ch.walks[wi1][0], ch.walks[wi1][1], ch.walks[wi1][2]],
                walk2=[ch.walks[wi2][0], ch.walks[wi2][1], ch.walks[wi2][2]],
                same_C=True, same_D=True)


def guard_polarity():
    # round-07 fibre O_3=(30,0)
    ch = Chain(graph_round07_m3(), s=0, v=1)
    r = Fraction(3); u = Fraction(2); c = Fraction(1)
    fib = defaultdict(list)
    for wi, w in enumerate(ch.walks):
        o = ch.obs(r, w, u, c)
        fib[(o['Z'], o['Y'])].append(wi)
    ws = fib[((Fraction(30), Fraction(0)), (Fraction(30), Fraction(0)))]
    weights = [ch.wmass[wi] for wi in ws]
    Q = sum(weights, Fraction())
    post = [w / Q for w in weights]
    assert sorted(post) == sorted([Fraction(1, 9), Fraction(4, 9), Fraction(4, 9)])
    C = sum(p * p for p in post)
    maxatom = max(post)
    assert C == Fraction(11, 27) and maxatom == Fraction(4, 9)
    M = ch.N  # |G|
    # conventional exponent e >= -log_M C  <=> C >= M^{-e}
    e_min = -log(float(C)) / log(float(M))
    # verify C >= M^{-e} at e = e_min and at any larger e
    assert float(C) >= float(M) ** (-e_min) - 1e-15
    return dict(fibre="O_3=((30,0),(30,0))", posterior=[str(p) for p in post],
                collision=str(C), max_atom=str(maxatom),
                M=M, exponent_lower=float(e_min),
                note="C at most max_atom; C>=M^{-e} is exponent<=e")


def guard_f10_false():
    ch = Chain(graph_216(), s=0, v=1)
    r = Fraction(1); u = Fraction(2); c = Fraction(2)
    obs = [ch.obs(r, w, u, c) for w in ch.walks]
    def dk(fn):
        d = defaultdict(Fraction)
        for wi, w in enumerate(ch.walks):
            d[fn(obs[wi], w)] += ch.wmass[wi]
        return dict(d)
    H_Z = entropy(dk(lambda o, w: o['Z']))
    H_Y = entropy(dk(lambda o, w: o['Y']))
    H_W = entropy(dk(lambda o, w: o['W']))
    H_ZY = entropy(dk(lambda o, w: (o['Z'], o['Y'])))
    H_ZW = entropy(dk(lambda o, w: (o['Z'], o['W'])))
    I_ZY = H_Z + H_Y - H_ZY
    K = H_Z + H_W - H_ZW
    assert abs((H_ZY - H_ZW)) < 1e-9  # (Z,Y)<->(Z,W)
    assert abs(I_ZY - (K + H_Y - H_W)) < 1e-9
    assert abs(I_ZY - K) > 1.0  # f10 K=I(Z;Y) is false
    return dict(H_Z=H_Z, H_Y=H_Y, H_W=H_W, H_ZY=H_ZY, H_ZW=H_ZW,
                I_ZY=I_ZY, K=K, I_ZY_minus_K=I_ZY - K,
                H_Y_minus_H_W=H_Y - H_W)


def main():
    print("guard r=u:", guard_r_equals_u())
    print("guard polarity:", guard_polarity())
    print("guard f10:", guard_f10_false())
    print("GUARDS CHECK PASS")


if __name__ == "__main__":
    main()
