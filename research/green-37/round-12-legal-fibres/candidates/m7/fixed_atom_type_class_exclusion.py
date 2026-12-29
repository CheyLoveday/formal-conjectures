#!/usr/bin/env python3
"""Exact controls for fixed-atom coordinatewise type-class P1 exclusion.

The general asymptotic proof is in FIXED_ATOM_TYPE_CLASS_EXCLUSION.md.
The 60-word enumeration below tests the reference predicate, not the theorem's
asymptotic coverage.
"""
from fractions import Fraction as F
from itertools import permutations

ATOMS = [
    (5, 4), (7, 2), (7, 3), (7, 4), (7, 5),
    (9, 1), (9, 2), (9, 3),
    (11, 0), (11, 1), (11, 2),
    (13, -1), (13, 0), (13, 1), (15, -1), (15, 0),
]
EXPECTED_BAD = {
    F(0), F(2, 3), F(4, 5), F(8, 9), F(1), F(12, 11),
    F(8, 7), F(6, 5), F(16, 13), F(4, 3), F(10, 7),
    F(16, 11), F(3, 2), F(8, 5), F(12, 7), F(2), F(4),
}
GOOD = (F(3), F(-1), F(1, 2))
ROSTER = (F(0), F(1), F(2), F(4, 3))


def form(t, atom):
    x, y = atom
    return F(x) + t * F(y - x, 2)


def collision_slopes(atoms):
    bad = set()
    for i, (x, y) in enumerate(atoms):
        for x2, y2 in atoms[:i]:
            delta = 2 * (x - x2)
            gamma = (y - y2) - (x - x2)
            assert delta != 0 or gamma != 0, "duplicate atoms"
            if gamma == 0:
                assert delta != 0
                continue
            t = F(-delta, gamma)
            assert form(t, (x, y)) == form(t, (x2, y2))
            bad.add(t)
    return bad


def main():
    differences = [y - x for x, y in ATOMS]
    assert len(ATOMS) == 16
    assert all(d != 0 for d in differences)
    assert len(set(differences)) == len(differences)
    bad = collision_slopes(ATOMS)
    assert bad == EXPECTED_BAD
    assert len(bad) == 17
    assert set(ROSTER).issubset(bad)
    assert not (set(GOOD) & bad)

    # Atom-level certificates apply to every multiplicity choice.
    for t in GOOD:
        values = [form(t, atom) for atom in ATOMS]
        assert len(set(values)) == len(ATOMS)

    # Exact 60-word type-class control: atoms 0,1,2 once and atom 3 twice.
    word = ATOMS[:3] + [ATOMS[3], ATOMS[3]]
    words = set(permutations(word))
    assert len(words) == 60
    for t in GOOD:
        projected = {tuple(form(t, atom) for atom in seq) for seq in words}
        assert len(projected) == len(words)
    projected_bad = {tuple(form(F(0), atom) for atom in seq) for seq in words}
    assert len(projected_bad) < len(words)

    # J=3 bounded exceptions: four fixed good integers guarantee a survivor.
    # They are deliberately selected outside the actual bad set as well.
    J = 3
    candidates = [t for t in range(-20, 21) if F(t) not in bad]
    good_roster = candidates[:J + 1]
    assert len(good_roster) == J + 1
    for forbidden_size in range(J + 1):
        # Exhaust every forbidden subset of the good roster of size at most J.
        from itertools import combinations
        for forbidden in combinations(good_roster, forbidden_size):
            survivor = [t for t in good_roster if t not in forbidden]
            assert survivor

    print("m14 atoms:", len(ATOMS), "collision slopes:", len(bad))
    print("collision slopes:", ", ".join(str(t) for t in sorted(bad)))
    print("good slopes:", ", ".join(str(t) for t in GOOD))
    print("60-word exact projections:", [len(words)] * len(GOOD),
          "negative control:", len(projected_bad))
    print("bounded-exception finite good-roster controls: PASS")
    print("FIXED-ATOM P1 EXCLUSION CONTROLS PASS")


if __name__ == "__main__":
    main()
