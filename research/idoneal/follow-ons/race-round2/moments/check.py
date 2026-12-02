"""Verify the two-block polynomial majorant with integer frequency gaps and rational moments."""
import argparse
from collections import defaultdict
from fractions import Fraction as F
import hashlib
import json
from math import comb
import os
from pathlib import Path
import subprocess
import tempfile

HERE = Path(__file__).resolve().parent
CENSUS = HERE.parent.parent / "snakemath/prime-race/beta-census-3000.txt"
CENSUS_SHA = "9a813e175dba97ecbd3d8816543fdd096f2dec478b077cd198cedb5273c4cb18"
BLOCK = 100
SCALE = 2**42
# Each line gives 10^4 a, then the rows of 10^4 Q_1 and 10^4 Q_2.
# The monomial order is 1, U, A, B, U^2, UA, A^2.
PARAMETERS = {
    "first-round": (23471, [11442,10165,10178,10098,-5714,-8779,-3350],
                    [-548,-6236,-2751,6510,-4148,-9373,-1854]),
    "sharpened": (24283, [11793,10235,10259,10248,-5772,-9151,-3565],
                  [-554,-6325,-3088,6867,-4188,-9614,-2215]),
}
MONOMIALS = [(0,0,0), (1,0,0), (0,1,0), (0,0,1), (2,0,0), (1,1,0), (0,2,0)]


def torus_moments(variances, order):
    """Moments of a sum of independent shifted cosine coordinates of variances v."""
    old = [F(1)] + [F(0)] * order
    for v in variances:
        one = [comb(k, k//2)*(v/2)**(k//2) if k % 2 == 0 else 0 for k in range(order+1)]
        old = [sum(comb(k, i)*old[k-i]*one[i] for i in range(k+1))
               for k in range(order+1)]
    return old


def square(p):
    out = defaultdict(F)
    for u, x in p.items():
        for v, y in p.items():
            out[tuple(i+j for i,j in zip(u,v))] += x*y
    return out


def variance_intervals(centers):
    unit = 10**16
    def v(center):
        return 2/(F(1, 4) + F(center, SCALE)**2)
    lo = [F((v(t+1)*unit).__floor__(), unit) for t in centers]
    hi = [F((v(t-1)*unit).__ceil__(), unit) for t in centers]
    return lo, hi


def certificate(centers, frequencies, sharper):
    lo, hi = variance_intervals(centers)
    moments = [
        (torus_moments(end[:1], 8), torus_moments(end[1:BLOCK], 8), torus_moments(end[BLOCK:], 4))
        for end in (lo, hi)
    ]
    bounds = []
    for name, total in [("first-round", F(62349,400000)), ("sharpened", sharper)]:
        a_int, first, second = PARAMETERS[name]
        a = F(a_int, 10000)
        h = defaultdict(F)
        for row in (first, second):
            q = {k:F(x,10000) for k,x in zip(MONOMIALS, row)}
            for k, value in square(q).items():
                h[k] += value
        h[0,0,0] += 1
        for k in MONOMIALS[:4]:
            h[k] -= a
        expected = F(0)
        for (i,j,k), coefficient in square(h).items():
            m,n,p = moments[coefficient >= 0]
            expected += coefficient * m[i] * n[j] * p[k]
        error = expected + a*a*(total-sum(lo))
        upper = F((error*10**8).__ceil__(), 10**8)
        bounds.append({"variance_source":name, "variance_upper":str(total),
                       "parameters_times_10000":[a_int,first,second],
                       "nonpositive_upper":str(upper), "strict_lead_lower":str(1-upper)})
    if F(bounds[0]["strict_lead_lower"]) <= F(9638, 10000) or F(bounds[1]["strict_lead_lower"]) <= F(9656,10000):
        raise ArithmeticError("the proposed quantitative bounds do not hold")
    return {"census_sha256":CENSUS_SHA, "scale":SCALE, "support":frequencies, "bounds":bounds}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--census", type=Path, default=os.environ.get("RACE_CENSUS", CENSUS))
    parser.add_argument("--variance-receipt", type=Path, default=HERE.parent/"variance/receipt.json")
    args = parser.parse_args()
    sharper = F(json.loads(args.variance_receipt.read_bytes())["variance_upper"])
    if sharper != F(155570206,10**9):
        raise ValueError("the improved variance receipt differs from the proved input")
    raw = args.census.read_bytes()
    if hashlib.sha256(raw).hexdigest() != CENSUS_SHA:
        raise ValueError("the input differs from the certified census")
    with tempfile.TemporaryDirectory(prefix="mod4-two-block-") as scratch:
        binary = Path(scratch)/"frequencies"
        subprocess.run(["c++","-O3","-std=c++17","-Wall","-Wextra",HERE/"frequencies.cpp","-o",binary],
                       check=True)
        result = subprocess.run([binary,str(BLOCK)], input=raw, capture_output=True, check=True)
        # Give the checker 3130 ordered mock brackets with gamma_3 = gamma_1 + gamma_2.
        mock = list(map(int, raw.splitlines()))
        mock[2] = mock[0] + mock[1]
        if not mock[1] < mock[2] < mock[3]:
            raise ArithmeticError("unexpected first four ordinates")
        synthetic = "".join(f"{t}\n" for t in mock).encode()
        adverse = subprocess.run([binary,str(BLOCK)], input=synthetic, capture_output=True)
        if adverse.returncode != 1 or b"low relation meets zero" not in adverse.stderr:
            raise ArithmeticError("synthetic exact resonance was accepted or rejected for another reason")
    support = json.loads(result.stdout)
    centers = [t for t in map(int, raw.splitlines()) if t + 1 < 1500*SCALE]
    if (len(centers),support["matched_singletons"]) != (1399,1399):
        raise ArithmeticError("incomplete Fourier singleton set")
    def lattice_ball(n, degree):
        return sum(2**j * comb(n,j) * comb(degree,j) for j in range(degree+1))
    high = len(centers)-BLOCK
    expected_modes = ((lattice_ball(BLOCK,4)-1)//2
                      + high*(lattice_ball(BLOCK,2)-1)
                      + (lattice_ball(high,2)-1)//2)
    if support["positive_modes"] != expected_modes:
        raise ArithmeticError("formal support count disagrees with its closed formula")
    report = certificate(centers, support, sharper)
    report["exact_resonance_control"] = "rejected"
    print(json.dumps(report, indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
