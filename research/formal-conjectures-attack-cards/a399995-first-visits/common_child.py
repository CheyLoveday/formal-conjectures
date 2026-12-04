"""Pool chronological representation budgets for all parents of the same child."""

from collections import Counter, defaultdict
from itertools import combinations
import json


def require(test, message):
    if not test:
        raise ValueError(message)


def literal(xs, s):
    return sum(a + b == s for a, b in combinations(xs, 2))


def capacity(base, parents, child, visits, h):
    """h positions may contribute before the final source visit (indices start at one)."""
    freq = Counter(base)
    require(
        freq[0] == 2 and min(parents) > 0 and len(set(parents)) == len(parents),
        "checkpoint and distinct parents",
    )
    require(len(parents) == len(visits) and min(visits) >= 1, "arrival roster")
    deficit = [child - literal(base, y) - 2 * k for y, k in zip(parents, visits)]
    peak = max(
        sum(freq[y - z] for y in parents if y > z) for z in range(1, max(parents) + 1)
    )
    fixed = max(0, len(parents) - 1 - int(child in parents))
    free = h - fixed
    require(free >= 0, "impossible emission schedule")
    fixed_weight = sum(freq[y - child] for y in parents if y > child)
    raw = h * peak + h * (h - 1) // 2
    bound = (
        free * peak
        + fixed * fixed_weight
        + free * (free - 1) // 2
        + fixed * free * int(max(parents) > child)
        + fixed * (fixed - 1) // 2 * int(2 * child in parents)
    )
    return dict(
        deficits=deficit,
        forced=fixed,
        unrestricted=raw,
        upper=bound,
        passes=min(deficit) >= 0 and sum(deficit) <= bound,
    )


def run():
    terms = [0]
    while len(terms) < 300:
        terms.append(literal(terms, terms[-1]))
    groups = Counter()
    for b in range(8, 225, 9):
        base = terms[:b]
        prefix_pairs = Counter(a + c for a, c in combinations(base, 2))
        positive_base = Counter(a + c for a, c in combinations(base, 2) if a and c)
        seen = Counter()
        by_child = defaultdict(list)
        for offset, y in enumerate(terms[b : b + 24]):
            seen[y] += 1
            v = terms[b + offset + 1]
            by_child[v].append((y, seen[y], offset))
            positive_now = literal([z for z in terms[: b + offset] if z], y)
            require(
                v - prefix_pairs[y] - 2 * seen[y] == positive_now - positive_base[y],
                "visit deficit must equal literal new positive pairs",
            )
        for v, entries in by_child.items():
            ys, ks, times = zip(*entries)
            state = capacity(base, ys, v, ks, max(times))
            require(
                state["passes"] and state["upper"] <= state["unrestricted"],
                "genuine emissions rejected",
            )
            groups["all"] += 1
            groups["multiple parents"] += int(len(ys) > 1)
            groups["repeat since checkpoint"] += int(max(ks) > 1)
            groups["child also a parent"] += int(v in ys)
            groups["strict improvement"] += int(state["upper"] < state["unrestricted"])
    # These three parents really are first visited at positions 76,79,82.
    base = terms[:64]
    ys = [55, 49, 63]
    times = [terms.index(y) + 1 for y in ys]
    require(times == [76, 79, 82], "birth indices")
    v = 104
    singles = [capacity(base, [y], v, [1], t - 65) for y, t in zip(ys, times)]
    joint = capacity(base, ys, v, [1, 1, 1], 17)
    require(
        all(z["passes"] for z in singles)
        and min(joint["deficits"]) >= 0
        and sum(joint["deficits"]) <= joint["unrestricted"]
        and not joint["passes"],
        "forced-child control",
    )
    repeat = capacity(base, [44], 47, [1], 0)
    require(terms[64:66] == [44, 48] and not repeat["passes"], "missed altered repeat")
    return dict(
        genuine_groups=groups,
        changed_repeat=repeat,
        proposed_group=dict(
            parents=ys,
            positions=times,
            proposed_child=v,
            actual_children=[terms[t] for t in times],
            separate_upper=[a["upper"] for a in singles],
            **joint,
        ),
    )


if __name__ == "__main__":
    print(json.dumps(run(), indent=2, sort_keys=True))
