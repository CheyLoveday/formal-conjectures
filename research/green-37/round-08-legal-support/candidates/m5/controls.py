#!/usr/bin/env python3
"""Exact controls for cross_slope_tensor_obstruction.md.

The quotient model is ONLY a conditional-fiber/collision adverse control.  It
is not a graph-pencil, extremal-sequence, or genuine-chain realization.
"""
from fractions import Fraction
from itertools import combinations
import numpy as np
import sympy as sp

P = 2

def rref(A, p=P):
    A = np.array(A, dtype=np.int64) % p
    m, n = A.shape
    r, piv = 0, []
    for c in range(n):
        z = next((i for i in range(r, m) if A[i, c]), None)
        if z is None:
            continue
        A[[r, z]] = A[[z, r]]
        A[r] = (A[r] * pow(int(A[r, c]), -1, p)) % p
        for i in range(m):
            if i != r and A[i, c]:
                A[i] = (A[i] - A[i, c] * A[r]) % p
        piv.append(c)
        r += 1
        if r == m:
            break
    return A[:r], piv

def rank(A):
    return len(rref(A)[1])

def null(A):
    R, piv = rref(A)
    n = A.shape[1]
    free = [j for j in range(n) if j not in piv]
    Z = np.zeros((n, len(free)), dtype=np.int64)
    for k, j in enumerate(free):
        Z[j, k] = 1
        for i, c in enumerate(piv):
            Z[c, k] = (-R[i, j]) % P
    return Z

def independent_columns(A):
    _, piv = rref(A)
    return A[:, piv] % P

def intersection(A, B):
    Z = null(np.concatenate([A, B], axis=1))
    if Z.shape[1] == 0:
        return np.zeros((A.shape[0], 0), dtype=np.int64)
    return independent_columns((A @ Z[:A.shape[1]]) % P)

def random_subspace(n, k):
    while True:
        A = np.random.randint(0, P, size=(n, k), dtype=np.int64)
        if rank(A) == k:
            return A

def make_general_position_kernels(m=4):
    """N_u has dimension 2 and N_1,...,N_m dimension 3 in F_2^8."""
    np.random.seed(3708)
    Nu = random_subspace(8, 2)
    Ns = []
    while len(Ns) < m:
        N = random_subspace(8, 3)
        if intersection(N, Nu).shape[1] == 0 and all(
                intersection(N, T).shape[1] == 0 for T in Ns):
            Ns.append(N)
    return [Nu] + Ns

def collision_count(kernels):
    """Numerator over 2^16 for the ordered-pair collision identity."""
    total = 0
    for N in kernels:
        k = N.shape[1]
        total += 2**8 * (2**k - 1)
        # Each off-diagonal event is (a,n), n in ker(Q)\{0}.
        assert total <= 2**16
    return total

def check_quotient_model():
    kernels = make_general_position_kernels(4)
    Qs = [null(N.T).T % P for N in kernels]
    assert Qs[0].shape == (6, 8)
    assert all(Q.shape == (5, 8) for Q in Qs[1:])
    assert [rank(Q) for Q in Qs] == [6, 5, 5, 5, 5]
    for i, j in combinations(range(len(Qs)), 2):
        assert rank(np.concatenate([Qs[i], Qs[j]], axis=0)) == 8
        assert intersection(kernels[i], kernels[j]).shape[1] == 0
    # Collision probabilities: C_i=2^{-rank(Q_i)}, Delta=2^{-8}.
    num = collision_count(kernels)
    exact_sum = sum(Fraction(1, 2**rank(Q)) - Fraction(1, 2**8) for Q in Qs)
    assert exact_sum == Fraction(num, 2**16)
    assert exact_sum <= 1
    # A second tensor power: ranks add and every pair still recovers A^2.
    T = []
    for Q in Qs:
        B = np.zeros((2*Q.shape[0], 2*Q.shape[1]), dtype=np.int64)
        B[:Q.shape[0], :Q.shape[1]] = Q
        B[Q.shape[0]:, Q.shape[1]:] = Q
        T.append(B)
    assert [rank(Q) for Q in T] == [12, 10, 10, 10, 10]
    for i, j in combinations(range(len(T)), 2):
        assert rank(np.concatenate([T[i], T[j]], axis=0)) == 16
    tensor_sum = sum(Fraction(1, 2**rank(Q)) - Fraction(1, 2**16) for Q in T)
    assert tensor_sum <= 1
    print('quotient ranks:', [rank(Q) for Q in Qs])
    print('pair recovery: all 10 pairs have rank 8')
    print('collision sum C_i-Delta:', exact_sum, '=', float(exact_sum))
    print('tensor-2 ranks:', [rank(Q) for Q in T])
    print('tensor-2 pair recovery: all 10 pairs have rank 16')
    print('tensor-2 collision sum:', tensor_sum, '=', float(tensor_sum))
    print('normalized tensor-2 a,b_non-u,b_u,w_non-u:',
          sp.Rational(16,12), sp.Rational(10,12), sp.Rational(12,12),
          sp.Rational(6,12))
    return kernels, Qs

