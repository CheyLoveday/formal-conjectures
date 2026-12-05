"""Check the mod-four race near-zero bound using exact rational moments and interval gaps."""
import argparse
from bisect import bisect_left
from collections import defaultdict
from fractions import Fraction as F
import hashlib
from itertools import combinations_with_replacement
import json
from math import comb, isqrt, prod
import os
from pathlib import Path
import subprocess
import tempfile
from zipfile import ZipFile

HERE = Path(__file__).resolve().parent
CENSUS_SHA = '9a813e175dba97ecbd3d8816543fdd096f2dec478b077cd198cedb5273c4cb18'
SCALE = 2**42
UNIT = 10**16
VARIANCE = F(155570206, 10**9)  # proved in the round-two variance receipt
BLOCK, HEAD = 100, 2713
PARAMETERS = [
    [12484,9337,9853,9946,11230,-7078,-11445,-10663,-4777,-8811,-4026],
    [1263,3313,4652,3801,-4328,-1509,6125,5411,3386,5686,2272],
    [1768,8223,2992,2726,-3430,5009,8583,8128,515,1063,389],
]
A = F(26362,10**4)


def ceil_grid(q, grid=10**12):
    return F(-(-q*grid).__floor__(), grid)


def root_upper(q):
    grid = 10**14
    # ceil(sqrt(q)*grid), using integers alone
    r = isqrt((q*grid**2).__floor__())
    return F(r + (r*r < q*grid**2), grid)


def variance_numerators(centers):
    def units(t):
        return F(8*SCALE**2*UNIT, SCALE**2 + 4*t*t)
    return ([units(t+1).__floor__() for t in centers],
            [units(t-1).__ceil__() for t in centers])


def moments(variances, order):
    total = [F(1)] + [F(0)]*order
    for v in variances:
        one = [comb(k,k//2)*F(v,2*UNIT)**(k//2) if k%2 == 0 else 0 for k in range(order+1)]
        total = [sum(comb(k,i)*total[k-i]*one[i] for i in range(k+1)) for k in range(order+1)]
    return total


def square(p):
    out = defaultdict(F)
    for u,a in p.items():
        for v,b in p.items():
            out[tuple(i+j for i,j in zip(u,v))] += a*b
    return out


def two_high_energy(centers, v):
    # An off-diagonal conjugate pair costs 2 v_i v_j, a diagonal pair v_i^2/2.
    suffix = [0]*(HEAD+1)
    for i in reversed(range(HEAD)):
        suffix[i] = suffix[i+1] + v[i]
    twice = 0
    count = 0
    for i in range(BLOCK, HEAD):
        j = max(i, bisect_left(centers, 3000*SCALE-centers[i]-2, i, HEAD))
        twice += 4*v[i]*suffix[j]
        count += HEAD-j
        if i == j:
            twice -= 3*v[i]**2
    return F(twice, 2*UNIT**2), count


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--census', type=Path, default=os.environ.get('RACE_CENSUS'))
    args = parser.parse_args()
    if args.census is None:
        with ZipFile(HERE.parent/'inputs/round2.zip') as source:
            raw = source.read('inputs/beta-census-3000.txt')
    else:
        raw = args.census.read_bytes()
    if hashlib.sha256(raw).hexdigest() != CENSUS_SHA:
        raise ValueError('unexpected zero census hash')
    centers = list(map(int, raw.splitlines()))
    if len(centers) != 3130 or bisect_left(centers,2650*SCALE) != HEAD:
        raise ValueError('unexpected census partitions')
    with tempfile.TemporaryDirectory() as tmp:
        binary = Path(tmp)/'frequencies'
        subprocess.run([os.environ.get('CXX','c++'),'-std=c++17','-O3','-Wall','-Wextra',HERE/'frequencies.cpp','-o',binary],check=True)
        result = subprocess.run([binary,str(BLOCK)], input=raw,capture_output=True,check=True)
        spectrum = json.loads(result.stdout)
        mock = centers.copy()
        mock[2] = mock[0] + mock[1]
        bad = subprocess.run([binary,str(BLOCK)],input=''.join(f'{m}\n' for m in mock).encode(),capture_output=True)
        if bad.returncode != 1 or b'low relation meets zero' not in bad.stderr:
            raise ValueError('adverse control did not reject the planted low resonance')
    def ball(n,r):
        return sum(2**j*comb(n,j)*comb(r,j) for j in range(r+1))
    high = HEAD-BLOCK
    count = (ball(BLOCK,4)-1)//2 + high*(ball(BLOCK,2)-1) + (ball(high,2)-1)//2
    if spectrum['positive_modes'] != count or spectrum['matched_singletons'] != HEAD:
        raise ValueError('formal support cardinality mismatch')
    lo,hi = variance_numerators(centers)
    block_moments = [[moments(v[0:1],8), moments(v[1:5],8), moments(v[5:BLOCK],8), moments(v[BLOCK:HEAD],4)] for v in (lo,hi)]
    zero = (0,0,0,0)
    linear = [tuple(int(i==j) for j in range(4)) for i in range(4)]
    quadratic = [tuple(x+y for x,y in zip(linear[i],linear[j])) for i,j in combinations_with_replacement(range(3),2)]
    basis = [zero]+linear+quadratic
    kpoly = defaultdict(F)
    kpoly[zero] = 1
    for monomial in [zero]+linear:
        kpoly[monomial] -= A
    for row in PARAMETERS:
        for key,value in square(dict(zip(basis,[F(x,10**4) for x in row],strict=True))).items():
            kpoly[key] += value
    squared_norm = F(0)
    for key,coefficient in square(kpoly).items():
        ends = block_moments[coefficient>=0]
        squared_norm += coefficient*prod(moment[degree] for moment,degree in zip(ends,key))
    d = sum(F(row[4],10**4)**2 for row in PARAMETERS)
    outer_energy, pairs = two_high_energy(centers, hi)
    visible_tail = VARIANCE - F(sum(lo[:HEAD]),UNIT)
    unseen_tail = VARIANCE - F(sum(lo),UNIT)
    covariance = d * root_upper(outer_energy*unseen_tail)
    bound = squared_norm + A*A*visible_tail + 2*A*covariance
    advertised = ceil_grid(bound,10**8)
    if advertised >= F(30914,10**6):
        raise ValueError('the claimed near-zero improvement failed')
    print(json.dumps({'census_sha256':CENSUS_SHA,'variance_upper':str(VARIANCE),'head_cutoff':2650,
                      'group_ends':[1,5,BLOCK,HEAD],'spectral_check':spectrum,'adverse_control':'rejected',
                      'witness_scale_10000':int(A*10000),'witness_rows_10000':PARAMETERS,
                      'high_plus_high_pairs_reaching_3000':pairs,'high_pair_energy_upper':str(ceil_grid(outer_energy)),
                      'unknown_covariance_abs_upper':str(ceil_grid(covariance)),
                      'head_residual_variance_upper':str(ceil_grid(visible_tail)),
                      'beyond_census_variance_upper':str(ceil_grid(unseen_tail)),
                      'head_polynomial_second_moment_upper':str(ceil_grid(squared_norm)),
                      'nonpositive_mass_upper':str(advertised),'strict_lead_lower':str(1-advertised),
                      'atom_upper':str(advertised),'ordinary_density_gap_upper':str(advertised)},indent=2,sort_keys=True))


if __name__ == '__main__':
    main()
