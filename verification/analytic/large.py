"""Large |d| sample: is the sign at 31/32 still positive, and how much slack
is there in L_d(1)*(log|d|+16)?"""
import numpy as np, time, json, sys
import dirl

S0 = 31.0 / 32.0


def probes(d, sigmas=(S0, 1.0)):
    D = dirl.fundamental_discriminant(d)
    q = abs(D)
    chi = dirl.char_table(q, D, dt=np.float64)
    out = {}
    for s in sigmas:
        z = dirl.hurwitz_reg(s, np.arange(1, q, dtype=np.float64) / q, dt=np.float64)
        out[s] = float(np.sum(chi[1:] * z) * q ** (-s))
    return q, out


def main(lo, hi, count):
    rng = np.random.default_rng(20261129)
    cands = []
    while len(cands) < count:
        d = int(rng.integers(lo, hi))
        if dirl.is_squarefree(d):
            cands.append(d)
    rows = []
    t0 = time.time()
    for i, d in enumerate(cands):
        q, o = probes(d)
        e2 = 0 if d % 2 == 0 else (1 if d % 8 in (1, 7) else -1)
        rows.append((d, q, o[S0], o[1.0], e2))
        print("  d=%9d q=%9d  L(31/32)=%12.8f  L(1)=%12.8f  eps2=%+d  (%.1fs)"
              % (d, q, o[S0], o[1.0], e2, time.time() - t0), flush=True)
    json.dump(rows, open('rows_large.json', 'w'))
    a = np.array(rows, dtype=float)
    w = a[:, 3] * (np.log(np.abs(a[:, 0])) + 16)
    print("\nmin L(31/32) = %.8f at d=%d" % (a[:, 2].min(), int(a[a[:, 2].argmin(), 0])))
    print("max L(31/32) = %.8f at d=%d" % (a[:, 2].max(), int(a[a[:, 2].argmax(), 0])))
    print("min L(1)      = %.8f at d=%d" % (a[:, 3].min(), int(a[a[:, 3].argmin(), 0])))
    print("min L(1)*(log|d|+16) = %.8f at d=%d" % (w.min(), int(a[w.argmin(), 0])))
    print("convention-J at 1: L(1)/(1-eps2/2) in [%.6f, %.6f]"
          % ((a[:, 3] / (1 - a[:, 4] / 2)).min(), (a[:, 3] / (1 - a[:, 4] / 2)).max()))


if __name__ == '__main__':
    lo, hi, n = int(sys.argv[1]), int(sys.argv[2]), int(sys.argv[3])
    main(lo, hi, n)
