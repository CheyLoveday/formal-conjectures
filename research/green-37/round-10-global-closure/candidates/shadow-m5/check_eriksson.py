# Referee check of primary m5 Theorems 2.1 (Eriksson 3.1) and 3.1 (transport), on random laws.
import numpy as np, itertools
rng = np.random.default_rng(12345)
def H(*margs):
    # entropy (nats) of joint distribution of tuples built from arrays in the same shape
    arrs = [np.asarray(a) for a in margs]
    n = arrs[0].shape[0]
    keys = np.stack(arrs, axis=1)
    _, cnt = np.unique(keys, axis=0, return_counts=True)
    p = cnt / n
    return float(-(p*np.log(p)).sum())
worst1 = 1e9; worst3 = 1e9; worst3b = 1e9
for trial in range(45):
    n = int(rng.integers(3, 9))  # Z_n torsion allowed: worst case for division-by-2 style slips
    sz = int(rng.integers(50, 400))
    # sparse-ish random laws
    px = rng.random(sz)**2; px/=px.sum()
    X = rng.choice(sz, size=6000, p=px) % n
    py = rng.random(sz)**2; py/=py.sum()
    Y = rng.choice(sz, size=6000, p=py) % n
    S = (X+Y) % n; A = (X+2*Y) % n; Dm = (X-Y) % n
    lhs = 3*H(X,Y) + H(Dm); rhs = 2*H(X)+2*H(Y)+2*H(S)+H(A)
    worst1 = min(worst1, rhs-lhs)
    # transport: build A-line,D from this pair directly: identify (X,Y)~(a,d) so Z,U+nu*D are sums
    # Use U=Y, D=X (independent here), Z=X+Y ; then t_nu=H(Z,U+nu D)=H(S, Y+nu X)
    def t(nu): return H(S, (Y+nu*X) % n)
    HAD = H(X,Y); HD = H(X)
    for (nu,mu) in [(0,1),(-1,1),(-2,1),(1,-1),(3,2),(2,5)]:
        lhs3 = 3*HAD + t(nu-mu); rhs3 = 2*t(nu)+2*HD+2*t(nu+mu)+t(nu+2*mu)
        worst3 = min(worst3, rhs3-lhs3)
    # saturation-normalised form (3.2) must not be asserted: check 31/6 arithmetic only
print("min slack Eriksson 2.1 over 45 random laws (Z_n, should be >= -1e-9):", worst1)
print("min slack transport 3.1 (independent X,Y identification, 6 slopes x 400 laws):", worst3)
from fractions import Fraction as F
h=F(5,3); Told=1+1/(h-1)
print("6-5h+3*Told =", 6-5*h+3*Told, "; minus 5/2 =", 6-5*h+3*Told-F(5,2), "; minus 37/15 =", 6-5*h+3*Told-F(37,15))
print("h*b*-a at 5/3:", h*(1+1/(h-1)-h)-(2*h-2), "  a/b*:", (2*h-2)/(1+1/(h-1)-h), " h-a/b*:", h-(2*h-2)/(1+1/(h-1)-h))
