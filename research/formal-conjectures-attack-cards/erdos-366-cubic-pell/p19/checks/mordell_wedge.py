"""Recover the p=19 predecessor wedge from the ten negative Mordell tables.

Usage: python3 mordell_wedge.py DIRECTORY > mordell-wedge.json
DIRECTORY holds the authors' t0.pdf, ..., t9.pdf in order of |k|.
"""

from collections import Counter
from hashlib import sha256
from math import gcd, isqrt, prod
from pathlib import Path
import json
import re
import subprocess
import sys


LIMIT = 10_000_000
# Bennett and Ghadermarzi, LMS J. Comput. Math. 18 (2015), printed p.643, Table 2.
PUBLISHED = {
    0: 9_165_396, 1: 167, 2: 729_968, 3: 23, 4: 67_639, 5: 10,
    6: 23_531, 7: 3, 8: 7318, 9: 6, 10: 2912, 11: 4, 12: 1351,
    14: 655, 16: 340, 18: 238, 20: 160, 22: 107, 24: 71, 26: 37,
    28: 20, 30: 15, 32: 8, 34: 8, 36: 2, 38: 1, 40: 1, 42: 1,
    44: 2, 46: 2, 48: 1, 50: 2, 66: 1,
}
HASHES = (
    "5ad1afe4b3f64fbebfc8939e297782392c0b04d544d51d2a50f97732b44ab903",
    "835829d38083550f3072c4f3eb4dac469e1ac45a104b18b475798aa78c1522ee",
    "d6e6b55efd94880266ecf029637f0a4a851b3b92f391e238fbee0f71d141869b",
    "3bbe72532eb392245934337bd9f06b4ea1a0fc68a3deb8010a889a068f21346b",
    "dff4d04f3522bb00490a112119e2f1e79ef70a346b218ee2200a8215e20bd642",
    "8d1253476a7fa9c3ed1b6039d4e9d94203bc2af35fe33b56a9bd8d7ea0fb579e",
    "f757392a2d51469e2cf99244ff2c6c3ba4ee1af4d94aea551dbe151b2993e0da",
    "ac6040e4144d5b51dca8b7c9cac48f87976dbda5978211f425e38d7054ffc257",
    "6f2b3c427adec1fe814406fa30360856eebb4db4ecc410cb21fc10ec613fc778",
    "c46be49768fb5cf49897695dc923e11665e24130a2fa806ef1266d7b20b11f1a",
)
HEADER = re.compile(r"^\s*(-\d+)[ \t]+(\d+)[ \t]+(?=\[)", re.MULTILINE)
COORD = re.compile(r"\[\s*(-?\d+)\s*,\s*(-?\d+)\s*\]")


def factor(n):
    result = {}
    p = 2
    while p * p <= n:
        while n % p == 0:
            result[p] = result.get(p, 0) + 1
            n //= p
        p += 1
    if n > 1:
        result[n] = 1
    return result


def twists():
    result = {}
    d = 1
    while (19*d)**3 <= LIMIT:
        if d % 19 != 0 and all(e == 1 for e in factor(d).values()):
            for h in range(1, 1 + isqrt(LIMIT // (19*d)**3)):
                if gcd(h, 19*d) > 1 or any(e > 2 for e in factor(h).values()):
                    continue
                k = -h**2 * (19*d)**3
                assert k not in result
                result[k] = (d, h)
        d += 1
    return result


def selected_rows(directory, selected):
    histogram = Counter()
    points = {k: [] for k in selected}
    last = 0
    for band, digest in enumerate(HASHES):
        pdf = directory / f"t{band}.pdf"
        if sha256(pdf.read_bytes()).hexdigest() != digest:
            raise ValueError(f"source hash mismatch in {pdf}")
        page = subprocess.check_output(["pdftotext", "-layout", str(pdf), "-"], text=True)
        headers = list(HEADER.finditer(page))
        for i, match in enumerate(headers):
            k, size = map(int, match.groups())
            assert k < last and band*10**6 < -k <= (band + 1)*10**6
            last = k
            histogram[size] += 1
            if k in points:
                end = headers[i+1].start() if i+1 < len(headers) else len(page)
                row = sorted((int(x), int(y)) for x, y in COORD.findall(page, match.end(), end))
                assert len(row) == size == len(set(row))
                assert all(y*y == x**3 + k and (x, -y) in row for x, y in row)
                points[k] = row
    histogram[0] = LIMIT - sum(histogram.values())
    if histogram != PUBLISHED:
        raise ValueError("negative-curve multiplicities disagree with Table 2")
    return points


def main(directory):
    selected = twists()
    points = selected_rows(directory, selected)
    lifts = []
    source = []
    for k, (d, h) in selected.items():
        D = 19*d
        for x, y in points[k]:
            if x <= 0 or y <= 0 or x % (h*D) or y % (h*D**2):
                continue
            u, v = y // (h*D**2), x // (h*D)
            L, H = D*u*u, h*v**3
            assert H == L+1
            guards = {"exact_19": u % 19 != 0, "left": u % d == 0,
                      "right": v % prod(factor(h)) == 0, "odd_index": isqrt(H)**2 != H}
            assert guards["left"] == all(e >= 2 for e in factor(L//19).values())
            assert guards["right"] == all(e >= 3 for e in factor(H).values())
            assert guards["exact_19"] == (L % 19 == 0 and L % (19*19) != 0)
            record = {"k": k, "d": d, "h": h, "x": x, "y": y, "u": u, "v": v,
                      "L": L, "H": H, "S": 2*L+1, "guards": guards}
            lifts.append(record)
            if all(guards.values()):
                source.append(2*L+1)
    selected_counts = [[k, *selected[k], len(row)] for k, row in sorted(points.items(), reverse=True)]
    return {"source_pdf_sha256": HASHES, "table2_full_histogram_matches": True,
            "negative_curves_with_points": LIMIT - PUBLISHED[0],
            "selected_k_d_h_npoints": selected_counts,
            "selected_with_points": sum(bool(row) for row in points.values()),
            "selected_signed_points": sum(map(len, points.values())),
            "positive_inverse_lifts": sorted(lifts, key=lambda row: row["H"]),
            "both_marks_and_exact_19": [r["S"] for r in lifts if all(r["guards"][key] for key in ("left", "right", "exact_19"))],
            "odd_index_source_S": sorted(source)}


if __name__ == "__main__":
    if not __debug__:
        sys.exit("run the verifier without Python optimization")
    print(json.dumps(main(Path(sys.argv[1])), indent=2))
