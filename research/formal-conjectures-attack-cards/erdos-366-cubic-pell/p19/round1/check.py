"""Reconstruct the private-prime connector from its unsigned half trace."""
from math import isqrt, gcd
import json


def chebyshev(n, x):
    previous, current = 1, x
    for _ in range(1,n):
        previous, current = current, 2*x*current-previous
    return current


def q(n,s):
    previous, current = 1, 2*s-1
    for _ in range(3,n,2):
        previous, current = current, 2*s*current-previous
    return current


def run():
    coefficients = [-1,5,10,-20,-15,21,7,-8,-1,1]
    for s in range(1,501):
        actual = sum(c*(2*s)**i for i,c in enumerate(coefficients))
        assert actual == q(19,s) and (s+1)*actual**2 == chebyshev(19,s)+1
        assert actual+1 == 2*chebyshev(5,s)*q(9,s)
        assert q(9,s) == (2*s-1)*(8*s**3-6*s-1)
    assert (q(19,1),q(19,-1),q(19,0),q(7,3)) == (1,-19,-1,169)
    lifted = next(v for v in range(1,19**2,19) if (v*v-q(19,39)) % 19**2 == 0)
    return {"coefficients_ascending_in_2S":coefficients,"trace_controls":500,
            "Q7_at_3":169,"depth_one_control_mod_361":{"seed":39,"root":lifted},
            "least_seed_progression_modulus":1368}


if __name__ == "__main__":
    print(json.dumps(run(),indent=2))
