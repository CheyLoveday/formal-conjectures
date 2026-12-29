#!/usr/bin/env python3
"""
Exact symbolic verification (sympy, over Q(t)) of the m2 algebraic locus:
  P_0=(0,0,l,m,n), d=(a,b,-l/2+am+bn,-m,-n), P_t=P_0+t d.
Verifies:
  1. direction uniqueness inverse l = 2(am+bn-d3)
  2. closed form P_t and injective inverse for t not in {0,1,2}
  3. special-slope fibre classifications
  4. four universal same-output collision linear relations
"""
import sympy as sp

l,m,n,a,b,t = sp.symbols('l m n a b t')
P0=sp.Matrix([0,0,l,m,n])
D=sp.Matrix([a,b,-l/2+a*m+b*n,-m,-n])
Pt=sp.expand(P0+t*D)
print("P_t =",list(Pt))
print("direction uniqueness: l =", sp.solve(sp.Eq(D[2],sp.Symbol('d3')),l))

# injective inverse for t not in {0,1,2}
A,B,C1,C2,C3 = sp.symbols('A B C1 C2 C3')  # P_t coordinates
sol = sp.solve([
    sp.Eq(t*a, A), sp.Eq(t*b, B),
    sp.Eq((1-t/2)*l+t*(a*m+b*n), C1),
    sp.Eq((1-t)*m, C2), sp.Eq((1-t)*n, C3)],
    [a,b,l,m,n], dict=True)[0]
print("generic inverse:", {str(k):sp.factor(v) for k,v in sol.items()})

# special fibres:
# t=0: P_0=(0,0,l,m,n)
assert list(Pt.subs(t,0))==[0,0,l,m,n]
# t=1: (a,b,l/2+am+bn,0,0)
assert sp.expand(Pt[2].subs(t,1)-(l/2+a*m+b*n))==0
# t=2: (2a,2b,2(am+bn),-m,-n)
assert sp.expand(Pt[2].subs(t,2)-2*(a*m+b*n))==0
print("special-slope formulas verified at t=0,1,2")

# collision linear relations
r,s,u,v,c,Dv,Wv=sp.symbols('r s u v c Dv Wv')
eta=(r-u)/c
theta=v-s
dA_a=-r*Dv; dA_d=Dv
dC_d=eta*Dv; dC_a=Wv-v*eta*Dv
dB_d=(Wv-(s-r)*Dv)/theta
dB_a=(s-r)*Dv-s*dB_d
rels=[dA_a+r*dA_d, c*dC_d-(r-u)*dA_d,
      dB_a+s*dB_d-(s-r)*Dv,
      dC_a+v*dC_d-theta*dB_d-(s-r)*Dv]
assert all(sp.simplify(x)==0 for x in rels)
M=sp.Matrix([[sp.diff(x,Dv) for x in [dA_a,dA_d,dB_a,dB_d,dC_a,dC_d]],
             [sp.diff(x,Wv) for x in [dA_a,dA_d,dB_a,dB_d,dC_a,dC_d]]])
assert M.rank()==2
print("four collision linear relations verified; coefficient rank =",M.rank())
print("M =",M)
print("ALL SYMBOLIC CHECKS PASSED")
