"""Complete degree-23 lower-squareclass panel using certified trace cubics."""

from collections import Counter
import importlib.util
import json
from math import isqrt
from pathlib import Path
import subprocess
import sys
import tempfile


def squarefree(b):
    return all(b % (p * p) for p in range(2, isqrt(b) + 1))


def certified_counts(class_script, bound, control_B):
    request = (
        class_script.read_text()
        + f"\ncontrols({bound});principal_count({control_B});quit;\n"
    )
    with tempfile.TemporaryFile() as source:
        source.write(request.encode())
        source.seek(0)
        result = subprocess.run(
            ["gp", "-q", "-f", "-s", "256M"],
            stdin=source,
            capture_output=True,
            check=True,
        )
    assert not result.stderr, result.stderr
    return [json.loads(line) for line in result.stdout.splitlines()]


def calculate(mixed_path, classes_path, bound):
    spec = importlib.util.spec_from_file_location("pinned_mixed", mixed_path)
    mixed = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mixed)
    all_b = [b for b in range(1, bound + 1) if b % 23 and squarefree(b)]
    possible_b = [b for b in all_b if b % 24 == 1]
    cases = []
    form_counts = []
    for b in possible_b:
        B = 23 * b
        rows = [(B, 6, 2, T, U) for T, U in mixed.cubics(B, 12)]
        form_counts.append([B, len(mixed.ideals(B)), len(rows)])
        cases.extend(rows)
    control_B = 23 * 97369
    count_check = certified_counts(classes_path, bound, control_B)
    assert form_counts == count_check[:-1]
    control_cases = [(control_B, 6, 2, T, U) for T, U in mixed.cubics(control_B, 12)]
    assert count_check[-1] == [
        control_B,
        len(mixed.ideals(control_B)),
        len(control_cases),
    ]
    control_rows = []
    for i, ((_, _, _, T, U), sol) in enumerate(
        zip(control_cases, mixed.thue(control_cases), strict=True), 1
    ):
        for x, y in sol:
            assert mixed.evaluate(T, x, y) == 1
            cu = abs(mixed.evaluate(U, x, y))
            cH = 1 + control_B * cu**2
            ch = mixed.cube_root(cH // 6)
            assert 6 * ch**3 == cH
            marks = ch % 6 == 0, cu % 97369 == 0, cu % 23 != 0
            control_rows.append([i, x, y, ch, cu, *marks])
    assert any(row[3:] == [72, 1, True, False, True] for row in control_rows)
    roots = mixed.thue(cases)
    counts = Counter()
    starts = set()
    for (B, c, a, T, U), pairs in zip(cases, roots, strict=True):
        counts["pairs"] += len(pairs)
        for x, y in pairs:
            assert mixed.evaluate(T, x, y) == 1
            u = abs(mixed.evaluate(U, x, y))
            H = 1 + B * u * u
            h = mixed.cube_root(H // 6)
            assert h >= 1 and H == 6 * h**3 and h % 2 == 0 and u % 2 == 1
            b = B // 23
            assert h % 23 == 3 and (H - 1) % 23 == 0
            marks = h % 6 == 0, u % b == 0, u % 23 != 0
            starts.add((b, u, h, *marks))
    return {
        "bound_b": bound,
        "raw_b": len(all_b),
        "eligible_b_mod_24": len(possible_b),
        "class_and_form_counts_by_B": form_counts,
        "forms_sha256": mixed.digest(cases),
        "solution_lists_sha256": mixed.digest(roots),
        "nonempty_solution_lists_one_based": [
            [i, pairs] for i, pairs in enumerate(roots, 1) if pairs
        ],
        "cubics": len(cases),
        "signed_pairs": counts["pairs"],
        "columns": [
            "b",
            "u",
            "h",
            "6_divides_h",
            "b_divides_u",
            "23_does_not_divide_u",
        ],
        "distinct_starts": sorted(starts),
        "marked_count": sum(all(row[3:]) for row in starts),
        "outside_panel_control": {
            "B": control_B,
            "field_classes_and_cubics": count_check[-1][1:],
            "columns": [
                "form",
                "x",
                "y",
                "h",
                "u",
                "6_divides_h",
                "b_divides_u",
                "23_does_not_divide_u",
            ],
            "rows": control_rows,
        },
    }


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Enable Python assertions")
    print(
        json.dumps(
            calculate(Path(sys.argv[1]), Path(sys.argv[2]), int(sys.argv[3])), indent=2
        )
    )
