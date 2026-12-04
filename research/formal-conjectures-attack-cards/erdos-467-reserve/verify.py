"""Independent integer checks of the wheel certificates, assignments and matchings."""

import argparse
from bisect import bisect_left
from collections import Counter
from fractions import Fraction
from functools import cache
import gzip
import itertools
import json
from math import gcd, isqrt, prod
from pathlib import Path


def require(condition, message):
    if not condition:
        raise ValueError(message)


def primes_to(limit):
    primes = []
    for n in range(2, limit + 1):
        if all(n % p for p in primes if p <= isqrt(n)):
            primes.append(n)
    return primes


@cache
def wheel_sites(w):
    sites = [a for a in range(w) if gcd(a, w) == 1]
    return sites, sites + [a + w for a in sites]


@cache
def most(w, length):
    # Slide the left boundary to the first occupied site. A binary search
    # gives the count through the exclusive right endpoint of each window.
    sites, doubled = wheel_sites(w)
    turns, rem = divmod(length, w)
    partial = max(bisect_left(doubled, a + rem, i) - i for i, a in enumerate(sites))
    return turns * len(sites) + partial


def fewest(w, length):
    turns, rem = divmod(length, w)
    return (turns + 1) * len(wheel_sites(w)[0]) - most(w, w - rem)


