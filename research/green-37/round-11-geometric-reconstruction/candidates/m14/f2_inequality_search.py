"""Adversarial audit of the Round-10 m4 F_2^18 two-base law against the universal conditional
projection inequality of genuine graphs (Davis strict.md (2)), at the law's own exponent h=5/3:
   H(A|W) <= h * max_{t in {U,X,Z,T}} H(P_t(A)|W)   for every side information W.
For a uniform latent L in F_2^18 and linear images, H(image)=rank, so the test is exact linear algebra:
   violation iff I(A;W) < (5/3)*max_t I(P_t(A);W),  I(A;W)=10+k-rank(A,W), I(P_t;W)=6+k-rank(P_t,W).
W ranges over ALL linear images of the walk (any subspace of the dual F_2^18): exhaustive for k<=2 is
too large (2^18 choose...), so we test (i) every 1-dim W (all 2^18-1 nonzero functionals, exhaustive),
(ii) structured W (each law variable and pairs), (iii) random subspaces of dims 2..12."""
import itertools, random
e = lambda i: 1 << i
def basis(vs):
    b = {}
    for v in vs:
        while v:
            p = v.bit_length() - 1
            if p in b: v ^= b[p]
            else: b[p] = v; break
    return b
rank = lambda vs: len(basis(vs))
A = [e(i) for i in range(10)]
U = [e(0),e(1),e(2),e(3),e(6),e(7)]
X = [e(2),e(3),e(4),e(5),e(6)^e(8),e(7)^e(9)]
Z = [e(0),e(1),e(4),e(5),e(8),e(9)]
T = [23,857,59,908,994,647]
Q=[e(0),e(1)]; K=[e(10),e(11),e(12),e(13)]; F=[e(14),e(15),e(16),e(17)]
D = Q+K+F; V=Q+K
Y = K+[e(0)^e(2),e(1)^e(4),e(14)^e(3),e(15)^e(5),e(16)^e(6)^e(8),e(17)^e(7)^e(9)]
Wm=[234693,92237,73794,11270,129100,88142,217290,2053,22537]
Sm=[81990,190595,188419,218115,126984,227524,196747,128136,222273]
Em=[7176,1221,4173,15555]
projs = {"U":U,"X":X,"Z":Z,"T":T}
h = 5/3
def test(Wv, label):
    k = rank(Wv)
    IA = 10 + k - rank(A + Wv)
    best = max(6 + k - rank(P + Wv) for P in projs.values())
    # violation iff H(A|W) > h*best  <=> 10-IA > (5/3)*best
    # exact conditional entropies in bits: H(A|W)=rank(A,W)-k, H(P_t|W)=rank(P_t,W)-k
    lhs = rank(A + Wv) - k; bestH = max(rank(P + Wv) - k for P in projs.values()); rhs = h * bestH
    return (lhs > rhs + 1e-12), k, IA, bestH, lhs, rhs
viol = []
# (i) exhaustive 1-dim
cnt1 = 0
for w in range(1, 1 << 18):
    v, k, IA, best, lhs, rhs = test([w], "")
    if v: viol.append(("1dim", bin(w), k, IA, best, lhs, rhs)); cnt1 += 1
print("exhaustive 1-dim W: tested", (1<<18)-1, "violations:", cnt1)
# (ii) structured
for name, vecs in [("U",U),("X",X),("Z",Z),("T",T),("D",D),("V",V),("Y",Y),("W",Wm),("S",Sm),("E",Em)]:
    v, k, IA, best, lhs, rhs = test(vecs, name)
    print(f"W={name:2s} k={k:2d} I(A;W)={IA:2d} maxH(P_t|W)={best:2d} H(A|W)={lhs:5.2f} (5/3)*maxH={rhs:5.2f} {'VIOLATION' if v else 'ok'}")
for (n1, n2) in itertools.combinations([("U",U),("X",X),("Z",Z),("T",T),("D",D),("V",V),("Y",Y)], 2):
    v, k, IA, best, lhs, rhs = test(n1[1] + n2[1], "")
    if v: viol.append(("pair", n1[0], n2[0], k, IA, best, lhs, rhs))
print("pairwise structured violations:", [v for v in viol if v[0] == "pair"])
# (iii) random subspaces
random.seed(12345)
found = 0
for trial in range(20000):
    k = random.randint(2, 12)
    vecs = [random.getrandbits(18) for _ in range(k)]
    v, k_, IA, best, lhs, rhs = test(vecs, "")
    if v:
        found += 1
        if found <= 5: viol.append(("rand", k, IA, best, lhs, rhs, [bin(x) for x in vecs]))
print("random subspace trials: 20000, violations:", found)
for v in viol[:10]: print(v)
