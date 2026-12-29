"""Common information of the four represented projections of A in the Round-10 m4 F_2^18 two-base law.
Rowspaces (as spans of coordinate functionals e_0..e_9 of A = span(e_0..e_9)):
  U = span(e0,e1,e2,e3,e6,e7); X = span(e2,e3,e4,e5,e6+e8,e7+e9); Z = span(e0,e1,e4,e5,e8,e9);
  T = span of bitmasks [23,857,59,908,994,647] (m4 residual.md Section 2), all inside e_0..e_9.
A function W is determined by each projection iff its rowspace lies in the intersection."""
def basis(vs):
    b = {}
    for v in vs:
        while v:
            p = v.bit_length() - 1
            if p in b: v ^= b[p]
            else: b[p] = v; break
    return b
def rowspace(vectors):
    return basis(vectors)
def intersect(b1, b2):
    # rowspace(b1) ∩ rowspace(b2): solve sum of a_i b1_i = sum of b_j b2_j via combined basis bookkeeping
    rows1 = list(b1.values()); rows2 = list(b2.values())
    # augmented: track linear combination of rows1 as an extra tag
    dic = {}
    inter = []
    for v in rows1:
        w, tag = v, v  # tag = combination within rows1 only
        while w in dic and w:
            pass
        # gaussian elimination on w with stored (w, tag)
        cur, curtag = w, tag
        for p in sorted(dic.keys(), reverse=True):
            if cur >> p & 1:
                cur ^= dic[p][0]; curtag ^= dic[p][1]
        if cur:
            dic[cur.bit_length()-1] = (cur, curtag)
        else:
            if curtag: inter.append(curtag)  # nonzero rows1-combination that lies in rowspace(b2)
    return inter
def rank(vs): return len(basis(vs))
e = lambda i: 1 << i
U = [e(0),e(1),e(2),e(3),e(6),e(7)]
X = [e(2),e(3),e(4),e(5),e(6)^e(8),e(7)^e(9)]
Z = [e(0),e(1),e(4),e(5),e(8),e(9)]
T = [23,857,59,908,994,647]
for name, v in [("U",U),("X",X),("Z",Z),("T",T)]:
    print(name, "rank", rank(v), "masks", [bin(x) for x in v])
# pairwise and total intersections
def subspace_intersect(S1, S2):
    b1 = basis(S1); b2 = basis(S2)
    return intersect(b1, b2)
import itertools
pairs = {"U":U,"X":X,"Z":Z,"T":T}
for (n1,n2) in itertools.combinations(pairs,2):
    inter = subspace_intersect(pairs[n1], pairs[n2])
    print(f"{n1} ∩ {n2}: dim {rank(inter)}")
# triple / quadruple via iterative: intersection of span(inter) with next
def span(vs): return list(basis(vs).values())
I = subspace_intersect(U, X)
for n in ["Z","T"]:
    I2 = subspace_intersect(span(I), pairs[n])
    I = I2
print("U∩X∩Z∩T: dim", rank(I), [bin(x) for x in basis(I).values()])
# also U∩X∩Z (three projections) and the implication test at h=5/3: H(A)=10 bits, H(P_t)=6 bits
I3 = subspace_intersect(span(subspace_intersect(U,X)), Z)
print("U∩X∩Z dim", rank(I3))
print("genuine-graph inequality with W common to all available projections: H(A) <= h*max H(P_t|W) + H(W) ... i.e. 10 <= (5/3)*6 - (2/3)*k requires k=0")
