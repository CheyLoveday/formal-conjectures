"""Check the 19-adic directions using rational affine group law in the cubic field."""
import json
from fractions import Fraction
from independent_rank import D, Quotient, elliptic_rhs

K = Quotient(D)
t = K.gen
one = K.one


def minus(a,b):
    return K.add(a,K.scale(-1,b))


def det3(a):
    x,y,z=a
    return (x[0]*(y[1]*z[2]-y[2]*z[1])
            -x[1]*(y[0]*z[2]-y[2]*z[0])
            +x[2]*(y[0]*z[1]-y[1]*z[0]))


def reciprocal(u):
    cols = [u,K.mul(u,t),K.mul(u,K.mul(t,t))]
    d = det3(cols)
    assert d
    v = tuple(Fraction(det3(cols[:i]+[one]+cols[i+1:]),d) for i in range(3))
    assert K.mul(u,v) == one
    return v


def quotient(u,v):
    return K.mul(u,reciprocal(v))


def on_curve(P):
    return P is None or K.mul(P[1],P[1]) == elliptic_rhs(K,t,P[0])


def add_points(P,Q):
    if P is None or Q is None:
        return Q if P is None else P
    x,y = P
    X,Y = Q
    if x==X:
        if y==K.scale(-1,Y):
            return None
        assert y==Y
        gprime = K.add(K.scale(3,K.mul(x,x)),K.scale(2,K.mul(t,x)),K.mul(t,t),K.scale(-5,one))
        slope = quotient(gprime,K.scale(2,y))
    else:
        slope = quotient(minus(Y,y),minus(X,x))
    nx = K.add(K.mul(slope,slope),K.scale(-1,t),K.scale(-1,x),K.scale(-1,X))
    r = nx,minus(K.mul(slope,minus(x,nx)),y)
    assert on_curve(r)
    return r


def mult19(P):
    # Successive doubling, then add 2P and P.
    double=add_points(P,P)
    four=add_points(double,double)
    eight=add_points(four,four)
    return add_points(add_points(add_points(eight,eight),double),P)


def v19(x):
    if x==0:
        return 10**6
    q=Fraction(x)
    def depth(n):
        k=0
        while n % 19==0:
            k+=1
            n//=19
        return k
    return depth(q.numerator)-depth(q.denominator)


def mod19(x):
    q=Fraction(x)
    assert q.denominator % 19
    return q.numerator*pow(q.denominator,-1,19)%19


def main():
    P = (K.elt([2]),K.elt([2,1]))
    R = (K.elt([1,-1]),K.elt([4,1,-1]))
    T = (K.elt([23,1,-4]),K.elt([86,3,-15]))
    assert all(on_curve(p) for p in [P,R,T])
    columns = []
    inverse_x_depths=[]
    for point in [R,T]:
        x,y=mult19(point)
        depth=min(v19(n) for n in reciprocal(x))
        assert depth>=1
        inverse_x_depths.append(depth)
        w=quotient(K.scale(-1,x),y)
        assert min(v19(n) for n in w)==1
        columns.append([mod19(Fraction(n,19)) for n in w])
    tangent=reciprocal(K.scale(2,P[1]))
    assert all(v19(n)>=0 for n in tangent)
    columns.append([mod19(n) for n in tangent])
    determinant=det3(columns)%19
    assert determinant==4
    return {"basis":["1","t","t^2"],"depth_19_of_inverse_x_19R_and_19T":inverse_x_depths,
            "columns_19R_19T_tangent_at_P":columns,
            "determinant_mod_19":determinant}


if __name__ == "__main__":
    print(json.dumps(main(),indent=2))
