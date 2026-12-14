"""Apply the split-prime test at 7, then solve the reduced Thue panel."""

from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
import json
import sys
from complement import factor, solve
from joint_variable import UNIT, polynomial_multiply as mul, scalar_value

HERE = Path(__file__).resolve().parent


def seven(nodes, c, orientations):
    exps = dict(factor(c))
    for pairs, js in orientations:
        for j in js:
            g = nodes[23][8]
            for p, r in pairs:
                for _ in range(2 * exps[p]):
                    g = mul(g, nodes[p][r], 7)
            for _ in range(j):
                g = mul(g, UNIT, 7)
            for h in range(7):
                if all(
                    (h * r - 1) % 7
                    in {scalar_value(g, 7, r) * z**3 % 7 for z in range(7)}
                    for r in (3, 5, 6)
                ):
                    return True
    return False


def compute(gp):
    rows = (HERE / "ray_3_23.jsonl").read_bytes().splitlines()
    nodes = {
        p: {r: co for r, co, label in data}
        for kind, p, data, *_ in map(json.loads, rows)
        if kind == "prime"
    }
    choices = json.loads((HERE / "joint_variable.json").read_bytes())[
        "surviving_orientations_and_unit_powers"
    ]
    selected = [c for c, o in choices if seven(nodes, c, o)]
    assert len(selected) == 54
    cases = [(6, 23, c) for c in selected] + [(1, 31, 2), (6, 1295, 1)]
    batches = [cases[i::2] for i in range(2)]
    with ThreadPoolExecutor(max_workers=2) as pool:
        answers = [pool.submit(solve, batch, gp) for batch in batches]
    results = dict(
        pair
        for batch, answer in zip(batches, answers, strict=True)
        for pair in zip(batch, answer.result(), strict=True)
    )
    assert len(results) == len(cases) and all(not results[r] for r in cases[:-2])
    assert [5, 1] in results[cases[-2]] and [6, 1] in results[cases[-1]]
    return [[row, results[row]] for row in cases]


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Enable assertions")
    print(json.dumps(compute(Path(sys.argv[1])), indent=2))
