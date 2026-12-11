"""Independent curve-table inverse for the bounded cube-free coefficient.

Input is the ten negative Bennett--Ghadermarzi PDF files, named t0.pdf to
t9.pdf in increasing bands of absolute K. The argument is their directory.
"""

import hashlib
import json
import math
import re
import subprocess
import sys
from collections import defaultdict
from pathlib import Path

from cube_endpoint import deficient_primes


def cubefree(h):
    return all(h % d**3 for d in range(2, h+1) if d**3 <= h)


def table_lifts(directory):
    phases = {-(48*h*h): h for h in range(1, 457) if cubefree(h)}
    rows = defaultdict(list)
    declared = {}
    hashes = []
    parsed_constants = []
    for band in range(10):
        path = directory/f"t{band}.pdf"
        hashes.append(hashlib.sha256(path.read_bytes()).hexdigest())
        text = subprocess.check_output(["pdftotext", "-layout", str(path), "-"], text=True)
        current = None
        for line in text.splitlines():
            head = re.match(r"^\s*(-\d+)\s+(\d+)\s+(?=\[)", line)
            if head:
                current, count = map(int, head.groups())
                assert band*10**6 < abs(current) <= (band+1)*10**6
                parsed_constants.append(current)
                if current in phases:
                    declared[current] = count
            if current in phases:
                rows[current].extend((int(x), int(y)) for x,y in
                                     re.findall(r"\[\s*(-?\d+)\s*,\s*(-?\d+)\s*\]", line))
    assert parsed_constants == sorted(set(parsed_constants), reverse=True)
    lifted = []
    for k,h in phases.items():
        points = rows[k]
        assert len(set(points)) == len(points) == declared.get(k, 0)
        for x,y in points:
            assert y*y == x**3+k and (x,-y) in points
            if min(x,y) <= 0 or x%(4*h) or y%(4*h) or (y//(4*h))%2 != 1:
                continue
            m = (y//(4*h)+1)//2
            root = x//(4*h)
            assert m*m-m+1 == h*root**3
            lifted.append((m,h,root))
    return hashes, phases, sorted(lifted), len(parsed_constants)


def main():
    hashes, phases, lifted, total = table_lifts(Path(sys.argv[1]))
    ns = {(m**3+1,3) for m,_,_ in lifted}
    ns.update(((m-1)**3-1,2) for m,_,_ in lifted if m>=3)
    depths = deficient_primes(sorted(ns))
    if any(p == 0 for p,_ in depths.values()):
        print("Positive witness found in factorization check", file=sys.stderr)
    print(json.dumps({
        "negative_pdf_hashes_by_band": hashes, "parsed_curve_headers": total,
        "maximum_cubefree_h": math.isqrt(10**7//48), "selected_curves": len(phases),
        "lifted_m_h_root": lifted,
        "original_endpoints": len(ns),
        "deficient_prime_and_depth": [[n,d,*depths[n,d]] for n,d in sorted(ns)],
        "positive_witnesses": [[n,d] for n,d in ns if not depths[n,d][0]],
    }, indent=2))


if __name__ == "__main__":
    main()
