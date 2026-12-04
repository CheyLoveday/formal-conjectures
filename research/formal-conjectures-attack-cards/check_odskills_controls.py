"""Replay the finite controls in the 4 December Formal Conjectures reuse review."""

from collections import Counter
from hashlib import sha256
from itertools import combinations


def pair_count(prefix):
    return sum(a + b == prefix[-1] for a, b in combinations(prefix, 2))


def check_first_occurrences():
    values = [0]
    counts = Counter(values)
    pair_sums = Counter()
    first_visits = []

    for index in range(1, 5001):
        value = values[-1]
        if value >= 6 and counts[value] == 1:
            # Two zero positions pair with the unique occurrence of value.
            first_visits.append((pair_sums[value] - 2, index, value))
        if index < 5000:
            successor = pair_sums[value]
            for old, multiplicity in counts.items():
                pair_sums[old + successor] += multiplicity
            counts[successor] += 1
            values.append(successor)

    encoded = "".join(f"{value}\n" for value in values).encode("ascii")
    expected = "b69233f674e8cd771381cafb4b87a934d2dfc17e32fc73274e4950b3a7e2345e"
    assert sha256(encoded).hexdigest() == expected  # SnakeMath P1 returns.json
    assert len(first_visits) == 2687 and min(first_visits) == (4, 9, 6)
    for r, index, value in first_visits:
        if index > 64:
            break
        positive = [v for v in values[:index] if v > 0]
        assert positive[-1] == value and pair_count(positive) == r

    real = values[:8]
    fake = [0, 0, 1, 2, 2, 4, 6, 4]
    assert real == [0, 0, 1, 2, 2, 4, 3, 4]
    assert (pair_count(real), pair_count(fake)) == (6, 5)
    assert pair_count(fake[:7]) == fake[7]
    assert pair_count(fake[:6]) == 3 != fake[6]
    print("A399995: 2,687 first visits through index 5,000, minimum R = 4.")


def check_ordered_horn_families():
    # Bits 0, 1, 2 encode atoms. A premise may use only atoms below its head.
    rules = [(premise, 1 << head) for head in range(3) for premise in range(1 << head)]
    capped = tight = 0
    for mask in range(1 << len(rules)):
        bank = [rule for i, rule in enumerate(rules) if mask & (1 << i)]
        family = {
            7 ^ closed
            for closed in range(8)
            if all((closed & premise) != premise or (closed & head) for premise, head in bank)
        }
        frequencies = [sum(bool(s & (1 << i)) for s in family) for i in range(3)]
        if 2 * max(frequencies) > len(family):
            continue
        capped += 1
        if 2 * max(frequencies) == len(family):
            tight += 1
        active = sum(1 << i for i, count in enumerate(frequencies) if count)
        assert family == {s for s in range(8) if (s & active) == s}
    assert (capped, tight) == (96, 51)
    print("Ordered Horn: 128 banks, 96 meet the cap, 51 attain half; all 96 give powersets.")


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run without -O so the controls are checked.")
    check_first_occurrences()
    check_ordered_horn_families()
    assert (pow(4, 30, 9), pow(4, 30, 25), pow(4, 30, 49)) == (1, 1, 43)
    print("Erdős #936: at m = 30, 3 and 5 occur at least twice and 7 occurs exactly once.")
