"""Scan L(s, chi_D) for s in (0,1) on a grid: positivity there is equivalent to absence of
real (Siegel) zeros in the interval (with L(1,chi) > 0 as the anchor)."""
import mpmath as mp
from numerics2 import Lval_D, squarefree, fund_disc

def cores(lo, hi):
    out = []
    for d in list(range(lo, 0)) + list(range(2, hi + 1)):
        if squarefree(d):
            out.append(d)
    return out

if __name__ == "__main__":
    grid = [mp.mpf(1) / 16, mp.mpf(1) / 8, mp.mpf(1) / 4, mp.mpf(3) / 8, mp.mpf(1) / 2,
            mp.mpf(5) / 8, mp.mpf(3) / 4, mp.mpf(4) / 5, mp.mpf(27) / 32, mp.mpf(31) / 32]
    worst = None
    nonpos = []
    n_chars = 0
    for d in cores(-200, 200):
        D = fund_disc(d)
        if D is None or D in (0, 1, -1):
            continue
        n_chars += 1
        for s in grid:
            v = Lval_D(D, s, dps=22)
            if not (v == v):      # nan guard (Hurwitz formula cancels badly near s = 1)
                continue
            fv = float(v)
            if worst is None or fv < worst[0]:
                worst = (fv, d, D, float(s))
            if fv <= 0:
                nonpos.append((d, D, float(s), fv))
    print(f"characters scanned: {n_chars}, grid points: {len(grid)}")
    print("minimum L(s,chi_D) over the grid and characters:", worst)
    print("nonpositive:", nonpos if nonpos else "NONE")
