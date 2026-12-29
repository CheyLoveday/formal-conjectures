#!/usr/bin/env python3
import sympy as sp
h=sp.symbols('h', positive=True)
a=2*h-2
T=h+a/h
z0=1/(h-1)
delta=sp.simplify(1+z0-T)
print("T =",sp.simplify(T))
print("delta =",sp.factor(delta))
print("delta formula check =",sp.simplify(delta-(4*h-2-h**3)/(h*(h-1))))
w_old=sp.simplify(3*h-2-1-z0)
R=sp.simplify(a-a/h)
print("w_old =",sp.simplify(w_old)," R-w_old =",sp.simplify(R-w_old)," equals delta?",sp.simplify(R-w_old-delta)==0)

xs,xv,xr,zr,K,J,w,y,q=sp.symbols('xs xv xr zr K J w y q')
# exact normalized identities
Wsol=sp.solve(sp.Eq(xr+zr-K, 3*h-xs-xv-w), w)[0]
Jsol=h-xr-w
print("w =",sp.simplify(Wsol))
print("J =",sp.simplify(Jsol))
print("J+K-(z+xs+xv-2h) =",sp.simplify(Jsol+K-(zr+xs+xv-2*h)))
# boundary
w_b=sp.simplify(Wsol.subs({xs:1,xv:1,xr:1,zr:z0,K:0}))
print("w boundary =",sp.simplify(w_b)," R-w_b =",sp.simplify(R-w_b)," target deficit T-(1+z0) =",sp.simplify(T-(1+z0)))

# first-order stability with general q,xv errors
rho,as_,av,au,bx,bz,kappa=sp.symbols('rho as av au bx bz kappa')
qg=2-rho
xvg=1-av
xsg=1-as_
z0q=(h*qg-2*h+xvg)/(h-1)
xrg=1-bx
zrg=z0q-bz
Kg=kappa
Hzw=xrg+zrg-Kg
expr=sp.simplify(T-Hzw)
print("T - H(Z,W)/L =",sp.factor(expr))
# rewrite in terms of delta, bx+bz+kappa etc
S=bx+bz+kappa
print("check expr - (S-delta+(h*rho+av)/(h-1)) =",sp.simplify(expr-(S-delta+(h*rho+av)/(h-1))))

# second-cut upper y bound: y <= (h*(1+z0q)-3h+xs+xv)/(h-1), with eta=y-h
etag=sp.symbols('eta')
yup=sp.simplify((h*(1+z0q)-3*h+xsg+xvg)/(h-1))
print("y_upper - h =",sp.simplify(yup-h))
print("y_upper - (h + delta*z0) at zero errors and rho=0 =",sp.simplify(yup.subs({rho:0,as_:0,av:0})-h), "delta*z0=",sp.simplify(delta*z0))
# lower y >= h+q-xu-xv -> eta >= -rho+au+av
print("lower eta >= -rho+au+av")

# violation necessary conditions in Sat(h) limit rho,as,av,au=0:
print("violation requires bx+bz+kappa < delta =",delta)
print("at h=5/3 delta,num =",sp.simplify(delta.subs(h,sp.Rational(5,3))), "delta*(h-1)=",sp.simplify((delta*(h-1)).subs(h,sp.Rational(5,3))), "delta*(h-1)/h=",sp.simplify((delta*(h-1)/h).subs(h,sp.Rational(5,3))))
print("z0 at 5/3 =",z0.subs(h,sp.Rational(5,3)),"1-delta=",sp.simplify(1-delta.subs(h,sp.Rational(5,3))),"z0-delta=",sp.simplify((z0-delta).subs(h,sp.Rational(5,3))))
print("b_old = 1+z0-h at 5/3 =",sp.simplify((1+z0-h).subs(h,sp.Rational(5,3))),"a/h=",sp.simplify((a/h).subs(h,sp.Rational(5,3))))
# roots of delta numerator
print("delta numerator roots:",sp.solve(4*h-2-h**3,h))
