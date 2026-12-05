"""Replay a ranked first visit to 171 in a time-compatible relaxed word."""
from collections import defaultdict
import json
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "rounds" / "3" / "adverse"))

from hall_controls import SEAM, exact, genuine, menus, positive

SUFFIX = [
    44, 48, 46, 46, 48, 52, 46, 50, 55, 38, 35, 46, 53, 51, 47, 38, 37, 51,
    49, 55, 40, 45, 42, 51, 51, 53, 53, 55, 42, 53, 57, 92, 34, 39, 55, 44,
    50, 57, 94, 38, 39, 57, 96, 36, 40, 47, 40, 49, 57, 99, 59, 113, 7, 10,
    19, 28, 45, 44, 52, 48, 54, 105, 47, 53, 59, 115, 11, 10, 21, 30, 42, 55,
    90, 100, 69, 111, 27, 31, 35, 48, 56, 128, 22, 30, 44, 67, 142, 33, 59,
    117, 26, 38, 41, 98, 85, 130, 34, 66, 171, 9,
]


def verify():
    word = genuine(SEAM) + SUFFIX
    assert word[SEAM] == exact(word[:SEAM])
    assert max(word[:-2]) < 171 and word[-2:] == [171, 9]
    assert set(word[:-1]).isdisjoint({5, 9})
    assert exact(word[:-2]) == 171 and exact(word[:-1]) == 9
    for row in menus(word):
        assert row["parent_position"] + 1 in row["eligible"]
    deficits = defaultdict(int)
    errors = []
    last_visit = {}
    charged = set()
    for i, p in enumerate(word[:-1], 1):
        if not p:
            continue
        child = word[i]
        predicted = exact(word[:i])
        deficit = predicted - child
        assert deficit >= deficits[p]
        if p not in last_visit:
            assert deficit == 0
        if i > SEAM:
            old = max(SEAM, last_visit.get(p, 0))
            baseline = (2 * word[:SEAM].count(p) + len(positive(word[:SEAM], p))
                        if old == SEAM else word[old])
            demand = child - baseline - 2
            births = [ij for ij in positive(word[:i], p) if ij[1] > old]
            assert 0 <= demand <= len(births)
            chosen = births[:demand]
            assert charged.isdisjoint(chosen)
            charged.update(chosen)
            if deficit:
                errors.append([i, p, child, predicted, deficit])
        deficits[p] = deficit
        last_visit[p] = i
    genuine_word = genuine(len(word))
    assert genuine_word[:errors[0][0]] == word[:errors[0][0]]
    assert genuine_word[-1] != 9
    return {
        "positions": len(word),
        "genuine_last": genuine_word[-1],
        "first_inexact_departure_position_parent_child_exact_deficit": errors[0],
        "inexact_departures": len(errors),
        "distinct_charged_pairs": len(charged),
        "pairs_for_171": positive(word[:-1], 171),
        "post64": SUFFIX,
    }


if __name__ == "__main__":
    print(json.dumps(verify(), indent=2))
