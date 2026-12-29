#!/usr/bin/env python3
"""Exact finite control for Proposition R.1 (tensor product of genuine chains).

Builds two small rational direction-unique graphs, their genuine three-line
walk laws, their product graph, and verifies:
  * direction uniqueness and projection-cardinality multiplicativity;
  * exact rational product factorisation of walk weights;
  * additivity of entropies of (U,V), Y, O_r and Q=H(X,V) (float cross-check
    with exact weights);
  * Q_product(s;u,v) = Q1(s;u,v)+Q2(s;u,v) on the tested triple.
Not an asymptotic graph and not a Green-37 counterexample.
"""
import math
from fractions import Fraction
from collections import defaultdict

s, v, u, r = Fraction(0), Fraction(1), Fraction(2), Fraction(3)
c = Fraction(1)

G1 = [(Fraction(0), Fraction(1)), (Fraction(1), Fraction(2)), (Fraction(2), Fraction(4)), (Fraction(3), Fraction(5))]
G2 = [(Fraction(0), Fraction(3)), (Fraction(1), Fraction(1)), (Fraction(2), Fraction(5)), (Fraction(4), Fraction(2))]


def Pt(line, t):
    # line is either (a,d) or a product tuple of lines; directions may be tuples
    if isinstance(line[0], tuple):
        return tuple(Pt(g, t) for g in line)
    a, d = line
    return a + t * d


def direction(line):
    if isinstance(line[0], tuple):
        return tuple(direction(g) for g in line)
    return line[1]


def check_graph(G):
    assert len({direction(g) for g in G}) == len(G), 'directions not unique'



def add_val(x, y):
    if isinstance(x, tuple):
        return tuple(add_val(a, b) for a, b in zip(x, y))
    return x + y


def scale_val(y, factor):
    if isinstance(y, tuple):
        return tuple(scale_val(a, factor) for a in y)
    return factor * y


def chain(G):
    check_graph(G)
    N = len(G)
    by_s = defaultdict(list)
    by_v = defaultdict(list)
    for g in G:
        by_s[Pt(g, s)].append(g)
        by_v[Pt(g, v)].append(g)
    walks = []
    for B in G:
        fs = by_s[Pt(B, s)]
        fv = by_v[Pt(B, v)]
        w = Fraction(1, N * len(fs) * len(fv))
        for A in fs:
            for C in fv:
                walks.append((A, B, C, w))
    assert sum(w for *_, w in walks) == 1
    return walks


def H_from_weights(mass):
    tot = sum(mass.values())
    return -sum(float(p / tot) * math.log(float(p / tot)) for p in mass.values() if p > 0)


def entropy_of_function(G, walks, fn):
    mass = defaultdict(Fraction)
    for A, B, C, w in walks:
        mass[fn(A, B, C)] += w
    return H_from_weights(mass), mass


def Q_value(G, walks, ss, uu, vv, cc):
    # H(X,V): X=P_u(A), V=P_v(B)
    massX = defaultdict(Fraction)
    massXV = defaultdict(Fraction)
    for A, B, C, w in walks:
        x = Pt(A, uu)
        vvval = Pt(B, vv)
        massX[x] += w
        massXV[(x, vvval)] += w
    return H_from_weights(massXV)


def main():
    check_graph(G1)
    check_graph(G2)
    w1 = chain(G1)
    w2 = chain(G2)

    # product graph in direct sum
    Gprod = [(g1, g2) for g1 in G1 for g2 in G2]
    dirs = [direction(g) for g in Gprod]
    assert len(set(dirs)) == len(Gprod) == len(G1) * len(G2)

    # projection cardinality multiplicativity
    for t in [Fraction(0), Fraction(1), Fraction(2), Fraction(3), Fraction(-2, 3)]:
        p1 = {Pt(g, t) for g in G1}
        p2 = {Pt(g, t) for g in G2}
        pp = {(Pt(g1, t), Pt(g2, t)) for g1, g2 in Gprod}
        assert len(pp) == len(p1) * len(p2)
    print('projection multiplicativity OK')

    wprod = chain(Gprod)
    # exact product factorisation of weights
    w1dict = {(A, B, C): w for A, B, C, w in w1}
    w2dict = {(A, B, C): w for A, B, C, w in w2}
    wproddict = {}
    for (A1, B1, C1), wA in w1dict.items():
        for (A2, B2, C2), wB in w2dict.items():
            key = ((A1, A2), (B1, B2), (C1, C2))
            wproddict[key] = wA * wB
    assert len(wproddict) == len(wprod)
    for A, B, C, w in wprod:
        assert w == wproddict[(A, B, C)]
    assert sum(wproddict.values()) == 1
    print('exact product walk-weight factorisation OK; walks:', len(wprod))

    # entropies: component vs product, using exact weights through float mass
    def fun_data(A, B, C):
        U = Pt(A, s)
        Vv = Pt(B, v)
        X = Pt(A, u)
        Y = add_val(X, scale_val(direction(C), c))
        Z = Pt(A, r)
        W = add_val(U, scale_val(direction(C), c * (r - s) / (r - u)))
        O = (Z, Y)
        return {'U': U, 'V': Vv, 'X': X, 'Y': Y, 'Z': Z, 'W': W, 'O': O}

    H1 = {k: entropy_of_function(G1, w1, lambda A, B, C, k=k: fun_data(A, B, C)[k])[0] for k in ['U', 'V', 'X', 'Y', 'Z', 'W', 'O']}
    H2 = {k: entropy_of_function(G2, w2, lambda A, B, C, k=k: fun_data(A, B, C)[k])[0] for k in ['U', 'V', 'X', 'Y', 'Z', 'W', 'O']}
    HP = {k: entropy_of_function(Gprod, wprod, lambda A, B, C, k=k: fun_data(A, B, C)[k])[0] for k in ['U', 'V', 'X', 'Y', 'Z', 'W', 'O']}
    # Product variables are coordinatewise: tuple key, so compare H(product) directly.
    # Note fun_data on product produces tuples (values in F1 x F2); additivity of
    # entropy under the product law should give H(U_prod)=H(U1)+H(U2), etc.
    for k in ['U', 'V', 'X', 'Y', 'Z', 'W', 'O']:
        diff = abs(HP[k] - (H1[k] + H2[k]))
        assert diff < 1e-10, (k, HP[k], H1[k] + H2[k], diff)
    print('entropy additivity OK for U,V,X,Y,Z,W,O')

    Q1 = Q_value(G1, w1, s, u, v, c)
    Q2 = Q_value(G2, w2, s, u, v, c)
    QP = Q_value(Gprod, wprod, s, u, v, c)
    assert abs(QP - (Q1 + Q2)) < 1e-10
    print('Q_product = Q1+Q2 OK:', QP, Q1 + Q2)
    print('ALL TENSOR CONTROLS PASS')


if __name__ == '__main__':
    main()
