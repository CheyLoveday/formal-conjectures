import itertools, random, sympy as sp

# 1) m2 nonlinear family generic Jacobian ranks (char 0 / p>2)
l,m,n,a,b,t=sp.symbols('l m n a b t')
# d = (a, b, -l/2+a*m+b*n, -m, -n); P0=(0,0,l,m,n)
d=[a,b,-l/sp.Integer(2)+a*m+b*n,-m,-n]
P0=[sp.Integer(0),sp.Integer(0),l,m,n]
P=[sp.expand(P0[i]+t*d[i]) for i in range(5)]
vars5=[l,m,n,a,b]
J=sp.Matrix([[sp.diff(Pi,v) for v in vars5] for Pi in P])
print("m2 family: symbolic rank per slope")
for tv in [0,1,2,-1,3,sp.Rational(1,2)]:
    Jt=J.subs(t,tv)
    r=Jt.rank()
    print("  t=",tv,"rank=",r,"corank=",5-r)

# 2) random nonlinear polynomial maps F_p^2 -> F_p^2, degree 2, Jacobian rank budget
def poly_eval(coeffs,x,y,p):
    # coeffs for monomials 1,x,y,x^2,xy,y^2
    c0,cx,cy,cxx,cxy,cyy=coeffs
    return (c0+cx*x+cy*y+cxx*x*x+cxy*x*y+cyy*y*y)%p
def deriv(coeffs,x,y,p):
    c0,cx,cy,cxx,cxy,cyy=coeffs
    return ((cx+2*cxx*x+cxy*y)%p,(cy+cxy*x+2*cyy*y)%p)
def jac_rank(p,a_coeffs,d_coeffs,t,points):
    # rank of D(a+t d) over F_p: compute at random points, take max rank
    best=0
    for x,y in points:
        ax,ay=deriv(a_coeffs,x,y,p); dx,dy=deriv(d_coeffs,x,y,p)
        r1=((ax+t*dx)%p,(ay+t*dy)%p)
        r2=((deriv(a_coeffs,(x+1)%p,y,p)[0]+t*deriv(d_coeffs,(x+1)%p,y,p)[0]),(deriv(a_coeffs,(x+1)%p,y,p)[1]+t*deriv(d_coeffs,(x+1)%p,y,p)[1]))
        # simpler: construct 2x2 jacobian of first two output coords if m=2
        pass
    return None
random.seed(1)
p=5
pts=[(x,y) for x in range(p) for y in range(p)]
viol=0; checked=0
for trial in range(2000):
    ac=[random.randrange(p) for _ in range(6)]
    dc=[random.randrange(p) for _ in range(6)]
    ranks=[]
    for t in [0,1,2]:
        # Jacobian of map F_t: F_p^2 -> F_p^2 (two quadratic forms); rank max at points
        mr=0
        for x,y in pts:
            j11=(deriv(ac,x,y,p)[0]+t*deriv(dc,x,y,p)[0])%p
            j12=(deriv(ac,x,y,p)[1]+t*deriv(dc,x,y,p)[1])%p
            # second output coordinate is same ac[1]? wait ac are coeffs of scalar poly? need 2-coordinate maps
            # We'll instead treat F_t as scalar? Let's skip this half-baked test.
            mr=max(mr, 1 if (j11 or j12) else 0)
        ranks.append(mr)
    # placeholder
    break
print("placeholder")
