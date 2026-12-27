#!/usr/bin/env python3
"""Exact shadow controls for round-08; no asymptotic claim is tested."""
from fractions import Fraction as Q
import sympy as sp

h = sp.symbols('h')
R = 2*(h-1)**2/h
F = h**3-4*h+2
delta = -F/(h*(h-1))
Delta = (h-1)-R
Rold = R-delta
assert sp.factor(Rold - (3*h**2-6*h+2)/(h-1)) == 0
assert sp.factor(Delta - (h-1)*(2-h)/h) == 0
h0 = sp.Rational(5,3)
vals = {k: sp.simplify(v.subs(h,h0)) for k,v in {
    'R':R, 'old':Rold, 'delta':delta, 'Delta':Delta,
    'a_y':2*h-2, 'a_y/h':(2*h-2)/h,
    'b_old':1+1/(h-1)-h,
    'z0':1/(h-1), 'z_star':h+1-2/h,
    'joint_cap':h+(2*h-2)/h,
}.items()}
expected = {'R':sp.Rational(8,15), 'old':sp.Rational(1,2),
            'delta':sp.Rational(1,30), 'Delta':sp.Rational(2,15),
            'a_y':sp.Rational(4,3), 'a_y/h':sp.Rational(4,5),
            'b_old':sp.Rational(5,6), 'z0':sp.Rational(3,2),
            'z_star':sp.Rational(22,15), 'joint_cap':sp.Rational(37,15)}
assert vals == expected, (vals, expected)
assert sp.simplify(vals['R']-vals['old']) == vals['delta']
assert sp.simplify(vals['z0']-vals['z_star']) == vals['delta']
assert sp.simplify(3*h0-2-vals['joint_cap']) == vals['R']
print('scalar h=5/3:', ', '.join(f'{k}={v}' for k,v in vals.items()))
print('signed margins: R-old=delta=1/30; outer-R=Delta=2/15')

# Symbolic projective recoveries and common shifts.
a,d,D,r,s,u,c,t,ell = sp.symbols('a d D r s u c t ell', nonzero=True)
Z = a+r*d
lam = c*(r-s)/(r-u)
W = a+s*d+lam*D
Y = a+u*d+c*D
Y_from_ZW = (u-s)/(r-s)*Z + (r-u)/(r-s)*W
W_from_ZY = (s-u)/(r-u)*Z + (r-s)/(r-u)*Y
assert sp.simplify(Y_from_ZW-Y) == 0
assert sp.simplify(W_from_ZY-W) == 0
assert sp.simplify((Y-a-u*d)/c-D) == 0
# A is recovered from Z,X when r != u.
X = a+u*d
assert sp.simplify(Z-r*(X-Z)/(u-r)-a) == 0
assert sp.simplify((X-Z)/(u-r)-d) == 0
# Shift anchors: fixed P_r and P_s increased by t.
a_t = a+r*t/(r-s)
d_t = d-t/(r-s)
D_t = D-t/lam
P_l_t = a_t+ell*d_t
assert sp.simplify(P_l_t-(a+ell*d)-(r-ell)/(r-s)*t) == 0
assert sp.simplify((a_t+r*d_t)-Z) == 0
assert sp.simplify((a_t+s*d_t)-(a+s*d)-t) == 0
Y_t = a_t+u*d_t+c*D_t
W_t = a+s*d+t+lam*D_t
assert sp.simplify(Y_t-Y) == 0
assert sp.simplify(W_t-W) == 0
# Keeping the same a_t but using the wrong plus direction sign breaks P_r by 2t.
assert sp.simplify(a_t+r*(d+t/(r-s))-Z) == 2*r*t/(r-s)
print('affine: forward/inverse recoveries, D recovery, A recovery: exact')
print('shift: d(A_t)=d-t/(r-s), d(C_t)=D-t/lambda; Z,Y,W invariant')
print('wrong-plus control: P_r changes by 2*r*t/(r-s), not zero')

# Signed K margin, with x=H(Z), z=H(W), K=I(Z;W).
x,z,K = sp.symbols('x z K')
threshold = x+z-h-(2*h-2)/h
assert sp.simplify(threshold - (x+z-(1+1/(h-1))+delta)) == 0
print('K threshold = delta-(1-x)-(z0-z), exactly')

