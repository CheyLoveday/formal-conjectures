"""Independent reconstruction from coprime seed and connector factors."""
import argparse
import ast
from itertools import product
import json
from math import gcd, prod
from pathlib import Path
import subprocess


def factor(h):
    facts = {}
    p = 2
    while p*p <= h:
        while h % p == 0:
            facts[p] = facts.get(p,0)+1
            h //= p
        p += 1
    if h > 1:
        facts[h] = 1
    return facts


def allocations(limit):
    for h in range(1, limit+1):
        factors = factor(h)
        if any(e>=3 for e in factors.values()):
            continue
        for assign in product((0,1), repeat=len(factors)):
            c = e = 1
            for (p,r), side in zip(factors.items(),assign):
                if side:
                    e *= p**(3-r)
                else:
                    c *= p**r
            assert gcd(c,e)==1
            for g in (1,3):
                # e and 4c must together divide the right side 3/g.
                if (3//g) % gcd(e,4*c) == 0:
                    yield h,c,e,g


def independent(rows, limit):
    cases = set(allocations(limit))
    commands = ["default(parisizemax,1600000000)"]
    old = None
    for h,c,e,g in sorted(cases):
        if (c,e) != old:
            commands.append(f"tnf=thueinit({e}*x^3-{4*c},1);")
            old = (c,e)
        commands.append(f'print("S {h} {c} {e} {g} ",thue(tnf,{3//g}))')
    run = subprocess.run(["gp","--default","nbthreads=1","-q","-f"], input="\n".join(commands)+"\n",
                         text=True,capture_output=True,check=True)
    if any("***" in l and "Warning" not in l for l in run.stderr.splitlines()):
        raise RuntimeError(run.stderr)
    completed, sources = set(), set()
    for line in run.stdout.splitlines():
        tag,h,c,e,g,raw = line.split(" ",5)
        h,c,e,g = map(int,(h,c,e,g)); key = (h,c,e,g)
        assert tag == "S" and key in cases and key not in completed
        completed.add(key)
        for T,S in ast.literal_eval(raw):
            assert e*T**3-4*c*S**3 == 3//g
            for sign,side in [(1,"left"),(-1,"right")]:
                t,s = sign*T,sign*S
                if min(t,s) <= 0:
                    continue
                j,w = g*c*s**3, g*e*t**3
                assert w == 4*j+3*sign
                if gcd(j,w) != g:
                    continue
                N = j*w**2-int(side=="right")
                if N>0:
                    sources.add((h,side,N))
    assert completed == cases
    relevant = [r for r in rows if r["h"]<=limit]
    assert sources == {(r["h"],r["side"],r["N"]) for r in relevant}
    for row in relevant:
        for value,factors in zip([row["N"],row["N"]+1],row["factorizations"]):
            assert prod(p**e for p,e in factors) == value
            assert all(factor(p)=={p:1} for p,e in factors)
        failures = [[row["N"]+i,p,e] for i,fs in enumerate(row["factorizations"])
                    for p,e in fs if e<2+i]
        assert failures == row["fullness_failures"]
    return {"limit":limit,"certified_equations":len(completed),"source_rows":len(sources),
            "comparisons":"all source rows and deficiencies agree"}


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("receipt",type=Path)
    parser.add_argument("limit",type=int)
    args = parser.parse_args()
    data = json.loads(args.receipt.read_text())
    assert 1 <= args.limit <= data["maximum"]
    print(json.dumps(independent(data["lifts"],args.limit),indent=2))
