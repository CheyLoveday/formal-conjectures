"""Exact q = H(P_1(A), P_1(B)) for the balanced rational box, using only the (A,B) pairs joined at s=0.
P_0(A)=P_0(B) <=> l'_A=l'_B, m_A=m_B, n_A=n_B.  A then has free (a_A,b_A).
X = (a_A,b_A, l'+a_A m+b_A n), V = (a_B,b_B, l'+a_B m+b_B n) with (l',m,n)=(l'_B,m_B,n_B).
Every (A,B) pair has mass (1/N)*1/(L+1)^2 (deg_0 = (L+1)^2), so q = H(multiplicities of (X,V))."""
import sys, math, numpy as np
from lift_family import entropy, autokeys
L = int(sys.argv[1])
l_ = np.arange(L*L+1)
mn = np.array([(m,n) for m in range(L+1) for n in range(L+1)], dtype=np.int64)
ab = np.array([(a,b) for a in range(L+1) for b in range(L+1)], dtype=np.int64)
# triples (l', m, n, a_B, b_B) = B's parameters; for each B, A has (L+1)^2 choices (a_A,b_A)
LV, MN, AB = np.meshgrid(l_, np.arange(len(mn)), np.arange(len(ab)), indexing="ij")
lB = LV.ravel(); mi = MN.ravel(); ai = AB.ravel()
mB = mn[mi,0]; nB = mn[mi,1]; aB = ab[ai,0]; bB = ab[ai,1
]
# vectorised over (a_A,b_A)
tot_counts = None
for (aA,bA) in ab:
    wA = lB + aA*mB + bA*nB
    wB = lB + aB*mB + bB*nB
    key = autokeys(np.stack([np.full(lB.size,aA), np.full(lB.size,bA), wA, aB, bB, wB],1))
    _, cnt = np.unique(key, return_counts=True)
    tot_counts = cnt if tot_counts is None else np.concatenate([tot_counts, cnt])
npairs = int(sum((L*L+1)*(L+1)**2*( (L+1)**2 - k) for k in range(0)))  # placeholder, replaced below
N = (L*L+1)*(L+1)**4
pairs = N*(L+1)**2
assert int(tot_counts.sum()) == pairs, (int(tot_counts.sum()), pairs)
M = max((L*L+1)*(L+1)**2, (L+1)**2*(2*L*L+1), (L+1)**4)   # |P0|,|P1| (2L^2+1 form),|P2|
Hq = entropy(tot_counts)
print(f"L={L} N={N} pairs={pairs} distinct(X,V)={tot_counts.size} H(X,V)/log(L+1)={Hq/math.log(L+1):.4f} q=H/logM={Hq/math.log(M):.4f} logM/log(L+1)={math.log(M)/math.log(L+1):.4f} maxmult={tot_counts.max()}")
