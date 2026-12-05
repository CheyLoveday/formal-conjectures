"""Lower bounds for births in intervals between departures of a dangerous supplier."""
import argparse
import json
import sys
from itertools import combinations, product
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parents[2] / "a399995-cross-parent/rounds/2"))
from supplier_cost import load


def gaps(counts, h):
    boundaries = [0, *(d for d in range(2, h+1) if not counts[d]), h+1]
    return [(v-u, u, v) for u, v in zip(boundaries, boundaries[1:])]


def bounds(intervals, budget, allowance):
    jump = allowance+2
    long = sorted(intervals, reverse=True)
    return {
        "largest_mandatory_birth_batch": max(0,long[budget][0]-2) if budget < len(long) else 0,
        "minimum_total_births_beyond_allowance": max(0,sum(max(0,d-jump) for d,_,_ in intervals)-budget*jump),
    }


def controls():
    checked = 0
    for mask in product(range(3), repeat=6):
        counts = [0,0,*mask]
        h = 7
        intervals = gaps(counts,h)
        for size in range(7):
            for path in combinations(range(2,h+1),size):
                q = sum(counts[d] for d in path)
                points = (0,*path,h+2)
                actual = [v-u-2 for u,v in zip(points,points[1:])]
                if min(actual) < 0:
                    continue
                for k in (0,1,3):
                    expected = bounds(intervals,q,k)
                    assert expected["largest_mandatory_birth_batch"] <= max(actual)
                    assert expected["minimum_total_births_beyond_allowance"] <= sum(max(0,d-k) for d in actual)
                    checked += 1
    return checked


def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("table", type=Path)
    p.add_argument("tail", type=Path)
    args = p.parse_args()
    counts = load([args.table,args.tail])
    results = []
    for rank, lower, budgets in [(1,2_123_334,[3]),(2,2_123_674,[0,1])]:
        h = (lower-1)//2
        intervals = gaps(counts,h)
        largest = sorted(intervals,reverse=True)[:5]
        results.append(dict(visit=rank,offset_ceiling=h,longest_gaps=largest,rows=[
            dict(budget=q,**bounds(intervals,q,8)) for q in budgets]))
    print(json.dumps(dict(allowance=8,small_controls=controls(),results=results), indent=2))


if __name__ == "__main__":
    main()
