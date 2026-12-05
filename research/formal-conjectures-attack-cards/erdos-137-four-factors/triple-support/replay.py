"""Reconcile the twelve triple-support curves and check the original blocks."""
import argparse
import ast
import hashlib
from math import isqrt
from pathlib import Path


KERNELS = (1, 2, 3, 6)
CATALOG_SHA256 = "6ae390689c80df6784bd31ffc418d6ddf8a173db8db91764527782d955b0120f"
# j, k, D, catalogue label and line, x shift from catalogue, original integral x
CURVES = (
    (1, 2, 1, "32a2", 59, -1, (-2, -1, 0)),
    (1, 2, 2, "64a1", 173, -2, (-4, -2, 0)),
    (1, 2, 3, "288d1", 1119, -3, (-6, -3, 0)),
    (1, 2, 6, "576h2", 2648, -6, (-12, -9, -8, -6, 0, 6, 12, 288)),
    (1, 3, 1, "96a1", 278, -1, (-3, -1, 0)),
    (1, 3, 2, "192a2", 683, -3, (-6, -4, -3, -2, 0, 2, 6, 48)),
    (1, 3, 3, "288c1", 1115, -4, (-9, -3, 0)),
    (1, 3, 6, "576b2", 2626, -8, (-18, -6, 0)),
    (2, 3, 1, "96b1", 282, -2, (-3, -2, 0)),
    (2, 3, 2, "192b2", 687, -3, (-6, -4, 0)),
    (2, 3, 3, "288b1", 1111, -5, (-9, -8, -6, 0, 3, 18)),
    (2, 3, 6, "576c2", 2630, -10, (-18, -12, 0)),
)
EXPECTED_STARTS = {
    (0, 1, 2): [1, 2, 48],
    (1, 2, 3): [1, 47],
    (0, 1, 3): [1, 3, 24],
    (0, 2, 3): [1, 6],
}
REJECTIONS = {1: 3, 2: 3, 3: 5, 6: 7, 24: 13, 47: 47, 48: 17}


def require(condition, message):
    if not condition:
        raise ValueError(message)


def is_square(n):
    return n >= 0 and isqrt(n) ** 2 == n


def has_supported_kernel(n):
    return n > 0 and any(
        n % d == 0 and is_square(n // d) for d in KERNELS
    )


def rejection_prime(n, p):
    prime = p >= 2 and all(p % d != 0 for d in range(2, isqrt(p) + 1))
    multiples = [term for term in range(n, n + 4) if term % p == 0] if prime else []
    return len(multiples) == 1 and multiples[0] % (p * p) != 0


def catalog_rows(path):
    data = path.read_bytes()
    require(hashlib.sha256(data).hexdigest() == CATALOG_SHA256, "catalogue SHA-256 mismatch")
    return data.decode("ascii").splitlines()


def check_catalog_row(catalog, label, line, shift, a2, a4, xs):
    row_label, coefficients, x_values = catalog[line - 1].split()
    require(label == row_label, f"wrong curve at catalogue line {line}")
    translated = [
        0,
        3 * shift + a2,
        0,
        3 * shift**2 + 2 * a2 * shift + a4,
        shift**3 + a2 * shift**2 + a4 * shift,
    ]
    require(translated == ast.literal_eval(coefficients), f"wrong model for {label}")
    require(tuple(x + shift for x in ast.literal_eval(x_values)) == xs, f"wrong x list for {label}")


def recompute_with_sage(elliptic_curve, a2, a4, xs, label):
    curve = elliptic_curve([0, a2, 0, a4, 0])
    rank = curve.rank(proof=True, use_database=False)
    basis = curve.gens(proof=True, use_database=False)
    certain = curve.gens_certain()
    require(certain and len(basis) == rank, f"unproven Mordell–Weil basis for {label}")
    points = curve.integral_points(mw_base=basis, both_signs=False)
    require(tuple(sorted(int(p[0]) for p in points)) == xs, f"Sage x list changed for {label}")
    return f"rank={rank} gens_certain={certain}"


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--catalog", type=Path, help="pinned intpts.00000-09999 file")
    parser.add_argument("--sage", action="store_true", help="recompute all integral points in Sage")
    args = parser.parse_args()
    catalog = catalog_rows(args.catalog) if args.catalog else None
    if args.sage:
        from sage.all import EllipticCurve
        from sage.version import version

        print(f"SageMath {version}")

    bases = {(1, 2): set(), (1, 3): set(), (2, 3): set()}
    require(
        {(j, k, d) for j, k, d, *_ in CURVES}
        == {(j, k, d) for j, k in bases for d in KERNELS},
        "wrong offset and squarefree-kernel coverage",
    )
    for j, k, d, label, line, shift, xs in CURVES:
        a2, a4 = (j + k) * d, j * k * d**2
        if catalog is not None:
            check_catalog_row(catalog, label, line, shift, a2, a4, xs)
        basis_status = recompute_with_sage(EllipticCurve, a2, a4, xs, label) if args.sage else ""
        eligible = []
        for x in xs:
            require(is_square(x * (x + j * d) * (x + k * d)), f"{label}: invalid point x={x}")
            m, remainder = divmod(x, d)
            if remainder == 0 and all(has_supported_kernel(t) for t in (m, m + j, m + k)):
                eligible.append(m)
        bases[j, k].update(eligible)
        print(f"{label} offsets=(0,{j},{k}) D={d} x={list(xs)} bases={eligible} {basis_status}".rstrip())

    starts = {
        (0, 1, 2): sorted(bases[1, 2]),
        (1, 2, 3): sorted(m - 1 for m in bases[1, 2] if m > 1),
        (0, 1, 3): sorted(bases[1, 3]),
        (0, 2, 3): sorted(bases[2, 3]),
    }
    require(starts == EXPECTED_STARTS, "offset classification changed")
    require({n for group in starts.values() for n in group} == REJECTIONS.keys(), "missing rejection")
    for n, p in REJECTIONS.items():
        require(rejection_prime(n, p), f"start {n} fails exact exponent-one control at {p}")
    require(not has_supported_kernel(0), "zero must not lift")
    require(not has_supported_kernel(5) and has_supported_kernel(50), "kernel/prime-power control")
    require(not rejection_prime(1, 2), "a prime of exponent three must not reject")
    require(not rejection_prime(48, 51), "a composite factor must not reject")
    print(f"Starts by offsets: {starts}")
    print(f"Exponent-one rejection primes: {REJECTIONS}")


if __name__ == "__main__":
    main()
