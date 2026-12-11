"""List all marked predecessor halves through B using a^3 b^4 c^5 and PARI."""
import argparse
import hashlib
import json
from math import gcd, isqrt
from subprocess import run


def root(value, exponent):
    lo, hi = 0, 1
    while hi**exponent <= value:
        hi *= 2
    while lo + 1 < hi:
        mid = (lo + hi) // 2
        if mid**exponent <= value:
            lo = mid
        else:
            hi = mid
    return lo


def squarefree_list(bound):
    valid = bytearray([1]) * (bound + 1)
    if valid:
        valid[0] = 0
    for p in range(2, isqrt(bound) + 1):
        square = p * p
        valid[square::square] = bytes(bound // square)
    return [n for n in range(1, bound + 1) if valid[n]]


def cube_full_values(bound):
    bs = squarefree_list(root(bound, 4))
    cs = squarefree_list(root(bound, 5))
    for c in cs:
        fifth = c**5
        for b in bs:
            coeff = b**4 * fifth
            if coeff > bound:
                break
            if gcd(b, c) != 1:
                continue
            for a in range(1, root(bound // coeff, 3) + 1):
                value = a**3 * coeff
                if value > 1:
                    yield value


def pari_powerful(cofactors):
    program = []
    for pos in range(0, len(cofactors), 400):
        chunk = ",".join(str(n) for n in cofactors[pos:pos + 400])
        program.append("v=[" + chunk + "]; for(i=1,#v,if(ispowerful(v[i]),print(v[i])))")
    program.append('print("END")')
    proc = run(["gp", "-q", "-f"], input="\n".join(program) + "\n", text=True,
               capture_output=True, check=True)
    lines = proc.stdout.splitlines()
    if proc.stderr or not lines or lines[-1] != "END":
        raise RuntimeError(f"PARI input or output failure: {proc.stderr} {lines[-2:]}")
    return [int(line) for line in lines[:-1]]


def digest(values):
    return hashlib.sha256("".join(f"{n}\n" for n in values).encode("ascii")).hexdigest()


def main(bound):
    tiny = sorted(cube_full_values(1000))
    expected = [n for n in range(2, 1001) if all(
        n % p or n % (p**3) == 0
        for p in range(2, n+1) if all(p % j for j in range(2,isqrt(p)+1)))]
    assert tiny == expected
    assert pari_powerful([1, 2, 3, 4, 5, 6, 7, 8, 9, 16, 18, 27, 36, 42, 49]) == [1,4,8,9,16,27,36,49]
    assert 64 in tiny and (64-1)//7 == 9 and (64-1) % 49
    assert 343 in tiny and (343-1)//19 == 18 and (343-1) % 361
    assert 20 not in tiny and (20-1)//19 == 1
    assert 362**3 % 361 == 1

    cube_count = residue_count = 0
    candidates = []
    for h in cube_full_values(bound):
        cube_count += 1
        if h % 19 != 1:
            continue
        residue_count += 1
        if h % 361 != 1:
            candidates.append(h)
    candidates.sort()
    assert len(candidates) == len(set(candidates))
    winners = sorted(19*n + 1 for n in pari_powerful([(h-1)//19 for h in candidates]))
    return {"H_min": 2, "H_max": bound, "cube_full_H": cube_count,
            "cube_full_H_congruent_1_mod_19": residue_count,
            "cube_full_H_exact_left_depth_19": len(candidates),
            "sha256_exact_depth_H_decimal_lines_in_increasing_order": digest(candidates),
            "both_marks_H": winners}


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--height", type=int, default=10**18)
    height = parser.parse_args().height
    if height < 2:
        parser.error("height must be at least 2")
    print(json.dumps(main(height), indent=2))
