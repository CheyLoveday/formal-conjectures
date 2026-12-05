"""Check synthetic histories by enumerating unordered pairs of distinct positions."""

import json
from collections import Counter
from itertools import combinations


def pairs(word, target):
    return sum(a + b == target for a, b in combinations(word, 2))


def official(length):
    word = [0]
    while len(word) < length:
        word.append(pairs(word, word[-1]))
    return word


def residual(word):
    counts = Counter(word)
    return [x for x, count in counts.items() for _ in range(count - 1)]


def record_data(word):
    extras = residual(word)
    return {
        "t": len(word), "x": word[-1], "M": max(word),
        "D": len(set(word) - {0}), "B": len(extras),
        "H": pairs(extras, word[-1]), "w": pairs(word, word[-1]),
        "maximum_multiplicity": max(Counter(word).values()),
    }


def checked_seed():
    seed = official(80)
    early = seed[:64]
    assert (early[-1], max(early), len(set(early) - {0})) == (46, 47, 37)
    assert min(pairs(early, s) for s in range(10, 48)) == 8
    assert seed[-2:] == [49, 61] and seed.count(49) == 1
    assert seed.count(0) == 2 and not ({5, 9} & set(seed))
    return seed


def star(seed, last_leaf, pivot, expected):
    word = seed.copy()
    for leaf in range(63, last_leaf + 1, 2):
        word.extend([49, leaf])
    word.append(pivot)

    violations = []
    record_margins = []
    residual_record_margins = []
    repeat_departures = 0
    for i in range(1, len(word)):
        before = word[:i]
        source, destination = before[-1], word[i]
        generated = pairs(before, source)
        if before.count(source) > 1:
            repeat_departures += 1
            assert generated == destination
        if source >= 111 and source in range(111, last_leaf + 1, 2):
            assert generated == 45
        if generated != destination:
            violations.append((i + 1, source, generated, destination))
        if i >= 64 and destination > max(before):
            d = len(set(before) - {0})
            record_margins.append(2 * d - 15 - destination)
            if i + 1 > 162:
                extras = residual(before)
                residual_record_margins.append(len(extras) - 2 * pairs(extras, source))

    assert violations[0] == (83, 63, 52, 49)
    assert min(record_margins) == 10
    assert word[:82] == official(82)

    data = record_data(word)
    assert tuple(data[k] for k in ("t", "M", "D", "B", "H", "w")) == expected
    w = data["w"]
    assert w > max(word) and w > 2 * data["D"] - 15
    assert 2 * data["H"] > data["B"]
    pre_pairs = Counter(tuple(sorted((a, b))) for a, b in combinations(word, 2) if a + b == w)
    successor = pairs(word + [w], w)
    assert successor == sum(pre_pairs.values()) + 2
    assert successor == (5 if last_leaf == 175 else 9)
    return {
        **data, "last_leaf": last_leaf, "previous_post_seed_records": len(record_margins),
        "minimum_previous_record_margin": min(record_margins),
        "previous_records_after_162": len(residual_record_margins),
        "minimum_previous_B_minus_2H_after_162": min(residual_record_margins, default=None),
        "checked_repeated_parent_departures": repeat_departures,
        "incorrect_first_parent_departures": len(violations),
        "first_incorrect_departure": dict(zip(("index", "source", "official", "inserted"), violations[0])),
        "pre_append_pair_classes_for_w": [[a, b, n] for (a, b), n in sorted(pre_pairs.items())],
        "successor_after_w": successor,
    }


def unit_perturbation():
    word = official(161)
    assert word[-1] == 113 and word.count(113) == 1
    assert pairs(word, 113) == 139
    word.append(140)
    while len(word) < 166:
        word.append(pairs(word, word[-1]))
    data = record_data(word)
    assert word[160:] == [113, 140, 73, 97, 118, 113]
    assert tuple(data[k] for k in ("w", "M", "D", "B", "H", "maximum_multiplicity")) == (143, 140, 88, 77, 40, 4)
    assert data["w"] > data["M"] and data["w"] <= 2 * data["D"] - 15
    return {**data, "changed_index": 162, "official": 139, "inserted": 140,
            "terms_161_through_167": word[160:] + [data["w"]]}


if __name__ == "__main__":
    seed = checked_seed()
    result = {
        "scope": "Synthetic controls; each stated alteration is outside the official orbit.",
        "stars": [star(seed, 175, 75, (195, 175, 101, 93, 122, 223)),
                  star(seed, 177, 62, (197, 177, 103, 93, 123, 223))],
        "one_unit_perturbation": unit_perturbation(),
    }
    print(json.dumps(result, indent=2, sort_keys=True))
