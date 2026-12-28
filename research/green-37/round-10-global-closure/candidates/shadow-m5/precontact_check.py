from fractions import Fraction as F
import math
def R(h): return 2*(h-1)**2/h
def budget(h): return h+(2*h-2)/h
def z0(h): return 1/(h-1)
def b(h): return 1+z0(h)-h
def delta(h): return -(h**3-4*h+2)/(h*(h-1))
def wold(h): return 2*h-2-b(h)
h=F(5,3)
print("R(5/3)=",R(h), float(R(h)))
print("budget(5/3)=",budget(h), " = 37/15?", budget(h)==F(37,15))
print("3h-2-R=",3*h-2-R(h))
print("z0(5/3)=",z0(h),"1+z0=",1+z0(h),"(=5/2?)",1+z0(h)==F(5,2))
print("b(5/3)=",b(h),"(=5/6?)",b(h)==F(5,6))
print("a/h(5/3)=",(2*h-2)/h,"(=4/5?)",(2*h-2)/h==F(4,5))
print("w_old(5/3)=",wold(h),"(=1/2?)",wold(h)==F(1,2))
print("delta(5/3)=",delta(h),"(=1/30?)",delta(h)==F(1,30))
print("R - w_old == delta for generic h?", all(R(g)-wold(g)==delta(g) for g in [F(8,5),F(17,10),F(7,4)]))
print("budget(5/3)-5/2=",budget(h)-F(5,2),"  R-1/2=",R(h)-F(1,2))
# alpha root
alpha=(1+math.sqrt(33/27))**(1/3)+(1-math.sqrt(33/27))**(1/3)  # unstable form; use numeric search
lo,hi=1.5,1.7
for _ in range(200):
    m=(lo+hi)/2
    if m**3-4*m+2<0: lo=m
    else: hi=m
print("alpha=",repr(lo)," delta(alpha)->",-(lo**3-4*lo+2)/(lo*(lo-1)))
print("Delta(h)=(h-1)(2-h)/h at 5/3 =",(h-1)*(2-h)/h)
print("a_y=H(A|Y)=3h-2 at 5/3:",3*h-2)
