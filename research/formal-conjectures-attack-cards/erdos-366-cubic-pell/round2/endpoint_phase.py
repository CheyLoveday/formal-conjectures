"""Classify integer last-T3 traces with either endpoint's fixed cube-free part.

Requires PARI/GP on PATH. The univariate polynomial is monic; its binary
homogenization is X^3 - 4h Y^3. The reducible h=2 case is handled over Z.
"""
from argparse import ArgumentParser
from ast import literal_eval
from hashlib import sha256
from math import gcd, isqrt, prod
import json
import subprocess


def gp(commands):
    run = subprocess.run(
        ["gp", "--default", "nbthreads=1", "-q", "-f"], input="\n".join(commands)+"\n",
        text=True, capture_output=True, check=True,
    )
    if any("***" in line and "Warning" not in line for line in run.stderr.splitlines()):
        raise RuntimeError(run.stderr)
    return run.stdout.splitlines()


def divisors(n):
    return sorted({d for j in range(1, isqrt(n)+1) if n % j == 0 for d in (j, n//j)})


def is_cube_free(h):
    j = 2
    while j**3 <= h:
        if h % j**3 == 0:
            return False
        j += 1
    return True


def reducible(d):
    """Enumerate (X-2Y)(X^2+2XY+4Y^2)=d, d>0."""
    solutions = set()
    for z in divisors(d):
        disc = 48*(d//z)-12*z*z
        if disc < 0 or isqrt(disc)**2 != disc:
            continue
        for signed_root in {isqrt(disc), -isqrt(disc)}:
            y, remainder = divmod(-6*z+signed_root, 24)
            if remainder == 0:
                solutions.add((z+2*y, y))
    return sorted(solutions)


def solve(maximum):
    inputs = {h: divisors(3*h) for h in range(1, maximum+1) if is_cube_free(h)}
    commands = ["default(parisizemax,1600000000)"]
    expected = set()
    for h, constants in inputs.items():
        if h == 2:
            continue
        commands.append(f"tnf=thueinit(x^3-{4*h},1);")
        for d in constants:
            expected.add((h, d))
            commands.append(f'print("S {h} {d} ", thue(tnf,{d}))')
    solutions = {}
    for line in gp(commands):
        tag, first, second, pairs = line.split(" ", 3)
        key = int(first), int(second)
        assert tag == "S" and key in expected and key not in solutions
        solutions[key] = sorted(tuple(map(int, row)) for row in literal_eval(pairs))
    assert solutions.keys() == expected
    if 2 in inputs:
        for d in inputs[2]:
            solutions[2,d] = reducible(d)
    return solutions


def source_lifts(solutions):
    results = {}
    for (h,d), pairs in sorted(solutions.items()):
        assert len(set(pairs)) == len(pairs)
        for x,y in pairs:
            assert x**3 - 4*h*y**3 == d
            if gcd(x,y) != 1:
                continue
            for sign, side in [(1, "left"), (-1, "right")]:
                n, m = sign*x, sign*y
                if min(m,n) < 1:
                    continue
                J, remainder = divmod(3*h*m**3, d)
                if remainder:
                    continue
                W = 4*J+3*sign
                R, remainder = divmod(W*m, n)
                if W <= 0 or remainder:
                    continue
                endpoint = J*W**2
                assert endpoint == h*R**3
                N = endpoint if side == "left" else endpoint-1
                H = J+1 if side == "left" else J
                A = 2*H-1
                if N <= 0:
                    assert A == 1
                    continue
                assert A > 1 and 4*A**3-3*A == 2*N+1
                assert (N, N+1) == ((H-1)*(4*H-1)**2, H*(4*H-3)**2)
                key = h, side, N
                assert key not in results
                results[key] = {"h":h, "side":side, "N":N, "A":A, "D":sign*d,
                                "m":m, "n":n, "J":J, "W":W, "R":R}
    return list(results.values())


def prove_factorizations(sources):
    numbers = sorted({n for row in sources for n in [row["N"],row["N"]+1]})
    commands = [
        'cert(n)={my(f=factor(n)); for(i=1,matsize(f)[1],if(!isprime(f[i,1]),error("composite factor"))); vector(matsize(f)[1],i,[f[i,1],f[i,2]])};',
        *(f'print("F {n} ",cert({n}))' for n in numbers)
    ]
    facts = {}
    for line in gp(commands):
        tag,n,pairs = line.split(" ",2)
        n = int(n)
        assert tag == "F" and n not in facts
        factors = literal_eval(pairs)
        assert all(p>=2 and e>=1 for p,e in factors)
        assert prod(p**e for p,e in factors) == n
        facts[n] = factors
    assert set(numbers) == set(facts)
    for row in sources:
        N = row["N"]
        values = [facts[N], facts[N+1]]
        masses = [prod(p**(e % 3) for p,e in pp) for pp in values]
        assert masses[int(row["side"] == "right")] == row["h"]
        row["factorizations"] = values
        row["fullness_failures"] = [[N+i,p,e] for i,pp in enumerate(values)
                                    for p,e in pp if e<2+i]


def main(maximum):
    solutions = solve(maximum)
    sources = source_lifts(solutions)
    prove_factorizations(sources)
    sources.sort(key=lambda s:(s["N"],s["side"]))
    summary = {"cube_free_phases":len({h for h,d in solutions}),
               "positive_constants":len(solutions),
               "integer_rows":sum(map(len,solutions.values())),
               "source_orientations":len(sources),
               "distinct_trace_pairs":len({r["N"] for r in sources}),
               "full_pairs":sorted({r["N"] for r in sources if not r["fullness_failures"]})}
    normalized = [[h,d,rows] for (h,d),rows in sorted(solutions.items())]
    digest = sha256(json.dumps(normalized,separators=(",",":")).encode()).hexdigest()
    return {"maximum":maximum,"summary":summary,"signed_thue_rows_sha256":digest,
            "unit_phase_equations":[[d,solutions[1,d]] for d in divisors(3)],"lifts":sources}


if __name__ == "__main__":
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("maximum",type=int)
    args = parser.parse_args()
    if args.maximum < 1:
        parser.error("maximum must be positive")
    print(json.dumps(main(args.maximum),indent=2))