def old_branch(primes):
    # Reproduce the fractional capacity for the report's fixed branch at 7013.
    n = 7012

    def ceil_div(p):
        return (n + p - 1) // p

    def marginal(p, q, r):
        overlap = max(0, n // (p * q) + n // (p * r) - ceil_div(p * q * r))
        return ceil_div(p) - overlap

    wa = [marginal(p, 2, 3) for p in primes if 13 < p <= 7013]
    wb = [marginal(p, 11, 13) for p in primes if 13 < p <= 7013]
    base_a = ceil_div(2) + ceil_div(3) - n // 6 + sum(marginal(p, 2, 3) for p in (5, 7))
    capacity = base_a + sum(wa) - n
    demand = n - (ceil_div(11) + ceil_div(13) - n // 143)
    budget, profit = capacity, Fraction(0)
    for weight, value in sorted(
        zip(wa, wb), key=lambda ab: Fraction(ab[1], ab[0]), reverse=True
    ):
        used = min(budget, weight)
        profit += Fraction(used * value, weight)
        budget -= used
    require((capacity, demand, profit) == (2634, 5883, 5884), "old branch control")
    return {"budget_A": capacity, "demand_B": demand, "fractional_max_B": int(profit)}


def wheel_check(data, primes):
    for w in (1, 2, 6, 15, 30):
        for length in range(1, 2 * w + 2):
            literal = [sum(gcd(r + i, w) == 1 for i in range(length)) for r in range(w)]
            require(
                (min(literal), max(literal)) == (fewest(w, length), most(w, length)),
                "periodic window boundary",
            )
    # With two occupied sites per period, adjacency changes the marginal.
    require(
        most(6, 2) == 1 and all(gcd(j, 6) == 1 for j in (5, 7)),
        "nonunit stride control",
    )
    seeds = [2, 3, 5, 7, 11, 13]
    period = prod(seeds)
    permitted = {d for d in range(2, period + 1, 2) if period % d == 0}
    order = data["A_moduli"]
    require(
        data["seeds"] == seeds
        and len(order) == len(permitted)
        and set(order) == permitted,
        "incomplete seed splits",
    )
    require(data["scan_limit"] == data["last_excluded"] == 20000, "cutoff")
    small_slacks = []
    for x in range(2, 13):
        n = x - 1
        cap = sum((n + p - 1) // p for p in primes if p <= x)
        require(cap < 2 * n, "small endpoint")
        small_slacks.append(2 * n - cap)

    def capacities(n, available, a, u, v):
        b = period // a
        left, right = fewest(a, n), fewest(b, n)
        upper = sum(
            max(u * most(a, (n + p - 1) // p), v * most(b, (n + p - 1) // p))
            for p in available
        )
        return left, right, upper, u * left + v * right - upper

    next_lo = 13
    slacks = []
    for cell in data["blocks"]:
        lo, hi = cell["lo"], cell["hi"]
        require(lo == next_lo and lo <= hi <= 20000, "gap or duplicate block")
        require(len(cell["duals"]) == len(order), "missing dual")
        free = [p for p in primes if 13 < p <= hi]
        for a, (u, v, claimed) in zip(order, cell["duals"]):
            require(
                all(type(k) is int for k in (u, v, claimed)) and min(u, v) >= 0,
                "dual weights",
            )
            _, _, _, slack = capacities(lo - 1, free, a, u, v)
            require(slack == claimed and slack > 0, "unproved seed split")
            slacks.append(slack)
        next_lo = hi + 1
    require(next_lo == 20001, "incomplete full interval")
    u, v, claimed = data["at_7013_A210_B143"]
    left, right, upper, slack = capacities(
        7012, [p for p in primes if 13 < p <= 7013], 210, u, v
    )
    require((u, v, claimed, slack) == (1, 1, 13, 13), "wheel boundary")
    return {
        "through_x": 20000,
        "short_interval": "1 <= n < x",
        "blocks": len(data["blocks"]),
        "seed_splits": len(order),
        "verified_block_duals": len(slacks),
        "small_endpoint_min_slack": min(small_slacks),
        "minimum_integer_dual_slack": min(slacks),
        "at_7013": {
            "A_modulus": 210,
            "B_modulus": 143,
            "holes_A_at_least": left,
            "holes_B_at_least": right,
            "capacity_at_most": upper,
            "deficit_at_least": slack,
        },
        "old_7013_control": old_branch(primes),
    }


def check_strategies(rows, primes):
    results = []
    require(
        [(r["x"], r["strategy"]) for r in rows]
        == [
            (x, s)
            for x in (7013, 7561)
            for s in ("zero", "greedy-A", "greedy-both", "quota-A")
        ],
        "wrong strategy population",
    )
    for row in rows:
        x, strategy = row["x"], row["strategy"]
        small = [p for p in primes if 2 * p <= x]
        reserve = [p for p in primes if x < 2 * p and p <= x]
        require(
            [p for p, _, _ in row["small_choices"]] == small
            and [p for p, _, _ in row["reserve_choices"]] == reserve,
            "assignment roster",
        )
        holes = [set(range(x)), set(range(x))]
        for i, (p, t, r) in enumerate(row["small_choices"]):
            team = int(p in (11, 13)) if p <= 13 else (i - 6) % 2
            if strategy == "quota-A" and p > 13:
                team = int(len(holes[0]) <= len(reserve))
            require(team == t and 0 <= r < p, "small assignment")
            if strategy in ("greedy-both", "quota-A") or (
                strategy == "greedy-A" and t == 0
            ):
                count = Counter(n % p for n in holes[t])
                require(
                    r == max(range(p), key=lambda s: count[s]), "greedy tie or count"
                )
            else:
                require(r == 0, "zero strategy")
            holes[t].difference_update(range(r, x, p))
        require(all(n % 2 == 1 for n in holes[0]), "team owning 2")
        require(
            row["holes_A_B"] == list(map(len, holes)) and row["R"] == len(reserve),
            "wrong hole roster",
        )
        active = set()
        conflict = {int(p): ls for p, ls in row["conflict"].items()}
        menus = {}
        for p in reserve:
            # Construct residue fibres directly; a second occurrence makes the edge.
            representative = {}
            doubles = []
            for n in sorted(holes[1]):
                r = n % p
                if r in representative:
                    doubles.append((representative[r], n))
                representative[r] = n
            if doubles:
                active.add(p)
            if p in conflict:
                require(
                    [lo for lo, hi in doubles] == conflict[p],
                    "incomplete conflict roster",
                )
                menus[p] = doubles
        require(set(menus) == set(conflict), "non-reserve colour in conflict")
        if menus:
            require(all(menus.values()), "inactive conflict label")
            for choice in itertools.product(*menus.values()):
                used = [h for edge in choice for h in edge]
                require(
                    len(set(used)) < len(used), "claimed conflict admits a matching"
                )
        used_labels, used_holes = set(), set()
        selected = {p: (t, r) for p, t, r in row["reserve_choices"]}
        for p, lo, hi in row["pairs"]:
            require(
                p in active and p not in used_labels and hi - lo == p,
                "invalid pair label",
            )
            require(
                {lo, hi} <= holes[1] and not {lo, hi} & used_holes,
                "invalid pair endpoints",
            )
            require(selected[p] == (1, lo % p), "pair lost in the assignment")
            used_holes.update((lo, hi))
            used_labels.add(p)
        optimum = len(active) - int(bool(menus))
        require(
            optimum == row["matched"] == row["matching_upper"] == len(used_labels),
            "matching upper and lower bounds differ",
        )
        require(len(active) == row["active_distances"], "active labels")
        h = sum(map(len, holes))
        min_misses = max(0, h - len(reserve) - optimum)
        require(row["required_pairs"] == max(0, h - len(reserve)), "threshold")
        for p, t, r in row["reserve_choices"]:
            require(t in (0, 1) and 0 <= r < p, "invalid reserve choice")
            holes[t].difference_update(range(r, x, p))
        require(
            row["deficit_lower"]
            == row["deficit_witness_bound"]
            == sum(map(len, holes))
            == min_misses,
            "constructed assignment misses",
        )
        results.append(
            {
                "x": x,
                "strategy": strategy,
                "holes": row["holes_A_B"],
                "reserve": len(reserve),
                "usable_distances": len(active),
                "maximum_distinct_pairs": optimum,
                "minimum_uncovered": min_misses,
                "incompatible_distances": sorted(menus),
            }
        )
    return results


def direct_classes(x, reserve):
    choices = []
    for p in reserve:
        choices.append(
            [
                sum(1 << (team * x + n) for n in range(r, x, p))
                for team in (0, 1)
                for r in range(p)
            ]
        )
    coverage = {0}
    for masks in choices:
        coverage = {previous | mask for previous in coverage for mask in masks}
    return coverage


def pair_masks(x, reserve):
    plans = {(0, 0)}
    for p in reserve:
        # Each modulus is available once for the two tagged copies together.
        edges = [
            (1 << (team * x + lo)) | (1 << (team * x + lo + p))
            for team in (0, 1)
            for lo in range(x - p)
        ]
        plans |= {(used | e, k + 1) for used, k in plans for e in edges if not used & e}
    return sorted(plans, key=lambda uk: -uk[1])


def check_tiny(primes):
    panels = 0
    for x in range(1, 8):
        reserve = [p for p in primes if x < 2 * p and p <= x]
        choices, matchings = direct_classes(x, reserve), pair_masks(x, reserve)
        for mask in range(1 << (2 * x)):
            direct = min((mask & ~c).bit_count() for c in choices)
            nu = next(k for used, k in matchings if used & mask == used)
            require(
                direct == max(0, mask.bit_count() - len(reserve) - nu),
                "tiny equivalence",
            )
            panels += 1
    require(panels == 21844, "incomplete finite audit")

    x, rs = 16, [11, 13]
    choices, matchings = direct_classes(x, rs), pair_masks(x, rs)

    def inspect(a, b):
        mask = sum(1 << (t * x + n) for t, ns in enumerate((a, b)) for n in ns)
        return (
            next(k for used, k in matchings if used & mask == used),
            min((mask & ~c).bit_count() for c in choices),
        )

    require(inspect([0, 11], [1, 12]) == (1, 1), "shared prime 11 across tags")
    genuine_b = set(range(x)) - set(range(3, x, 5)) - set(range(3, x, 7))
    require({0, 1, 11, 12, 14} <= genuine_b, "genuine residual subset")
    require(inspect([], [0, 1, 11, 12]) == (1, 1), "same-team colour collision")
    require(inspect([], [0, 1, 11, 14]) == (2, 0), "two distinct prime distances")
    return {
        "all_tagged_subsets_x_1_to_7": panels,
        "reserve_11_13": {
            "synthetic_two_team_shared_11": [1, 1],
            "genuine_B_subset_shared_11": [1, 1],
            "genuine_B_subset_positive": [2, 0],
        },
        "witness_pair_format": ["matching_size", "minimum_uncovered"],
    }


def check_separate_phases(primes):
    split_count = phase_count = 0
    by_x = {}
    for x in range(4, 13):
        small = [p for p in primes if 2 * p <= x]
        rs = [p for p in primes if x < 2 * p and p <= x]
        direct = direct_classes(x, rs)
        matching = pair_masks(x, rs)
        best = 2 * x
        for mask in range(1 << (len(small) - 1)):
            a = 2 * prod(p for i, p in enumerate(small[1:]) if mask >> i & 1)
            b = prod(small) // a

            def phases(w):
                return [
                    sum(1 << n for n in range(x) if gcd(n - t, w) == 1)
                    for t in range(w)
                ]

            left, right = phases(a), phases(b)
            single_cost = min(h.bit_count() for h in left)
            double_cost = min(
                h.bit_count()
                - next(k for used, k in matching if used & (h << x) == used)
                for h in right
            )
            predicted = max(0, single_cost + double_cost - len(rs))
            observed = min(
                ((u | (v << x)) & ~covered).bit_count()
                for u in left
                for v in right
                for covered in direct
            )
            require(predicted == observed, "independent phase minima")
            split_count += 1
            phase_count += len(left) * len(right)
            best = min(best, observed)
        by_x[x] = best
    return {
        "range": [4, 12],
        "small_splits": split_count,
        "phase_pairs": phase_count,
        "minimum_uncovered_over_all_strategies": by_x,
    }


def read_json(path):
    with gzip.open(path, "rt") if path.suffix == ".gz" else path.open() as stream:
        return json.load(stream)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("wheels", type=Path)
    parser.add_argument("strategies", type=Path)
    args = parser.parse_args()
    ps = primes_to(20000)
    print(
        json.dumps(
            {
                "wheel": wheel_check(read_json(args.wheels), ps),
                "strategies": check_strategies(read_json(args.strategies), ps),
                "tiny": check_tiny(ps),
                "separate_phases": check_separate_phases(ps),
            },
            indent=2,
        )
    )
