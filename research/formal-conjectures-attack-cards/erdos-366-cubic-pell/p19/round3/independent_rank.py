"""An integer-arithmetic audit of the two-descent bound for the p=19 elliptic curve."""
import json
from itertools import product
from math import factorial, isqrt

# Coefficients listed in ascending order, with the monic term suppressed.
F = (-1,5,10,-20,-15,21,7,-8,-1)
D = (-7,-6,1)


class Quotient:
    """Integer power-basis arithmetic in (Z/m)[v] modulo a monic polynomial."""
    def __init__(self, coeff, modulus=None):
        self.coeff = coeff
        self.n = len(coeff)
        self.modulus = modulus
        self.zero = self.elt([])
        self.one = self.elt([1])
        self.gen = self.elt([0,1])

    def elt(self, coeff):
        a = list(coeff)
        a.extend([0] * max(0, self.n-len(a)))
        for i in range(len(a)-1, self.n-1, -1):
            lead = a[i]
            for j in range(self.n):
                a[i-self.n+j] -= lead*self.coeff[j]
        return tuple(x if self.modulus is None else x % self.modulus for x in a[:self.n])

    def add(self, *xs):
        return self.elt(map(sum, zip(*xs)))

    def scale(self, k, x):
        return self.elt(k*v for v in x)

    def mul(self, a, b):
        coeff = [0] * (2*self.n-1)
        for i,x in enumerate(a):
            for j,y in enumerate(b):
                coeff[i+j] += x*y
        return self.elt(coeff)

    def power(self, x, e):
        value = self.one
        while e:
            if e % 2:
                value = self.mul(value,x)
            x = self.mul(x,x)
            e //= 2
        return value

    def poly(self, f, x):
        h = self.zero
        for c in reversed(f):
            h = self.add(self.mul(h,x),self.scale(c,self.one))
        return h


def determinant(a):
    """Exact elimination by the Bareiss recurrence."""
    a = [list(row) for row in a]
    den = sign = 1
    for i in range(len(a)-1):
        k = next((k for k in range(i,len(a)) if a[k][i]),None)
        if k is None:
            return 0
        if k!=i:
            a[i],a[k] = a[k],a[i]
            sign = -sign
        p = a[i][i]
        for j in range(i+1,len(a)):
            for k in range(i+1,len(a)):
                num = p*a[j][k] - a[j][i]*a[i][k]
                assert num % den == 0
                a[j][k] = num//den
        den = p
    return sign*a[-1][-1]


def norm(r,x):
    return determinant([r.mul(x,r.power(r.gen,i)) for i in range(r.n)])


def generator_polynomials(r):
    # C_a(theta) = 2 cos(a pi/19).
    c = [r.scale(2,r.one),r.gen]
    for _ in range(2,18):
        c.append(r.add(r.mul(r.gen,c[-1]),r.scale(-1,c[-2])))
    return c


def least_sign(a):
    return min(a % 38,(-a) % 38)


def fingerprint(r,u):
    v = r.add(r.power(u,511),r.scale(-1,r.one))
    assert all(c % 2 == 0 for c in v)
    return sum((c//2) << i for i,c in enumerate(v))


def elliptic_rhs(r,t,x):
    t_sq = r.mul(t,t)
    return r.add(r.power(x,3),r.mul(t,r.power(x,2)),
                 r.mul(r.add(t_sq,r.scale(-5,r.one)),x),r.scale(6,r.one),r.scale(-1,t_sq))


def main():
    b = Quotient(F)
    q = Quotient(D)
    roots = generator_polynomials(b)
    j = b.scale(-1,b.add(roots[1],roots[7],roots[11]))
    assert b.poly((*D,1),j) == b.zero
    assert elliptic_rhs(b,j,b.gen) == b.zero
    degree_nine_discriminant = norm(b,b.poly(tuple(i*c for i,c in enumerate((*F,1)) if i),b.gen))
    degree_three_discriminant = -norm(q,q.poly(tuple(i*c for i,c in enumerate((*D,1)) if i),q.gen))
    assert (degree_nine_discriminant,degree_three_discriminant) == (19**8,19**2)
    principal_norms = [norm(b,b.elt(w)) for w in ([2,1],[-1,-2],[-1,-2,1])]
    assert principal_norms == [19,37,-113]
    assert 122*9**9 < factorial(9)*19**4 < 123*9**9
    prime_norms = []
    for p in range(2,123):
        if p==19 or any(p % d == 0 for d in range(2,isqrt(p)+1)):
            continue
        order = next(f for f in range(1,10) if pow(p,f,19) in {1,18})
        if p**order <= 122:
            prime_norms.append(p)
        if p in {2,3}:
            assert order==9
    assert prime_norms == [37,113]
    assert all(norm(b,roots[k]) == 1 for k in range(1,18,2))

    # Real roots of F in increasing order, encoded by a in 2 cos(a pi/19).
    order = list(range(17,0,-2))
    fibers = [sorted([least_sign(a*j) for j in [1,7,11]],reverse=True) for a in [1,3,9]]
    assert sorted(x for fiber in fibers for x in fiber)==sorted(order)
    real_index = {a:i for i,a in enumerate(order)}
    def sig(a):
        return 511 if a==-1 else sum(1<<i for i,j in enumerate(order) if least_sign(a*j)>9)
    gens = [-1]+order[:-1]
    b4 = Quotient(F,4)
    unit = [b4.scale(-1,b4.one) if a==-1 else b4.elt(roots[a]) for a in gens]
    sign_vectors = [sig(a) for a in gens]
    classes = [(0,b4.one)]
    for sign,u in zip(sign_vectors,unit):
        classes += [(s^sign,b4.mul(v,u)) for s,v in classes]
    assert len({s for s,u in classes}) == 512

    # Enumerate (X,Y) mod 8 with Y^2 = g(X) in O_K/8, without PARI.
    k8 = Quotient(D,8)
    residues = list(product(range(8),repeat=3))
    squares = {k8.mul(y,y) for y in residues}
    j4 = b4.elt(j)
    loc = {0} # the formal neighborhood at 2 and the identity
    sol_x = []
    for x in residues:
        if elliptic_rhs(k8,k8.gen,x) in squares:
            sol_x.append(x)
            loc.add(fingerprint(b4,b4.add(b4.poly(x,j4),b4.scale(-1,b4.gen))))
    assert loc == {0,32,84,116,386,418,470,502}
    admits_real, admits_both = [], []
    for mask,(s,u) in enumerate(classes):
        if all(tuple((s>>real_index[a])&1 for a in f) in {(0,0,0),(0,1,1)} for f in fibers):
            admits_real.append(mask)
            if fingerprint(b4,u) in loc:
                admits_both.append(mask)
    assert len(admits_real) == 8 and len(admits_both) == 4
    return {"class_group_minkowski_bound_floor":122,"principal_norms":principal_norms,
            "power_basis_discriminants_B_K":[degree_nine_discriminant,degree_three_discriminant],
            "ramified_prime":19,"split_primes_in_bound":prime_norms,
            "real_root_labels_in_increasing_order":order,"cubic_fibers_in_root_order":fibers,
            "signature_generators_by_label":gens,"negative_sign_bitmasks":sign_vectors,
            "real_signature_count":len(classes),"integral_residue_abscissae_mod_8":len(sol_x),
            "local_fingerprints":sorted(loc),"real_unit_class_masks":admits_real,
            "real_and_local_unit_class_masks":admits_both,
            "upper_bound_on_rank":2}


if __name__ == "__main__":
    print(json.dumps(main(),indent=2))
