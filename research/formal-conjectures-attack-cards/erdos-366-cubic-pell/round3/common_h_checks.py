"""Finite-field completion of the common-H genus-four argument."""
from functools import cache
from math import isqrt
import json


def is_prime(n):
    return n >= 2 and all(n % j for j in range(2, isqrt(n)+1))


def f(h):
    return (h-1)*(4*h-1)**2


@cache
def cubes(p):
    return {pow(x,3,p) for x in range(p)}


@cache
def representatives(p):
    seen, reps = {0}, []
    for x in range(1,p):
        if x not in seen:
            reps.append(x)
            seen.update(x*y % p for y in cubes(p))
    return reps


def common(p,A,B):
    left = {A*x % p for x in cubes(p)}
    right = {B*y % p for y in cubes(p)}
    return any(f(h)%p in left and (f(h)+1)%p in right for h in range(p))


def diagonal(p,A,B):
    return bool({A*x % p for x in cubes(p)} & {(B*y-1)%p for y in cubes(p)})


def collect_table():
    table=[]
    for p in range(5,101):
        if not is_prime(p):
            continue
        reps=representatives(p)
        missing=[[a,b] for a in reps for b in reps if not common(p,a,b)]
        if missing:
            table.append({"p":p,"representatives":reps,"missing":missing})
    assert table == [
        {"p":7, "representatives":[1,2,3],"missing":[[2,2]]},
        {"p":13,"representatives":[1,2,4],"missing":[[2,4],[4,2]]},
        {"p":19,"representatives":[1,2,4],"missing":[[2,2]]},
    ]
    return table


def verify_all_unit_pairs(table):
    bad = {row["p"]: row["missing"] for row in table}
    total = 0
    for p in range(5,101):
        if not is_prime(p):
            continue
        inv = {pow(x,-3,p) for x in range(1,p)}
        unit = set(range(1,p))
        classes = {r: {r*x % p for x in inv} for r in representatives(p)}
        failed = {(a,b) for i,j in bad.get(p,[]) for a in classes[i] for b in classes[j]}
        observed = set()
        for h in range(p):
            # Direct integer trace, independent of the two factored forms.
            trace = 2*h-1
            left = (4*trace**3-3*trace-1)//2 % p
            right = (left+1)%p
            As = {left*x%p for x in inv} if left else unit
            Bs = {right*y%p for y in inv} if right else unit
            observed.update((a,b) for a in As for b in Bs)
        assert len(observed)+len(failed)==(p-1)**2 and observed.isdisjoint(failed)
        total+=(p-1)**2
    return total


def controls():
    primes=[q for q in range(17,302) if is_prime(q)]
    out={}
    for q in primes:
        for r in primes:
            if q==r:
                continue
            A,B=q**4,r**4
            if B%q not in cubes(q) or A%r not in cubes(r):
                continue
            if not common(9,A,B) or not common(7,A,B):
                continue
            for bad,other in [(13,19),(19,13)]:
                if bad not in out and not common(bad,A,B) and common(other,A,B):
                    assert all(diagonal(m,A,B) for m in [7,9,bad,other])
                    affine = next((x,y) for x in range(bad) for y in range(bad)
                                  if (B*y**3-A*x**3-1)%bad==0)
                    out[bad]={"left_prime":q,"right_prime":r,"A":A,"B":B,
                              "diagonal_solution_mod_bad_prime":list(affine)}
            if len(out)==2:
                return out
    raise AssertionError("missing shared-H control")


def three_adic_checks():
    for a in range(9):
        for b in range(9):
            if a%3 == b%3 == 0:
                continue
            formula = a in (1,8) or b in (1,8) or (a in (4,5) and b in (4,5))
            assert common(9,a,b) == formula
    h2_units={h*(12*h-1)**2%9 for h in range(9) if h%3}
    assert h2_units == {1,2,4,5,7,8}
    return {"coprime_mod_3_coefficient_pairs_mod_9":72,"H2_unit_classes":sorted(h2_units)}


if __name__ == "__main__":
    table = collect_table()
    print(json.dumps({"bad_good_reduction_classes":table,
                      "direct_integer_trace_unit_pairs_checked":verify_all_unit_pairs(table),
                      "diagonal_only_controls":controls(),"three_adic":three_adic_checks()},indent=2))
