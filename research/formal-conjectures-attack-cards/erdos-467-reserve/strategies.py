"""Choose small classes, construct a reserve matching and assign remaining primes."""

import json
from math import isqrt

import numpy as np


def prime_list(x):
    return [p for p in range(2, x + 1) if all(p % d for d in range(2, isqrt(p) + 1))]


def small_choices(x, primes, greedy_a, greedy_b, quota):
    holes = [np.arange(x), np.arange(x)]
    reserve_size = sum(2 * p > x for p in primes)
    choices = []
    for i, p in enumerate(primes):
        if 2 * p > x:
            break
        team = int(p in (11, 13)) if p <= 13 else (i - 6) % 2
        if quota and p > 13:
            team = int(len(holes[0]) <= reserve_size)
        residues = holes[team] % p
        r = 0
        if (greedy_a, greedy_b)[team]:
            r = int(np.bincount(residues, minlength=p).argmax())
        choices.append([p, team, r])
        holes[team] = holes[team][residues != r]
    return choices, [set(map(int, hs)) for hs in holes]


def all_colours_fit(colours, edges, occupied):
    if not colours:
        return True
    p, *rest = colours
    return any(
        all_colours_fit(rest, edges, occupied | {lo, lo + p})
        for lo in edges[p]
        if lo not in occupied and lo + p not in occupied
    )


def panel(x, name, greedy_a, greedy_b, quota=False):
    primes = prime_list(x)
    small, holes = small_choices(x, primes, greedy_a, greedy_b, quota)
    reserve = [p for p in primes if 2 * p > x]
    # Only team B (1) can contain a pair. Each list stores the lower endpoints.
    b = holes[1]
    edges = {p: [n for n in range(x - p) if n in b and n + p in b] for p in reserve}
    unused = b.copy()
    pairs = []
    for p in sorted(reserve, key=lambda q: (len(edges[q]), -q)):
        for lo in edges[p]:
            if lo in unused and lo + p in unused:
                pairs.append([p, lo, lo + p])
                unused.difference_update((lo, lo + p))
                break

    used = {p for p, _, _ in pairs}
    untouched = [(0, n) for n in sorted(holes[0])] + [(1, n) for n in sorted(unused)]
    final = [[p, 1, low % p] for p, low, _ in pairs]
    for p in reserve:
        if p not in used:
            j = len(final) - len(pairs)
            team, n = untouched[j] if j < len(untouched) else (0, 0)
            final.append([p, team, n % p])
    h = sum(map(len, holes))
    upper = sum(bool(es) for es in edges.values())
    # If a few colours cannot all be realised, retain their complete edge
    # lists as an independently checkable improvement on the active-colour cap.
    conflict = []
    if len(pairs) < upper:
        sparse = sorted((p for p in reserve if edges[p]), key=lambda p: len(edges[p]))
        for length in range(1, min(len(sparse), 8) + 1):
            subset = sparse[:length]
            if not all_colours_fit(subset, edges, set()):
                conflict = subset
                break
    matching_upper = upper - int(bool(conflict))
    return {
        "x": x,
        "strategy": name,
        "holes_A_B": list(map(len, holes)),
        "R": len(reserve),
        "active_distances": upper,
        "matched": len(pairs),
        "conflict": {p: edges[p] for p in conflict},
        "matching_upper": matching_upper,
        "required_pairs": max(0, h - len(reserve)),
        "deficit_lower": max(0, h - len(reserve) - matching_upper),
        "deficit_witness_bound": max(0, h - len(reserve) - len(pairs)),
        "small_choices": small,
        "pairs": pairs,
        "reserve_choices": sorted(final),
    }


if __name__ == "__main__":
    runs = [
        panel(x, name, a, b, quota)
        for x in (7013, 7561)
        for name, a, b, quota in (
            ("zero", False, False, False),
            ("greedy-A", True, False, False),
            ("greedy-both", True, True, False),
            ("quota-A", True, True, True),
        )
    ]
    print(json.dumps(runs, separators=(",", ":")))
