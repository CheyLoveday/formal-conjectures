#!/usr/bin/env python3
"""Exhaustive 2^18 probability-law control for the period/product dead end.

Every latent bit is independent and uniform.  Thus every displayed entropy is
an exact integer number of bits (the campaign scale is six bits).  This is a
coordinate probability law, not an algebraic direction-unique pencil graph.
"""
from collections import Counter

rows = []
for e in (0, 1):
    for r in (0, 1):
        for j in range(4):
            for k in range(4):
                for n in range(8):
                    for q0 in (0, 1):
                        for na in range(8):
                            for qa in (0, 1):
                                for jc in range(4):
                                    for kc in range(4):
                                        U = (e, r, j, k)
                                        X = (na, qa, k)
                                        A = (e, r, j, k, na, qa)
                                        V = (e, r, n, q0)
                                        B = (e, r, j, k, n, q0)
                                        C = (e, r, jc, kc, n, q0)
                                        D = (e, r, q0, jc, kc, n)
                                        T = e
                                        S = (r, q0, jc, kc, n)
                                        # X_H=(0,qa,k,0,na) in F_2^9 and Y=X_H+D.
                                        Y = (e, r, qa ^ q0, k ^ jc, kc, na ^ n)
                                        rows.append(dict(A=A, B=B, C=C, D=D, U=U, V=V,
                                                         X=X, Y=Y, T=T, S=S))

N = len(rows)
assert N == 2**18


def counts(key, condition=None):
    out = Counter()
    for row in rows:
        if condition is None or condition(row):
            out[key(row)] += 1
    return out


def H(key, condition=None):
    c = counts(key, condition)
    total = sum(c.values())
    size = len(c)
    assert size and size & (size - 1) == 0
    assert set(c.values()) == {total // size}
    return size.bit_length() - 1


def pair(keys):
    return lambda row: tuple(row[k] for k in keys)


# Exact scalar entropies in bits; division by six gives the campaign values.
expected = {
    ("A",): 10, ("B",): 10, ("C",): 10, ("D",): 10, ("Y",): 10,
    ("U",): 6, ("V",): 6, ("X",): 6, ("T",): 1, ("S",): 9,
    ("A", "B"): 14, ("B", "C"): 14, ("A", "B", "C"): 18,
    ("U", "D"): 14, ("X", "D"): 16, ("X", "V"): 12,
    ("A", "D"): 18, ("A", "Y"): 18,
}
for keys, value in expected.items():
    assert H(pair(keys)) == value, (keys, H(pair(keys)), value)
print("All saturated h=5/3 scalar entropies (scale 6 bits): PASS")

# B is uniform; conditioned on B, A and C range independently over two 4-bit fibers.
for (b,) in counts(pair(("B",))):
    c = counts(pair(("A", "C")), lambda row, b=b: row["B"] == b)
    assert len(c) == 256 and set(c.values()) == {1}
    ca = counts(pair(("A",)), lambda row, b=b: row["B"] == b)
    cc = counts(pair(("C",)), lambda row, b=b: row["B"] == b)
    assert len(ca) == len(cc) == 16 and set(ca.values()) == set(cc.values()) == {16}
print("Genuine B, then independent uniform A/C meeting-fiber sampler: PASS")

# Recoveries and direction encoding.
for row in rows:
    e, r, q0, jc, kc, n = row["D"]
    assert (e, r, jc, kc, n, q0) == row["C"]
    # (U,V) recovers B; (A,Y) recovers D, C, and B.
    u, v = row["U"], row["V"]
    assert (u[0], u[1], u[2], u[3], v[2], v[3]) == row["B"]
    # Y_S+X_H=S, with X_H=(0,qa,k,0,na).
    _, ry, qy, jy, ky, ny = row["Y"]
    na, qa, k = row["X"]
    assert (ry, qy ^ qa, jy ^ k, ky, ny ^ na) == row["S"]
print("D<->C, (U,V)->B, (A,Y)->(A,B,C), (X,Y)<->(X,D): PASS")

# Exhaustive conditional independence and q=2 independence checks.
def assert_independent(left, right, given=None):
    joint = counts(pair((left, right) if given is None else (left, right, given)))
    lm = counts(pair((left,) if given is None else (left, given)))
    rm = counts(pair((right,) if given is None else (right, given)))
    if given is None:
        for (x, y), value in joint.items():
            assert value * N == lm[(x,)] * rm[(y,)]
    else:
        totals = counts(pair((given,)))
        for (x, y, g), value in joint.items():
            assert value * totals[(g,)] == lm[(x, g)] * rm[(y, g)]


assert_independent("A", "D", "U")
assert_independent("A", "D", "V")
assert_independent("X", "D")
assert_independent("X", "Y")
assert H(pair(("A", "U"))) - H(pair(("U",))) == 4
assert H(pair(("D", "U"))) - H(pair(("U",))) == 8
assert H(pair(("D", "V"))) - H(pair(("V",))) == 4
print("A independent D | U, A independent D | V, X independent D and Y: PASS")

# Period decomposition: S is uniform on F_2^9 and independent of (X,T).
assert_independent("X", "D")
joint = counts(pair(("X", "T", "S")))
xt = counts(pair(("X", "T")))
ss = counts(pair(("S",)))
for (x, t, s), value in joint.items():
    assert value * N == xt[(x, t)] * ss[(s,)]
print("Exact period law D=(T,S), S uniform and independent of (X,T): PASS")

# The claimed fresh product law is false: one shared bit R survives in S.
I_AD = H(pair(("A",))) + H(pair(("D",))) - H(pair(("A", "D")))
I_AT = H(pair(("A",))) + H(pair(("T",))) - H(pair(("A", "T")))
I_AD_T = (H(pair(("A", "T"))) + H(pair(("D", "T")))
          - H(pair(("A", "D", "T"))) - H(pair(("T",))))
assert I_AD == 2 and I_AT == 1 and I_AD_T == 1
assert H(pair(("A", "T"))) - H(pair(("T",))) == 9
assert H(pair(("U", "T"))) - H(pair(("T",))) == 5
print("Residual dependence I(A;D|T)=1 bit=1/6, H(A|T)=9 bits, H(U|T)=5 bits: PASS")
print("ALL 262144 EXACT PROBABILITY-LAW ROWS PASS")
print("SCOPE: coordinate chain law only; no algebraic pencil/direction graph, Z_r, W_r, growing heights, or global moving-q realization.")
