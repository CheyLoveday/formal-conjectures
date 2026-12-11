"""Independent rank-of-apparition and common-H controls for Round 3."""
from math import gcd, isqrt, lcm
import json


def primes_to(bound):
    yes = bytearray([1]) * (bound + 1)
    yes[0:2] = b'\0\0'
    for p in range(2, isqrt(bound)+1):
        if yes[p]:
            yes[p*p::p] = b'\0' * (1 + (bound - p*p)//p)
    return tuple(i for i,b in enumerate(yes) if b)


FACTOR_PRIMES = primes_to(10**6)


def factors(value):
    assert 1 <= value <= 10**12
    result = {}
    for p in FACTOR_PRIMES:
        if p*p > value:
            break
        e = 0
        while value % p == 0:
            value //= p
            e += 1
        if e:
            result[p] = e
    if value > 1:
        result[value] = 1
    return result


def fundamental(D):
    a0 = isqrt(D)
    b, denominator, a = 0, 1, a0
    num_old, num, den_old, den = 0, 1, 1, 0
    while True:
        num_old, num = num, a*num + num_old
        den_old, den = den, a*den + den_old
        if num*num - D*den*den == 1:
            return num
        b = denominator*a-b
        denominator = (D-b*b)//denominator
        a = (a0+b)//denominator


def ranks():
    count = square_count = high_count = 0
    power_count = high_power_count = 0
    witnesses = {}
    for D in range(2, 201):
        if any(e > 1 for e in factors(D).values()):
            continue
        base = fundamental(D)
        history = [1]
        x = base
        while x <= 10**12:
            index = len(history)
            fx = factors(x)
            is_powerful = all(e >= 2 for e in fx.values())
            primes = [q for q,e in fx.items() if e%2]
            assert index in (1,2) or primes
            if not primes:
                square_count += 1
            else:
                d = 1
                index_lcm = modulus_bound = 1
                for q in primes:
                    d *= q
                    index_q = next((j for j in range(1,index) if history[j]%q == 0), index)
                    assert index % index_q == 0 and (index//index_q)%2 == 1
                    if q == 2:
                        assert index_q == 1 and index%2
                    else:
                        chi = 1 if q%4 == 1 else -1
                        assert (q-chi)%(4*index_q) == 0
                        assert pow(D,(q-1)//2,q) == chi%q
                        modulus_bound = lcm(modulus_bound, (q-chi)//4)
                    index_lcm = lcm(index_lcm, index_q)
                assert all(t%d for t in history[1:])
                assert index_lcm == index and modulus_bound%index == 0
                for p in factors(index):
                    if p==2:
                        continue
                    private = [q for q in primes if q!=2 and history[index//p]%q]
                    assert private and all(q%(4*p) in (1,4*p-1) for q in private)
                    if is_powerful:
                        assert all(fx[q]>=3 and fx[q]%2==1 for q in private)
                    if p>11:
                        high_count += 1
                        high_power_count += int(is_powerful)
                        witnesses.setdefault(p, {"D":D,"base":base,"index":index,
                                                 "x":x,"private_odd_primes":sorted(private)})
            power_count += int(is_powerful)
            count += 1
            history.append(x)
            x = 2*base*x-history[-2]
    return {"radicands":"squarefree 2..200", "coordinate_limit":10**12,
            "count":count,"square":square_count,"powerful":power_count,
            "obligations_with_p_above_11":high_count,
            "of_those_on_powerful_coordinates":high_power_count,
            "first_large_prime_witness":witnesses}


def common_h():
    def phases(h):
        return (h-1)*(4*h-1)**2, h*(4*h-3)**2

    def root_list(p):
        roots = {pow(i,3,p):i for i in range(1,p)}
        for h in range(p):
            left, right = phases(h)
            u = roots.get(left*pow(4,-1,p)%p)
            v = roots.get(right*pow(625,-1,p)%p)
            if u is not None and v is not None:
                assert (left - 4*u**3)%p == 0 and (right - 625*v**3)%p == 0
                return [h,u,v]
        raise AssertionError(f"No nonsingular nonzero-coordinate common H at {p}")

    rows = {p: root_list(p) for p in primes_to(97) if p>=7}
    f, g = phases(2)
    assert f*pow(4,-1,9)%9 == 1 and g*pow(625,-1,9)%9 == 8

    # Fixed nonzero inputs at bad primes. Exhaustive lifting to the stated modulus
    # independently checks the needed simple roots at 2 and 5.
    bad = {}
    for p, A, B, orientation in [(2,4,625,"left"),(5,4,625,"right")]:
        m = p**5
        roots = {pow(i,3,m):i for i in range(m) if gcd(i,p)==1}
        fixed = p
        candidates = []
        for h in range(m):
            F,G = phases(h)
            if orientation == "left" and (F-A*fixed**3)%m == 0:
                v=roots.get(G*pow(B,-1,m)%m)
                if v is not None:
                    candidates.append((h,fixed,v))
            if orientation == "right" and (G-B*fixed**3)%m == 0:
                u=roots.get(F*pow(A,-1,m)%m)
                if u is not None:
                    candidates.append((h,u,fixed))
        assert candidates
        h,u,v=candidates[0]
        F,G=phases(h)
        assert (F-A*u**3)%m == (G-B*v**3)%m == 0
        bad[p]={"modulus":m,"h_u_v":[h,u,v]}
    return {"phases":[4,5], "guarded":[4,625], "unit_roots_at_unramified_p_le_97":rows,
            "three_adic":{"H":2,"F_over_A_mod9":1,"G_over_B_mod9":8}, "bad_checks":bad}


if __name__ == "__main__":
    print(json.dumps({"even_index":ranks(), "common_H":common_h()}, indent=2))

