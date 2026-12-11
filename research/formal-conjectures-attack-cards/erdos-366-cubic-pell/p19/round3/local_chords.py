"""Check the three columns of the 19-adic elliptic logarithm by chord arithmetic."""

from __future__ import annotations

from dataclasses import dataclass
import json
from typing import Union

P = 19
MOD = P**2


@dataclass(frozen=True)
class Cubic:
    """An element of (Z/361Z)[t]/(t^3+t^2-6t-7), in ascending powers."""

    constant: int
    linear: int = 0
    quadratic: int = 0

    def coefficients(self):
        return tuple(c % MOD for c in (self.constant, self.linear, self.quadratic))

    def __add__(self, other):
        a = self.coefficients()
        b = as_cubic(other).coefficients()
        return Cubic(*((x + y) % MOD for x, y in zip(a, b)))

    __radd__ = __add__

    def __neg__(self):
        return Cubic(*(-c % MOD for c in self.coefficients()))

    def __sub__(self, other):
        return self + (-as_cubic(other))

    def __rsub__(self, other):
        return as_cubic(other) + (-self)

    def __mul__(self, other):
        coeff = [0] * 5
        for i, x in enumerate(self.coefficients()):
            for j, y in enumerate(as_cubic(other).coefficients()):
                coeff[i + j] += x * y
        for degree in (4, 3):
            high = coeff[degree]
            coeff[degree - 1] -= high
            coeff[degree - 2] += 6 * high
            coeff[degree - 3] += 7 * high
        return Cubic(*(x % MOD for x in coeff[:3]))

    __rmul__ = __mul__

    def __pow__(self, exponent: int):
        if exponent < 0:
            raise ValueError("power must be nonnegative")
        answer = Cubic(1)
        factor = self
        while exponent:
            if exponent & 1:
                answer *= factor
            exponent //= 2
            factor *= factor
        return answer

    def residue(self):
        # k(t) = (t - 6)^3 modulo 19, so this is the maximal-ideal residue.
        a, b, c = self.coefficients()
        return (a + 6 * b + 36 * c) % P

    def inverse(self):
        if self.residue() == 0:
            raise ZeroDivisionError("nonunit in the local cubic ring")
        # The ring has size 19^6 and its residue field size 19.
        inverse = self ** (18 * P**5 - 1)
        if self * inverse != Cubic(1):
            raise ArithmeticError("inverse verification failed")
        return inverse


def as_cubic(x: Union[Cubic, int]) -> Cubic:
    return x if isinstance(x, Cubic) else Cubic(x % MOD)


t = Cubic(0, 1)
a = t
b = t**2 - 5
c = 6 - t**2


def curve_value(point):
    x, y = point
    return y**2 - (x**3 + a * x**2 + b * x + c)


def local_log_column(base):
    """Compute w(19A)/19 mod 19, retaining the chart at infinity."""
    if curve_value(base) != Cubic(0):
        raise ValueError("chosen base fails the curve equation")
    x0, y0 = base
    x, y = base
    for n in range(1, 18):
        if n == 1:
            slope = (3*x**2 + 2*a*x + b) * (2*y).inverse()
        else:
            slope = (y-y0) * (x-x0).inverse()
        x_next = slope**2 - a - x - x0
        x, y = x_next, slope * (x-x_next) - y
        if curve_value((x, y)) != Cubic(0):
            raise ArithmeticError(f"multiple {n+1} fails the curve equation")

    # Add 18A to A without dividing by their nearly equal abscissas.
    h, k = x - x0, y - y0
    j = k**2 - (a + x + x0) * h**2
    numerator_y = k * (x * h**2 - j) - y * h**3
    # The homogeneous point is (h*j : numerator_y : h^3).
    if h == Cubic(0) or any(v % P for v in h.coefficients()):
        raise ArithmeticError("expected a nonzero difference in 19O / 361O")
    if j.residue() == 0 or numerator_y.residue() == 0:
        raise ArithmeticError("the computed infinity chart is invalid")
    formal_parameter = -h * j * numerator_y.inverse()
    if any(v % P for v in formal_parameter.coefficients()):
        raise ArithmeticError("the formal parameter is outside 19O")
    return [v // P for v in formal_parameter.coefficients()]


def determinant(u, v, w):
    return (u[0]*(v[1]*w[2]-w[1]*v[2])
            -v[0]*(u[1]*w[2]-w[1]*u[2])
            +w[0]*(u[1]*v[2]-v[1]*u[2])) % P


def main():
    R = (1-t, -t**2+t+4)
    T = (-4*t**2+t+23, -15*t**2+3*t+86)
    base = (Cubic(2), t+2)
    if curve_value(base) != Cubic(0):
        raise ArithmeticError("boundary witness failed the curve equation")
    u, v = local_log_column(R), local_log_column(T)
    w = [j % P for j in (2*base[1]).inverse().coefficients()]
    det = determinant(u, v, w)
    if (u, v, w, det) != ([7,4,14], [7,17,13], [2,10,9], 4):
        raise ArithmeticError("the group-law or tangent columns changed")
    if determinant(u, u, w) != 0:
        raise ArithmeticError("duplicate direction did not lose rank")
    if local_log_column((R[0], -R[1])) != [(-j) % P for j in u]:
        raise ArithmeticError("negating the point did not negate its log")
    try:
        local_log_column((T[0], T[1]+1))
    except ValueError:
        pass
    else:
        raise ArithmeticError("corrupt point passed the membership test")
    print(json.dumps({
        "modulus": MOD, "basis": ["1","t","t^2"],
        "scaled_formal_columns": [u,v], "rational_abscissa_tangent": w,
        "determinant_mod_19": det,
        "checks": {"boundary_on_curve": True, "chord_denominators_are_units_through_18": True,
                   "final_sum_reduces_to_infinity": True, "sign_control": True,
                   "corrupt_point_rejected": True, "duplicate_direction_determinant": 0}
    }, indent=2))


if __name__ == "__main__":
    main()