def check_scalar_algebra():
    h = sp.symbols('h', positive=True)
    a = 2*h-2
    R = 2*(h-1)**2/h
    tau = a/h
    b0 = 1 + 1/(h-1) - h
    Delta = h-1-R
    delta = b0-tau
    F = h**3-4*h+2
    assert sp.simplify(Delta-(h-1)*(2-h)/h) == 0
    assert sp.simplify(delta+F/(h*(h-1))) == 0
    assert sp.simplify(b0-h*(2-h)/(h-1)) == 0
    vals = {z: sp.simplify(z.subs(h, sp.Rational(5,3)))
            for z in [a,R,tau,b0,Delta,delta]}
    expected = [sp.Rational(4,3),sp.Rational(8,15),sp.Rational(4,5),
                sp.Rational(5,6),sp.Rational(2,15),sp.Rational(1,30)]
    assert list(vals.values()) == expected
    # I(Z;Y) target: the information loss from I(Z;X) is at most Delta.
    x = sp.symbols('x')
    assert sp.simplify((x-tau)-(x+1-h)+Delta) == 0
    old_loss = (x+1-h)-(x-b0)
    assert sp.simplify(old_loss-(Delta+delta)) == 0
    # At the sharpest old profile: b=b0, w=a-b0=R-delta, x=z caps give K=0.
    z0 = 1/(h-1)
    K = 1+z0-h-b0
    assert sp.simplify(K) == 0
    assert sp.simplify((a-b0)-(R-delta)) == 0
    # The nonvacuous range needs h>=3/2; the linear-pencil exclusion is strict.
    assert sp.simplify((3*(h-1)-h).subs(h,sp.Rational(5,3))) == sp.Rational(1,3)
    # Bounds used for the all-range scalar profile in Section 6.
    assert sp.simplify(F.subs(h,sp.Rational(3,2))) == sp.Rational(-5,8)
    assert sp.simplify(F.subs(h,sp.Rational(17,10))) == sp.Rational(113,1000)
    assert sp.sqrt(2) < sp.Rational(10,7)       # 17/10 < 1+1/sqrt(2)
    assert sp.sqrt(13) > sp.Rational(16,5)      # 17/10 < (7+sqrt(13))/6
    assert 1-1/sp.sqrt(2) < sp.Rational(3,2)
    assert (7-sp.sqrt(13))/6 < sp.Rational(3,2)
    print('h=5/3: a,R,a/h,b_old,Delta,delta =', list(vals.values()))
    print('old w = a-b_old =', sp.simplify((a-b0).subs(h,sp.Rational(5,3))),
          '; target R =', sp.Rational(8,15), '; residual =', sp.Rational(1,30))
    print('maximum allowed X-to-Y information loss at h=5/3:', vals[Delta])

def check_recovery_coefficients():
    r,s,u,c,mu = sp.symbols('r s u c mu', nonzero=True)
    lam = c*(r-s)/(r-u)
    p = (u-s)/(r-s)
    q = (r-u)/(r-s)
    alpha = (r-s)/(u-s)
    beta = (u-r)/(u-s)
    # Z=alpha*X+beta*S; p*Z+q*(S+lam*D)=X+c*D.
    assert sp.simplify(p*alpha-1) == 0
    assert sp.simplify(p*beta+q) == 0
    assert sp.simplify(q*lam-c) == 0
    assert sp.simplify((mu-lam)-(mu-lam)) == 0
    # P_l=a+l*d shift sign audit (not used in the obstruction theorem).
    t,ell,d = sp.symbols('t ell d')
    direction_change = -t/(r-s)
    assert sp.simplify((r-s)*direction_change+t) == 0
    print('Y=p*Z_r+q*W_r coefficients verified; W_mu-W_r=(mu-lambda_r)D')
    print('pinned P_l=a+l*d shift: d(A_t)-d(A)=-t/(r-s)')

def main():
    check_scalar_algebra()
    check_recovery_coefficients()
    check_quotient_model()
    print('ALL EXACT CONTROLS PASS (bounded adverse controls, not closure)')

if __name__ == '__main__':
    main()
