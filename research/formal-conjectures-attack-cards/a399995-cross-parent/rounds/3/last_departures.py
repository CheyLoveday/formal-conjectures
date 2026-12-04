"""Test whether the final completed departure of each parent accounts for every pair."""
from collections import Counter
from itertools import combinations
from pathlib import Path
import json

HERE = Path(__file__).resolve().parent


def source(length):
    terms = [0]
    sums = Counter()
    while len(terms) < length:
        value = sums[terms[-1]]
        sums.update(x + value for x in terms)
        terms.append(value)
    return terms


def audit(terms):
    # An independent streaming convolution. The current position enters the
    # histogram of sums before inspecting its proposed child.
    sums = Counter()
    last = {}
    first_error = None
    for i, parent in enumerate(terms[:-1], 1):
        sums.update(parent + x for x in terms[:i-1])
        actual = sums[parent]
        proposed = terms[i]
        debt = actual - proposed
        if debt < last.get(parent, (0, 0))[1]:
            raise ValueError("row escaped the monotone-deficit class")
        last[parent] = (i, debt)
        if debt and first_error is None:
            first_error = dict(position=i, parent=parent, actual=actual, proposed=proposed)
    owed = {p: {"last_departure": i, "missing": debt} for p, (i, debt) in last.items() if debt}
    assert (first_error is None) == (not owed)
    return dict(first_error=first_error, final_debts=owed,
                total_final_debt=sum(r["missing"] for r in owed.values()))


def main():
    control = json.loads((HERE / "adverse/hall-controls.json").read_bytes())["matched_hazard"]
    seed = source(64)
    word = seed + control["post64"]
    assert len(word) == control["length"] and word[-1] == 5
    actual = audit(source(len(word)))
    changed = audit(word)
    first = changed["first_error"]
    assert source(first["position"]+1)[:-1] == word[:first["position"]]
    assert not actual["final_debts"] and changed["total_final_debt"] > 0
    # Check the debts again from unordered positions only at the LAST departure
    # for each label. The terminal child itself has no completed departure here.
    for p in set(word[:-1]):
        i = max(k for k in range(1,len(word)) if word[k-1]==p)
        literal = sum(u+v==p for u,v in combinations(word[:i], 2)) - word[i]
        assert literal == changed["final_debts"].get(p, {}).get("missing", 0)
    print(json.dumps({"genuine":actual, "matched_hazard":changed}, indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
