"""Check the two enumerations, compare direct residue tests and reconstruct all starts."""

from collections import Counter
import json
from pathlib import Path
from mixed import classify, digest, ideals, parse_answers
from screen import possible, trace_ok

ROOT = Path(__file__).resolve().parent


def read(path):
    return json.loads((ROOT / path).read_bytes())


def compare(n):
    table = read("classes.json" if n == 17 else "classes19.json")
    summary = read("through%d.json" % n)
    gp = read("reconstructed.json")[int(n == 19)]
    expected = [(B, c, b + 1, forms) for B, c, b, C, s, h, forms in table["rows"]]
    assert digest(expected) == summary["counts_hash" if n == 17 else "coverage_hash"]
    assert len(table["fields"]) == 2 ** len(table["primes"])
    assert all(len(ideals(B)) == cl for B, cl, *_ in table["fields"])
    from mixed import cover

    counts, rows, cases = cover(n)
    assert expected == rows and digest(cases) == summary["forms_hash"]
    assert counts["forms"] == len(cases) == gp["forms"]
    assert counts["parity_rows"] == len(rows) + counts["nonsplit"]
    labels = []
    passed = []
    for B, c, a, T, U in cases:
        p = next((p for p in table["primes"] if not possible(B, c, a, p)), None)
        if p:
            labels.append("source_mod_" + str(p))
            continue
        p = next(
            (
                p
                for p in table["primes"]
                if (p == 3 or p % 3 == 1) and not trace_ok(T, a, p)
            ),
            None,
        )
        if p:
            labels.append("trace_mod_" + str(p))
            continue
        labels.append("keep")
        passed.append((B, c, a, T, U))
    group = Counter(row[:3] for row in passed)
    assert digest([(*r, group[r[:3]]) for r in rows]) == gp["row_counts_hash"]
    histogram = Counter(labels)
    assert (
        histogram.pop("keep") == len(passed) == gp["passed"]
        and histogram == gp["rejected"]
    )
    if n == 19:
        affine = read("direct-screen.json")
        assert digest(cases) == affine["forms_hash"]
        assert digest(passed) == affine["selected_hash"] == summary["selected_hash"]
        assert digest(labels) == affine["labels_hash"]
        assert histogram == summary["discarded"]
        cases = passed
    solutions = [[] for _ in cases]
    for i, sol in summary["nonempty_solution_lists_one_based"]:
        assert 1 <= i <= len(cases) and not solutions[i - 1] and sol
        solutions[i - 1] = sol
    assert (
        digest(solutions)
        == summary["solver_hash" if n == 19 else "solution_lists_hash"]
    )
    counts, starts = classify(cases, solutions)
    assert counts == summary["checks" if n == 19 else "roots"]
    assert [list(r) for r in starts] == summary["rows"]
    assert len(set(r[0] for r in starts)) == len(starts)
    assert all(not (left and r) for *_, left, r in starts) and summary["both"] == 0
    if n == 17:
        panel = read("mixed-panel.json")
        compare = [
            (N, B, c, u, h, int(not left), int(not r))
            for N, B, u, c, h, left, r in panel["rows"]
        ]
        assert [row for row in starts if row[0] <= panel["max_N"]] == compare
        # The leading-zero reducible form must survive the shear and inverse.
        assert cases[1][3] == (0, 6, 0, -2) and solutions[1] == [[0, -1]]
        assert all(not trace_ok(cases[3949][3], 2, p) for p in (7, 13))
    return {
        "bound": n,
        "rows": len(rows),
        "input_forms": gp["forms"],
        "after_marked_screen": len(passed),
        "different_starts": len(starts),
        "marks": dict(sorted(Counter(f"{left},{r}" for *_, left, r in starts).items())),
        "max_recovered": starts[-1][0],
    }


def controls():
    for packet in [b"", b"[2, []]", b"[1, []]\n[1, []]"]:
        try:
            parse_answers([None], packet)
        except AssertionError:
            continue
        raise ValueError("Accepted incomplete or out-of-order results")
    # Replacing an actual root with the zero vector must fail before the inverse.
    try:
        classify([(1, 1, 1, (2, 0, -6, 0), (0, -3, 0, 1))], [[[0, 0]]])
    except AssertionError:
        return
    raise ValueError("Accepted wrong trace")


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Enable Python assertions")
    controls()
    print(json.dumps([compare(n) for n in (17, 19)], indent=2))
