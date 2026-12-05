"""Check compulsory positive pairs for the latest-finishing selected parent."""
from collections import Counter, defaultdict, deque
from itertools import combinations, permutations, product
import json
from pathlib import Path

BASE = Path(__file__).resolve().parents[3]
CHECKPOINT = 64

def genuine(n):
    word = [0]
    counts = Counter(word)
    sums = Counter()
    while len(word) < n:
        x = sums[word[-1]]
        for a, c in counts.items():
            sums[a+x] += c
        word.append(x)
        counts[x] += 1
    return word

def positive_pairs(h, p):
    return sum(c*h[p-x] if 2*x < p else c*(c-1)//2
               for x, c in h.items() if 0 < x and 2*x <= p)

class Rows:
    def __init__(self, word):
        self.seed = Counter(word[:CHECKPOINT])
        self.rank = Counter(word[:-1])
        self.children = defaultdict(list)
        for p, child in zip(word[CHECKPOINT-1:-1], word[CHECKPOINT:]):
            self.children[p].append(child)
        for p, row in self.children.items():
            assert p > 0 and all(b >= a+2 for a, b in zip(row, row[1:]))

    def margins(self, active):
        h = self.seed + Counter(y for p in active for y in self.children[p])
        result = {}
        for p in active:
            child = self.children[p][-1]
            h[child] -= 1
            result[p] = 2*self.rank[p] + positive_pairs(h, p) - child
            h[child] += 1
        return result

    def peel(self, active):
        active = set(active)
        removed = []
        while active:
            possible = sorted(p for p, m in self.margins(active).items() if m <= 0)
            if not possible:
                break
            # Margins of other rows cannot increase after a deletion.
            for p in possible:
                active.remove(p)
                removed.append(p)
        return sorted(active), list(reversed(removed))

    def check_order(self, order):
        """Literal positional count in a projected chronological block schedule."""
        visible = list(self.seed.elements())
        for p in order:
            row = self.children[p]
            visible.extend(row[:-1])
            pos = sum(a>0 and b>0 and a+b==p for a,b in combinations(visible,2))
            assert 2*self.rank[p] + pos <= row[-1]
            visible.append(row[-1])

    def certify_minimal(self, active):
        assert all(m > 0 for m in self.margins(active).values())
        schedules = {}
        for p in active:
            remaining, order = self.peel(set(active)-{p})
            assert not remaining and set(order) == set(active)-{p}
            self.check_order(order)
            schedules[p] = order
        return {"parents": active, "margins": self.margins(active),
                "projected_schedules_after_deletion": schedules}

def cycle(rows, active):
    edges = {p:[q for q in active if q != p and rows.margins([p,q])[p] > 0]
             for p in active}
    for root in sorted(active):
        seen = {root}
        queue = deque([root])
        while queue:
            node = queue.popleft()
            if root in edges[node]:
                return True
            for child in edges[node]:
                if child not in seen:
                    seen.add(child)
                    queue.append(child)
    return False

def source_case(name, parents):
    control = json.loads((BASE/f'inputs/control-{name}.json').read_bytes())
    suffix = control['matched_hazard']['post64'] if name=='five' else control['post64']
    word = genuine(CHECKPOINT) + suffix
    rows = Rows(word)
    selected = set(rows.children)
    single = {p for p in selected if rows.margins([p])[p] > 0}
    survivors = sorted(selected-single)
    positive = rows.certify_minimal(parents)
    every_proper = 0
    for subset_size in range(len(parents)):
        for subset in combinations(parents, subset_size):
            core, _ = rows.peel(subset)
            assert not core
            every_proper += 1
    actual = Rows(genuine(len(word)))
    core, order = actual.peel(actual.children)
    assert not core
    actual.check_order(order)
    return {"matched_length":len(word), "individually_defective":sorted(single),
            "remaining_rows_have_binary_cycle":cycle(rows,survivors),
            "joint_obstruction":positive, "core_free_proper_subsets":every_proper,
            "fully_genuine_comparison": {"length":len(word),
                                        "positive_core":core, "projected_order":order}}

def main():
    cases = {"five":source_case('five',[44,51]),
             "nine":source_case('nine',[10,19,26,27,35,39,44,47,48,53,113])}
    assert cases['five']['remaining_rows_have_binary_cycle']
    assert not cases['nine']['remaining_rows_have_binary_cycle']
    # Check both directions of the peeling criterion on arbitrary small tables,
    # even where parent and child positions do not have consecutive labels.
    checked = 0
    for b1,b2,b3 in product((2,3,4,5,6,7), repeat=3):
        rr = Rows.__new__(Rows)
        rr.seed = Counter([0,0,1,2,2,3])
        rr.rank = {3:1,4:1,5:1}
        rr.children = {3:[b1],4:[b2],5:[b3]}
        feasible = False
        for order in permutations(rr.children):
            try:
                rr.check_order(order)
            except AssertionError:
                continue
            feasible = True
        core, order = rr.peel(rr.children)
        assert (not core) == feasible
        if feasible:
            rr.check_order(order)
        checked += 1
    cases["complete_three_row_controls"] = checked
    print(json.dumps(cases,indent=2,sort_keys=True))

if __name__ == '__main__':
    main()
