"""Exact finite controls for Pell index deletion, prime ownership, and local lifts."""
import json
from math import gcd, isqrt


def trace_pair(base, degree, modulus=None):
    """Return T_degree(base), T_{degree+1}(base) by Chebyshev doubling."""
    def red(value):
        return value if modulus is None else value % modulus

    if degree == 0:
        return red(1), red(base)
    a, b = trace_pair(base, degree // 2, modulus)
    middle = red(2 * a * b - base)
    if degree % 2:
        return middle, red(2 * b * b - 1)
    return red(2 * a * a - 1), middle


def trace(base, degree, modulus=None):
    return trace_pair(base, degree, modulus)[0]


def connector(base, prime, modulus=None):
    """Independent recurrence Q_1=1, Q_3=2S-1 at successive odd degrees."""
    previous, current = 1, 2 * base - 1
    if prime == 1:
        return 1
    for _ in range((prime - 3) // 2):
        previous, current = current, 2 * base * current - previous
        if modulus is not None:
            current %= modulus
    return current if modulus is None else current % modulus


def depth(value, prime):
    assert value != 0
    exponent = 0
    while value % prime == 0:
        value //= prime
        exponent += 1
    return exponent


def factor(value):
    answer = {}
    divisor = 2
    while divisor * divisor <= value:
        if value % divisor == 0:
            exponent = depth(value, divisor)
            answer[divisor] = exponent
            value //= divisor**exponent
        divisor = 3 if divisor == 2 else divisor + 2
    if value > 1:
        answer[value] = 1
    return answer


def defects(lower):
    left = {p for p, e in factor(lower).items() if e < 2}
    right = {p for p, e in factor(lower + 1).items() if e < 3}
    return sorted(left | right)


def local_depth(coordinate, sign, prime):
    # The cap of three retains exactly the depth needed by either fullness mark.
    residue = (coordinate + sign) % (2 * prime**3)
    return 3 if residue == 0 else min(3, depth(residue // 2, prime))


def square_division(primes):
    counts = {}
    for p in primes:
        checked = [0, 0, 0]
        for base in range(2, 4 * p + 2):
            for n in (1, 2, 3, 4, 5):
                modulus = 2 * p**3
                c = trace(base, n, modulus)
                b = trace(base, p * n, modulus)
                x = trace(base, p * p * n, modulus)
                if x % 2 == 0:
                    continue
                assert c % 2 == b % 2 == 1
                assert trace(b, p, modulus) == x
                values = [local_depth(b, sign, p) for sign in (-1, 1)]
                assert all(e in (0, 3) for e in values)
                checked[0] += 1
                checked[1] += values[0] != 0
                checked[2] += values[1] != 0
        assert min(checked) > 0
        counts[p] = checked
    return counts


def marked_depths(primes):
    result = {}
    for p in primes:
        rows = []
        for base, sign in ((2*p+1, -1), (2*p-1, 1), (2*p*p-1, 1)):
            c = connector(-base if sign == -1 else base, p)
            x = trace(base, p)
            assert (base + sign) * c**2 == x + sign
            rows.append(depth((x + sign) // 2, p))
        assert rows == [3, 3, 4]
        result[p] = rows
    return result


def ternary_depths():
    counts = [0, 0, 0]
    maximum = [0, 0, 0]
    for w in range(1, 730):
        if w % 3 == 0:
            continue
        for row, (base, sign, target) in enumerate((
            (6*w+1, -1, 3+2*depth(4*w+1, 3)),
            (6*w-1, 1, 3+2*depth(4*w-1, 3)),
            (18*w-1, 1, 4),
        )):
            assert depth((trace(base, 3) + sign) // 2, 3) == target
            counts[row] += 1
            maximum[row] = max(maximum[row], target)
    assert all(value > 5 for value in maximum[:2])
    return {"counts": counts, "largest_depth": maximum}


def reflect_minimum(primes):
    audited = 0
    positive_defects = 0
    for i, p in enumerate(primes[:-2]):
        s = primes[i+1] * primes[i+2]
        assert gcd(s, p * (p*p - 1)) == 1
        for base in range(3, 1500, 2):
            top = trace(base, s, 2 * p**3)
            for sign in (-1, 1):
                old = local_depth(base, sign, p)
                new = local_depth(top, sign, p)
                assert old == new
                if old in (1, 2):
                    positive_defects += 1
                audited += 1
    return {"signed_halves": audited, "depth_one_or_two": positive_defects}


def root_mod_cube(p, q):
    root = next(x for x in range(q) if connector(x, p, q) == 0)
    for n in (1, 2):
        lifts = [x for j in range(q) if connector(x := root + j * q**n, p, q**(n+1)) == 0]
        assert len(lifts) == 1
        root = lifts[0]
    return root


def named_cube_control():
    p, q = 13, 53
    assert (q-1) % (2*p) == 0
    q3 = q**3
    residue = root_mod_cube(p, q)
    n0 = ((residue - 1) * pow(8, -1, q3)) % q3
    # S=8n+1 = -1 mod p gives H=p*unit. Insist n is odd and n,H are squarefree.
    n0 += q3 * ((-pow(4, -1, p) - n0) * pow(q3, -1, p) % p)
    for i in range(1000):
        n = n0 + i*p*q3
        upper = 4*n + 1
        if n < 2 or n % 2 == 0 or gcd(n*upper, 3*5*7*11) != 1:
            continue
        if upper % (p*p) == 0:
            continue
        if any(e != 1 for e in factor(n).values()) or any(e != 1 for e in factor(upper).values()):
            continue
        base = 8*n+1
        right = connector(base, p)
        if depth(right, q) != 3:
            continue
        lower = 4*n
        assert min(defects(lower)) == p and depth(upper, p) == 1
        D = n * upper
        assert base*base - 16*D == 1
        assert all(isqrt(1+D*y*y)**2 != 1+D*y*y for y in (1, 2, 3))
        assert depth(right, p) == 1 and gcd(right, upper) == p
        assert (trace(base, p)+1)//2 == upper * right * right
        return {"p":p, "q":q, "D":D, "base":base, "fundamental_y":4,
                "lower_factors":factor(lower), "upper_factors":factor(upper),
                "right_connector":right, "q_depth":3,
                "right_connector_mod_q4":right % q**4}
    raise AssertionError("The promised private-cube control was absent from the panel")


def one_move_examples():
    result = []
    for base, p in ((41, 3), (33, 17)):
        lower = (base-1)//2
        left = abs(connector(-base, p))
        right = connector(base, p)
        assert (trace(base, p)-1)//2 == lower*left**2
        assert (trace(base, p)+1)//2 == (lower+1)*right**2
        new = sorted(q for q,e in factor(right).items() if e==1 and (lower+1) % q)
        old = defects(lower)
        assert p == min(old)
        predicted = sorted((set(old) - {p}) | set(new))
        # Factor only original coordinates/connectors, then check the predicted depth at
        # each possible top deficiency directly. The left connector brings only squares.
        domain = set(factor(lower)) | set(factor(lower+1)) | set(factor(right))
        x = trace(base, p)
        actual = sorted(q for q in domain if depth((x-1)//2,q)==1
                        or depth((x+1)//2,q) in (1,2))
        assert actual == predicted
        assert all(q % (2*p) in (1,2*p-1) for q in new)
        result.append({"base":base, "p":p, "old":old, "new":new, "after":actual,
                       "right_connector_factors":factor(right)})
    assert result[0]["new"] == [] and result[0]["after"] == [5,7]
    assert result[1]["old"] == [17] and result[1]["new"]
    return result


def local_control():
    # The rational point (1,1/5) clears all primes other than five, including 3.
    moduli = [2**8, 3**6, 7**3, 13**3, 19**3]
    for m in moduli:
        v = pow(5, -1, m)
        assert (625*v**3-4-1) % m == 0
    m = 5**8
    root = next(u for u in range(m) if (4*u**3+1) % m == 0)
    assert (625*0**3-4*root**3-1) % m == 0
    assert 9**2 - 5*4**2 == 1
    assert all(isqrt(1+5*y*y)**2 != 1+5*y*y for y in (1,2,3))
    assert factor(12167) == {23:3} and factor(12168) == {2:3, 3:2, 13:2}
    assert defects(8) and not deficits_reversed(8)
    return {"fundamental_index_one":[4,5], "rational_roots":[1,"1/5"],
            "other_moduli":moduli, "five_adic_modulus":m, "five_adic_u":root,
            "reverse_valid_source":[12167,12168]}


def deficits_reversed(lower):
    return [p for p,e in factor(lower).items() if e<3] + [p for p,e in factor(lower+1).items() if e<2]


if __name__ == "__main__":
    primes = (3, 5, 7, 11, 13, 17, 19, 23, 29, 31)
    result = {"square_division":square_division(primes),
              "above_three_owner_depths":marked_depths(primes[1:]),
              "three_depth":ternary_depths(), "multiple_deletion":reflect_minimum(primes),
              "actual_steps":one_move_examples(), "index_one":local_control(),
              "large_prime_private_cube":named_cube_control()}
    print(json.dumps(result, indent=2))