# First-cut projective identity on B,C sharing their value at v.
b,e,f,v,tparam,lam0 = sp.symbols('b e f v tparam lam0', nonzero=True)
# f = b+v*(e-D) from P_v(B)=P_v(C).
f_expr = b+v*(e-D)
tp = v+lam0*(tparam-v)/(tparam-s)
B_t = b+tparam*e
C_tp = f_expr+tp*D
W_bc = b+s*e+lam0*D
W_projected = (s-v)/(tparam-v)*B_t+(tparam-s)/(tparam-v)*C_tp
assert sp.simplify(W_projected-W_bc) == 0
print('first-cut coordinate identity and t-prime formula: exact')

# Concrete direction-unique chain and all reconstruction maps.
sv,uv,vv,rv,cv = Q(0),Q(1),Q(2),Q(3),Q(1)
A=(Q(2),Q(1)); B=(Q(2),Q(2)); C=(Q(0),Q(3))
P=lambda line,param: line[0]+param*line[1]
assert P(A,sv)==P(B,sv) and P(C,vv)==P(B,vv)
assert len({A[1],B[1],C[1]})==3
lamv=cv*(rv-sv)/(rv-uv)
Xv,Yv,Zv,Wv=P(A,uv),P(A,uv)+cv*C[1],P(A,rv),P(B,sv)+lamv*C[1]
assert (uv-sv)/(rv-sv)*Zv+(rv-uv)/(rv-sv)*Wv == Yv
assert (sv-uv)/(rv-uv)*Zv+(rv-sv)/(rv-uv)*Yv == Wv
Dv=(Yv-P(A,uv))/cv
assert Dv==C[1]
# Direction uniqueness recovers C; the two joining projections recover B.
Cv=next(line for line in [A,B,C] if line[1]==Dv)
dB=(P(Cv,vv)-P(A,sv))/(vv-sv)
aB=P(A,sv)-sv*dB
assert (aB,dB)==B
# (Z,X) recovers A.
dA=(Xv-Zv)/(uv-rv); aA=Zv-rv*dA
assert (aA,dA)==A
# Shift at t=2 preserves the observations but C_t is not in this tiny graph.
tv=Q(2)
At=(A[0]+rv*tv/(rv-sv), A[1]-tv/(rv-sv))
Dt=C[1]-tv/lamv
assert P(At,rv)==Zv and P(At,sv)==P(A,sv)+tv
assert P(At,uv)+cv*Dt==Yv
assert P(B,sv)+tv+lamv*Dt==Wv
print('finite chain:', {'A':A,'B':B,'C':C,'X':Xv,'Y':Yv,'Z':Zv,'W':Wv})
print('finite recoveries and common-shift invariants: exact')

# Tao BSG direct small-sum test at saturation, normalized by log M.
# H(X)=1, H(cD)=h, H(X+cD)=h.
defect = h-(1+h)/2
assert sp.simplify(defect-(h-1)/2)==0
assert defect.subs(h,h0)==sp.Rational(1,3)
print('direct BSG small-sum defect=(h-1)/2; at h=5/3: 1/3')
# Independent polarity check for primary m3's Q=2 BSG budget.
Qv = sp.symbols('Qv', real=True)
Ehalf = (3*h-2-Qv)/2
kmin = (2-h)/2
fmax = sp.simplify(Ehalf.subs(Qv,2)-kmin)
assert sp.simplify(fmax-(2*h-3)) == 0
# Since f=Ehalf-kappa and kappa>=kmin at Q=2, f<=fmax.
assert fmax.subs(h,h0) == sp.Rational(1,3)
assert sp.simplify(R-fmax-(2-h)/h) == 0
assert (R-fmax).subs(h,h0) == sp.Rational(1,5)
# Increasing kappa beyond its minimum strictly lowers f.
assert sp.simplify((Ehalf.subs(Qv,2)-(kmin+1))-(fmax-1)) == 0
print('m3 polarity: at Q=2, f<=2h-3 (<=1/3 at h=5/3), not >=')
print('m3 mixing lower bound: H(V|Z,Y)>=(2-h)/h (=1/5 at h=5/3)')
print('ALL EXACT CHECKS PASSED; scope: scalar/affine/finite controls only')
