"""Independently check the coefficient-six correspondence and two reduction detectors."""

import json

P = 47
F = (1, -6, -15, 35, 35, -56, -28, 36, 9, -10, -1, 1)
FIELD_MOD_2 = sum((c % 2) << i for i, c in enumerate(F))


def value(coefficients, argument):
    result = 0
    for coefficient in reversed(coefficients):
        result = result * argument + coefficient
    return result


def symbol(value, prime):
    result = pow(value % prime, (prime - 1) // 2, prime)
    assert result in (0, 1, prime - 1)
    return -1 if result == prime - 1 else result


def allowed_abscissas(prime):
    roots = [root for root in range(prime) if value(F, root) % prime == 0]
    assert len(roots) == len(F) - 1
    allowed = []
    for x in range(prime):
        if all(symbol((x - root) * (646 - root), prime) >= 0 for root in roots):
            allowed.append(x)
    assert allowed == [646 % prime]
    return roots, allowed


def double(point, prime):
    if point is None:
        return None
    x, y = point
    if y == 0:
        return None
    slope = 3 * x * x * pow(2 * y, -1, prime) % prime
    doubled_x = (slope * slope - 2 * x) % prime
    return doubled_x, (slope * (x - doubled_x) - y) % prime


def elliptic_reduction():
    roots, allowed = allowed_abscissas(P)
    assert [h for h in range(P) if (24 * h**3 - 2) % P in allowed] == [3]
    alpha = 13
    assert alpha in roots
    delta = (646 - alpha) % P
    beta = (2 + alpha) % P
    constant = -9 * delta**3 * beta % P
    known = (18 * delta % P, 3 * delta**2 % P)
    points = [None] + [
        (x, y) for x in range(P) for y in range(P) if (y * y - x**3 - constant) % P == 0
    ]
    subgroup = {double(point, P) for point in points}
    assert constant == 15 and known == (20, 42)
    assert len(points) == 48 and len(subgroup) == 24
    assert known in points and known not in subgroup
    assert (known[0], -known[1] % P) not in subgroup
    # At the second good prime cubing is also bijective, so there are 138 points.
    r2, _ = allowed_abscissas(137)
    assert all((646 - alpha) % 137 and (2 + alpha) % 137 for alpha in r2)
    assert len({x**3 % 137 for x in range(137)}) == 137
    return {
        "roots_mod_47": roots,
        "allowed_abscissas_mod_47": allowed,
        "upper_cube_root_mod_47": 3,
        "chosen_root_mod_47": alpha,
        "curve_constant": constant,
        "known_point": known,
        "group_order_mod_47": len(points),
        "double_subgroup_size_mod_47": len(subgroup),
        "known_point_in_double_subgroup": known in subgroup,
        "group_order_mod_137": 138,
    }


def multiply_gf2(first, second):
    result = 0
    while second:
        if second & 1:
            result ^= first
        second >>= 1
        first <<= 1
        if first & (1 << 11):
            first ^= FIELD_MOD_2
    return result


def power_gf2(base, exponent):
    result = 1
    while exponent:
        if exponent & 1:
            result = multiply_gf2(result, base)
        exponent >>= 1
        base = multiply_gf2(base, base)
    return result


def trace_gf2(element):
    total = 0
    for _ in range(11):
        total ^= element
        element = multiply_gf2(element, element)
    return total


def dyadic_check():
    alpha = 2  # Bit i is the coefficient of alpha**i.
    gamma = power_gf2(alpha, pow(3, -1, 2047))
    assert power_gf2(gamma, 3) == alpha
    inverse_gamma = power_gf2(gamma, 2046)
    delta = alpha
    # x(P)=18δ and x(2P)=36(83+α), so their x minus the unique local
    # 2-torsion root disagree in the mod-four square obstruction.
    assert multiply_gf2(inverse_gamma, gamma) == 1
    assert trace_gf2(inverse_gamma) == 1
    inverse_delta = power_gf2(delta, 2046)
    double_point_coefficient = multiply_gf2(alpha ^ 1, inverse_delta)
    assert trace_gf2(multiply_gf2(inverse_gamma, double_point_coefficient)) == 0
    return {
        "gamma_mod_2": gamma,
        "inverse_gamma_mod_2": inverse_gamma,
        "trace_inverse_gamma": trace_gf2(inverse_gamma),
        "trace_for_double_point_mod_8": 0,
    }


def source_controls():
    left_defect_h = [h for h in range(23**2) if (6 * h**3 - 1) % 23 == 0]
    lost = [h for h in left_defect_h if (6 * h**3 - 1) % (23**2) == 0]
    assert len(left_defect_h) == 23 and all(h % 23 == 3 for h in left_defect_h)
    assert lost == [371]
    assert value(F, -2) == -23
    assert value(tuple(i * F[i] for i in range(1, len(F))), -2) % 23 == 0
    _, possible_mod_139 = allowed_abscissas(139)
    half = (possible_mod_139[0] + 2) * pow(4, -1, 139) % 139
    assert half == 162 % 139 and symbol(half, 139) == -1
    assert 6 * 3**3 == 162
    q = value(F, 646)
    assert q == 8163464078754032316632794368121 and q % 162
    return {
        "left_defect_residue_mod_23": 3,
        "excluded_lift_mod_529": 371,
        "upper_half_mod_139": half,
        "upper_half_is_nonsquare_mod_139": True,
        "exact_unmarked_control": {"h": 3, "L": 161, "H": 162, "norm_v": 1, "q": q},
    }


if __name__ == "__main__":
    print(json.dumps({
        "source": source_controls(),
        "good_odd_reductions": elliptic_reduction(),
        "dyadic_reduction": dyadic_check(),
    }, indent=2))
