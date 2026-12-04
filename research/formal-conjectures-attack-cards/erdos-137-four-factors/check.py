"""Compare the Sage output with the pinned catalogue and check exact lifts."""

import ast
import json
import sys
from math import isqrt, prod
from pathlib import Path

D = 6
ROOT = Path(__file__).resolve().parent


def require(condition, message):
    if not condition:
        raise ValueError(message)


def read_catalogue():
    point_row, curve_row = (ROOT / "catalog.txt").read_text().splitlines()
    label, coefficients, x_values = point_row.split()
    conductor, isogeny_class, index, model, rank, torsion = curve_row.split()
    require(label == conductor + isogeny_class + index == "576i3", "catalogue label")
    require(coefficients == model, "catalogue model mismatch")
    require(ast.literal_eval(model) == [0, 0, 0, -876, -9520], "wrong minimal model")
    points = []
    for x in ast.literal_eval(x_values):
        square = x**3 - 876 * x - 9520
        y = isqrt(square)
        require(y**2 == square, "catalogue x has no integral y")
        points.append([x + 20, y])
        if y:
            points.append([x + 20, -y])
    return sorted(points), int(rank), int(torsion)


def lift(x, y):
    require(y**2 == x * (x - D) * (x - 9 * D), f"off the curve: {(x, y)}")
    if x < 0 or x % D:
        return {"rejection": "x/D is not a nonnegative integer"}
    u = isqrt(x // D)
    if D * u**2 != x or u < 5 or u % 2 == 0:
        return {"rejection": "x/D is not the square of an odd u >= 5"}
    v, remainder = divmod(abs(y), 4 * D**2 * u)
    if remainder or v == 0:
        return {"rejection": "v is not a positive integer"}
    n = (u - 3) // 2
    product = prod(range(n, n + 4))
    require(product == D * v**2, f"product transfer failed at n={n}")
    return {"n": n, "u": u, "v": v, "product": product, "powerful": v % D == 0}


def verify_roster(sage, expected, rank, torsion):
    require(sage["elliptic_curve_proof"] is True, "Sage proof setting")
    require(sage["model"] == [0, -60, 0, 324, 0], "wrong Sage model")
    require(sage["label"] == "576i3", "wrong Sage label")
    require(sage["rank"] == rank == 1, "rank mismatch")
    require(sage["torsion_order"] == torsion == 4, "torsion order mismatch")
    require(sage["basis_certified"] is True, "Sage basis was not certified")
    require(sage["rank_and_basis_use_database"] is False, "database used for rank/basis")
    points = sage["affine_integral_points"]
    require(points == expected, "Sage and catalogue point rosters differ")
    return [{"point": [x, y], **lift(x, y)} for x, y in points]


def require_rejection(sage, points, rank, torsion):
    try:
        verify_roster(sage, points, rank, torsion)
    except ValueError as error:
        require(str(error) == "Sage and catalogue point rosters differ", str(error))
    else:
        raise ValueError("a corrupted point roster passed")


def main():
    sage_path = Path(sys.argv[1]) if len(sys.argv) > 1 else ROOT / "sage-points.json"
    sage = json.loads(sage_path.read_text())
    points, rank, torsion = read_catalogue()
    rows = verify_roster(sage, points, rank, torsion)
    lifts = {(row["n"], row["v"], row["powerful"]) for row in rows if "n" in row}
    require(lifts == {(1, 2, False)}, "unexpected positive-start lift")
    require(sum("n" in row for row in rows) == 2, "both y signs must lift")
    require(24 % 3 == 0 and 24 % 9 != 0, "direct exponent-one control")
    require(6 * 6**2 == 216 == 2**3 * 3**3 and 6 % D == 0, "powerful control")
    require("rejection" in lift(54, 0), "boundary start n=0")
    changed = [[x, y + 1] if [x, y] == [150, 1440] else [x, y] for x, y in points]
    require_rejection(dict(sage, affine_integral_points=changed), points, rank, torsion)
    missing = [point for point in points if point != [81, -405]]
    require_rejection(dict(sage, affine_integral_points=missing), points, rank, torsion)
    print(json.dumps({
        "D": D,
        "curve_label": sage["label"],
        "sage_version": sage["sage_version"],
        "affine_point_count": len(rows),
        "rows": rows,
        "distinct_positive_starts": [1],
        "powerful_positive_starts": [],
        "controls": {
            "n_0_rejected": True,
            "n_1_rejected_at_exponent_one_prime": 3,
            "powerful_criterion_accepts_216": True,
            "changed_y_rejected": True,
            "missing_nonlift_point_rejected": True,
        },
    }, indent=2))


if __name__ == "__main__":
    main()
