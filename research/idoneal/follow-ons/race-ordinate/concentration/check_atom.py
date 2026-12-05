"""Verify the small-ball arithmetic from the two archived Fourier witnesses."""
import ast
from fractions import Fraction as F
import hashlib
import json
from math import comb
from pathlib import Path
from zipfile import ZipFile

HERE = Path(__file__).resolve().parent
SCALAR_SOURCE = '0331c1678da15a937d9fe1e6b2ba1c8fba53a1457a75d778faa0d7f5292c2cc0'


def mean_of_tilt(weights, coefficients):
    """Compute raw moments by binomial convolution, then integrate the Chebyshev recurrence."""
    d = len(coefficients)-1
    moments = [F(1)]+[F(0)]*d
    for w in weights:
        b = F(w,sum(weights))
        one = [b**k * F(comb(k,k//2),2**k) if k%2 == 0 else F(0) for k in range(d+1)]
        moments = [sum(comb(k,j)*one[j]*moments[k-j] for j in range(k+1)) for k in range(d+1)]
    previous, current = [0], [1]
    result = F(1000)
    for n,c in enumerate(coefficients):
        result += c * sum(a*moments[k] for k,a in enumerate(current))
        following = [0]+[2*x for x in current]
        for i,a in enumerate(previous):
            following[i] -= a
        previous,current = current, [0,1] if n == 0 else following
    return result / (10**12+2000)


def main():
    receipt = json.loads((HERE/'receipt.json').read_bytes())
    bound = F(receipt['nonpositive_mass_upper'])  # computed as the upper bound for <H^2>
    a = F(receipt['witness_scale_10000'],10**4)
    with ZipFile(HERE.parent/'inputs/round2.zip') as source:
        scalar = json.loads(source.read('reverse/scalar-receipt.json'))
        riesz = json.loads(source.read('reverse/receipt.json'))
        code = source.read('reverse/check_scalar.py')
    if hashlib.sha256(code).hexdigest() != SCALAR_SOURCE:
        raise ValueError('unrecognized definition of the scalar tilt')
    values = {node.targets[0].id:ast.literal_eval(node.value) for node in ast.parse(code).body
              if isinstance(node,ast.Assign) and isinstance(node.targets[0],ast.Name)
              and node.targets[0].id in ('WEIGHTS','CHEBYSHEV')}
    tilt_mean = mean_of_tilt(values['WEIGHTS'],values['CHEBYSHEV'])
    w = F(34,10**6)
    kappa = F(scalar['negative_weighted_mean_lower'])
    if not 0 < tilt_mean < w or kappa != F(12,10**7):
        raise ValueError('tilt moment input differs from the stated inequalities')
    transfer = riesz['transfer'] if 'transfer' in riesz else riesz
    L, tail = F(transfer['head_supremum_upper']),F(transfer['tail_energy_upper'])
    reverse = F(1,10**8)
    if kappa <= L*reverse or (kappa-L*reverse)**2 <= tail*reverse:
        raise ValueError('strict reverse Haar bound failed')
    def small_ball(eta):
        if a*eta >= 1 or kappa <= eta*w:
            raise ValueError('small-ball formula requires both positive margins')
        return (bound-4*a*(1+a*eta)*(kappa-eta*w))/(1-a*eta)**2
    zero = small_ball(F(0))
    width = F(1,20000)
    small = small_ball(width)
    if zero != F(3090034624,10**11) or small >= F(30908511,10**9):
        raise ValueError('atom or finite-width bound failed')
    print(json.dumps({'negative_haar_mass_strict_lower':str(reverse),'tilt_mean_upper':str(w),
                      'atom_and_gap_strict_upper':str(zero),'interval_half_width':str(width),
                      'interval_mass_strict_upper':str(F(30908511,10**9))},indent=2,sort_keys=True))


if __name__ == '__main__':
    main()
