"""Cross-check exclusions with short witnesses, then use PARI/GP on the survivors."""

from collections import Counter
from itertools import product
from math import gcd
from subprocess import run

import binary_forms
import ternary_forms


def short_witnesses(forms, dimension):
    """Test only the primitive vectors in a fixed cube, in increasing radius."""
    vectors = [v for v in product(range(-5, 6), repeat=dimension)
               if gcd(*v) == 1 and next(x for x in v if x) > 0]
    vectors.sort(key=lambda v: max(map(abs, v)))
    radii = Counter()
    survivors = []
    largest_obstruction = 0
    for f in forms:
        if dimension == 2:
            a, t, b = f
            d = 4*a*b - t*t
        else:
            a, b, c, r, s, t = f
            d = 4*a*b*c - a*r*r - b*s*s - c*t*t + r*s*t
        for v in vectors:
            x, y = v[:2]
            n = a*x*x + t*x*y + b*y*y
            if dimension == 3:
                z = v[2]
                n += z*(c*z + s*x + r*y)
            if n <= min(d, 10_000) and n not in binary_forms.EULER:
                radii[max(map(abs, v))] += 1
                largest_obstruction = max(largest_obstruction, n)
                break
        else:
            survivors.append(f)
    return sorted(survivors), dict(sorted(radii.items())), largest_obstruction


def gram_literal(form):
    if len(form) == 3:
        a, b, c = form
        return f"[{2*a},{b};{b},{2*c}]"
    a, b, c, r, s, t = form
    return f"[{2*a},{t},{s};{t},{2*b},{r};{s},{r},{2*c}]"


def main():
    _, binary = binary_forms.enumerate_forms()
    _, ternary, representatives = ternary_forms.classify()
    binary_domain = ((a, b, c) for a in sorted(binary_forms.EULER)
                     for c in sorted(binary_forms.EULER) if a <= c for b in range(a + 1))
    for dimension, domain, expected in ((2, binary_domain, binary),
                                        (3, ternary_forms.candidates(), ternary)):
        survivors, radii, largest = short_witnesses(domain, dimension)
        if survivors != sorted(expected):
            raise RuntimeError(f"Inconsistent survivor set at rank {dimension}")
        print(f"Rank {dimension}, exclusions by least witness radius: {radii}")
        print(f"Largest obstruction value used: {largest}")
    commands = [
        f"E = Set({sorted(binary_forms.EULER)});",
        "good(H) = {my(D=matdet(H),v,n); if(matsize(H)[1]==3,D=D/2); "
        "v=qfminim(H,2*D,,2)[3]; for(j=1,matsize(v)[2],"
        "if(content(v[,j])==1,n=v[,j]~*H*v[,j]/2; "
        "if(!setsearch(E,n),return(0)))); return(1)};",
    ]
    for f in binary + ternary:
        commands.append(f"print(good({gram_literal(f)}));")
    # The discriminant is 11. Vector (0,1,2) has value exactly 11.
    boundary = (1, 1, 3, -1, 0, 0)
    commands.append(f"print(!good({gram_literal(boundary)}));")
    for i, f in enumerate(representatives):
        for g in representatives[:i]:
            commands.append(f"print(qfisom({gram_literal(f)}, {gram_literal(g)}) == 0);")
    for f in ternary:
        tests = [f"(qfisom({gram_literal(f)},{gram_literal(g)})!=0)" for g in representatives]
        commands.append(f"print(({' + '.join(tests)})==1);")
    result = run(["gp", "-fq"], input="\n".join(commands)+"\n", text=True,
                 capture_output=True, check=True)
    expected = len(commands) - 2
    if result.stderr or result.stdout.splitlines() != ["1"] * expected:
        raise RuntimeError(f"GP cross-check failed: {result.stderr}\n{result.stdout}")
    print(f"PARI/GP accepted all {expected} checks on positive forms, the inclusive "
          "boundary and ternary equivalence classes.")


if __name__ == "__main__":
    main()
