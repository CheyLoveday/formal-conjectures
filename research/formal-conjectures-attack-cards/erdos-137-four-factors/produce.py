"""Enumerate the affine integral points on the D=6 model using SageMath."""

import json

from sage.all import EllipticCurve, QQ, ZZ
from sage.env import SAGE_VERSION
from sage.structure.proof.all import elliptic_curve


def affine(point):
    if point[2] != 1 or point[0] not in ZZ or point[1] not in ZZ:
        raise ValueError(f"expected an affine integral point, got {point}")
    return [int(point[0]), int(point[1])]


def main():
    elliptic_curve(True)
    model = [0, -60, 0, 324, 0]
    curve = EllipticCurve(QQ, model)
    rank = int(curve.rank(proof=True, use_database=False))
    basis = curve.gens(proof=True, use_database=False)
    if not curve.gens_certain():
        raise RuntimeError("Sage did not certify the Mordell–Weil basis")
    points = curve.integral_points(mw_base=basis, both_signs=True)
    result = {
        "sage_version": SAGE_VERSION,
        "elliptic_curve_proof": elliptic_curve(),
        "label": curve.cremona_label(),
        "model": model,
        "rank": rank,
        "basis": [affine(point) for point in basis],
        "basis_certified": True,
        "rank_and_basis_use_database": False,
        "torsion_order": int(curve.torsion_order()),
        "affine_integral_points": sorted(affine(point) for point in points),
    }
    print(json.dumps(result, indent=2))


if __name__ == "__main__":
    main()
