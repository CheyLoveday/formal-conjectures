"""Exact short-relation exclusion from rigorous intervals for beta ordinates."""
import argparse
from fractions import Fraction
from hashlib import sha256
from math import isqrt
import json
from pathlib import Path
import subprocess

HERE = Path(__file__).resolve().parent
DIMS = (8, 16, 24, 32)


def reduce_basis(centers):
    n = len(centers)
    # Transform columns, and print rows of the transposed transformation.
    gp = (f"k={centers}; n={n}; B=matrix(n+1,n,i,j,if(i==n+1,k[j],i==j));"
          "U=qflll(B);for(j=1,n,print(Vec(U[,j])));\n")
    output = subprocess.run(["gp","-fq","-s","64M"],input=gp,check=True,
                            text=True,capture_output=True)
    if output.stderr:
        raise ArithmeticError(output.stderr)
    return list(map(json.loads,output.stdout.splitlines()))


def pivots(matrix, *, positive):
    """Fraction-free Bareiss elimination. Return signed determinant and leading minors."""
    mat = [row.copy() for row in matrix]
    prev, sign, leading = 1, 1, []
    for i in range(len(mat)-1):
        if mat[i][i] == 0:
            if positive:
                raise ValueError("Nonpositive Gram pivot")
            j = next((j for j in range(i+1,len(mat)) if mat[j][i]),None)
            if j is None:
                return 0, []
            mat[i], mat[j] = mat[j], mat[i]
            sign = -sign
        pivot = mat[i][i]
        leading.append(pivot)
        for j in range(i+1,len(mat)):
            for k in range(i+1,len(mat)):
                quot, rem = divmod(pivot*mat[j][k]-mat[j][i]*mat[i][k],prev)
                if rem:
                    raise ArithmeticError("Nonintegral Bareiss quotient")
                mat[j][k] = quot
        prev = pivot
    leading.append(mat[-1][-1])
    if positive and min(leading) <= 0:
        raise ValueError("Degenerate Gram matrix")
    return sign*leading[-1], leading


def max_height(centers, transform):
    n = len(centers)
    if len(transform)!=n or any(len(row)!=n or any(type(x)!=int for x in row) for row in transform):
        raise ValueError("Invalid integer basis shape")
    if abs(pivots(transform,positive=False)[0])!=1:
        raise ValueError("Change of basis is not unimodular")
    lifted = [row+[sum(a*b for a,b in zip(row,centers))] for row in transform]
    gram = [[sum(a*b for a,b in zip(v,w)) for w in lifted] for v in lifted]
    minors = pivots(gram,positive=True)[1]
    shortest_sq_lower = min(Fraction(a,b) for a,b in zip(minors,[1]+minors[:-1]))
    bound = shortest_sq_lower / (n*n+n)
    # Strict inequality (n^2+n)H^2 < min squared Gram--Schmidt length.
    return isqrt((bound.numerator-1)//bound.denominator)


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--make-bases",action="store_true")
    args=parser.parse_args()
    raw=(HERE/"centers.txt").read_bytes()
    centers=list(map(int,raw.splitlines()))
    if len(centers)!=32 or sorted(set(centers))!=centers:
        raise ValueError("Expected the 32 ordered certified intervals")
    path=HERE/"bases.json"
    if args.make_bases:
        bases={str(n):reduce_basis(centers[:n]) for n in DIMS}
        path.write_text(json.dumps(bases,separators=(",",":"))+"\n")
    bases=json.loads(path.read_bytes())
    heights={str(n):max_height(centers[:n],bases[str(n)]) for n in DIMS}
    # Two-sided angular displacement under a normalized squared Fejer kernel.
    order = heights["32"]//2+1
    amplitudes = sum(Fraction(2*(1<<1152),k-1) for k in sorted(centers))
    transport = amplitudes * Fraction(3*22,2*7*order)
    transport_rounded = -(-transport*10**12 // 1)
    zeros=[2, 3, 5]  # Exact relation 2+3=5 must survive the purported exclusion.
    if max_height(zeros,[[1,0,0],[0,1,0],[-1,-1,1]])>=1:
        raise ArithmeticError("Missed dependent-frequency control")
    try:
        max_height([2,3],[[2,0],[0,1]])
    except ValueError as exc:
        if "unimodular" not in str(exc):
            raise
    else:
        raise ArithmeticError("Accepted a proper sublattice")
    print(json.dumps({"dyadic_bits":1152,"centers_sha256":sha256(raw).hexdigest(),
                      "low_sum_W1_upper_trillionths":transport_rounded,
                      "coefficient_heights":heights,"controls":"dependent spectrum and proper sublattice rejected"},
                     sort_keys=True,indent=2))


if __name__=="__main__":
    main()
