"""Independent residue-set intersections for the fixed hard prime and height bound."""

from math import prod
import json
import sys
from transfer_controls import F, DF, horner, crt, prime, cheb

Q = horner(F, 646)
LIMIT = 20000


def split_roots(p):
    root = next(x for x in range(p) if horner(F, x, p) == 0)
    roots = [root]
    for _ in range(10):
        roots.append((2 - roots[-1] ** 2) % p)
    assert (2 - roots[-1] ** 2) % p == root and len(set(roots)) == 11
    assert all(horner(F, r, p) == 0 for r in roots)
    return roots


def allowed(p, roots, squares, shift):
    possible = set(range(p))
    for j, r in enumerate(roots):
        delta = (646 - roots[(j + shift) % 11]) % p
        assert delta
        possible.intersection_update({(r + delta * u) % p for u in squares})
        if not possible:
            break
    return sorted(possible)


def root_mod_cube():
    root = 646
    inv = pow(horner(DF, root, Q), -1, Q)
    for prec in [Q**2, Q**3]:
        root = (root - horner(F, root, prec) * inv) % prec
        assert horner(F, root, prec) == 0
    return root


def lower_bound(choices):
    X = crt(choices)
    M = prod(m for m, _ in choices)
    assert 2 < X < M and X % 4 == 2
    # Integer polynomial value gives the exact bound on the final right half.
    S = X // 2
    upper = (S + 1) // 2 * horner(F, X) ** 2
    assert upper == (cheb(23, S) + 1) // 2
    return {
        "modulus": str(M),
        "least_positive_X": str(X),
        "X_digits": len(str(X)),
        "upper_digits": len(str(upper)),
        "upper_prefix": str(upper)[:50],
    }


def compute():
    single = []
    sizes = {}
    killed = {}
    checked = 0
    active = list(range(11))
    for p in range(3, LIMIT + 1):
        if p % 46 not in (1, 45) or not prime(p):
            continue
        checked += 1
        roots = split_roots(p)
        squares = {x * x % p for x in range((p + 1) // 2)}
        for i in list(active):
            possible = allowed(p, roots, squares, i)
            if i == 0:
                assert 646 % p in possible
                sizes[len(possible)] = sizes.get(len(possible), 0) + 1
                if len(possible) == 1:
                    single.append(p)
            elif not possible:
                killed[i] = p
                active.remove(i)
    qroot = root_mod_cube()
    cond = [(p, 646 % p) for p in single] + [(4, 2), (Q**3, qroot)]
    return {
        "limit": LIMIT,
        "split_primes_checked": checked,
        "singleton_count": len(single),
        "singleton_primes": single,
        "singleton_product": str(prod(single)),
        "accepted_residue_counts": sizes,
        "first_empty_at_nontrivial_orientations": killed,
        "active_orientations": active,
        "q_Hensel_root_mod_cube": str(qroot),
        "odd_S": lower_bound(cond),
        "left_defect": lower_bound(cond + [(23, 2)]),
    }


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Enable Python assertions")
    sys.set_int_max_str_digits(0)
    print(json.dumps(compute(), indent=2, sort_keys=True))
