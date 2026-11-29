"""Dense and sampled scans of L_d(31/32) and L_d(1) over quadratic characters."""
import numpy as np, sys, json, time
import dirl

S0 = 31.0 / 32.0


def one(d, s_list=(S0, 1.0), M=16, K=8, dt=np.float64):
    D = dirl.fundamental_discriminant(d)
    q = abs(D)
    chi = dirl.char_table(q, D, dt=np.float64)
    out = {}
    Ls = {}
    a = np.arange(1, q, dtype=dt) / dt(q)
    for s in s_list:
        z = dirl.hurwitz_reg(s, a, M=M, K=K, dt=dt)
        tot = np.sum(chi[1:].astype(dt) * z)
        Ls[s] = float(tot * dt(q) ** (-dt(s)))
    return q, Ls


def scan(ds, s_list, label):
    rows = []
    t0 = time.time()
    for i, d in enumerate(ds):
        q, Ls = one(d, s_list)
        rows.append((d, q, Ls[S0], Ls[1.0]))
        if i % 500 == 0:
            print("  %s %d/%d  t=%.1fs" % (label, i, len(ds), time.time() - t0), flush=True)
    return rows


def report(rows, tag):
    rows = [r for r in rows if abs(r[0]) != 1]
    arr = np.array([[r[0], r[1], r[2], r[3]] for r in rows], dtype=float)
    i0 = np.argmin(arr[:, 2])
    i1 = np.argmin(arr[:, 3] * (np.log(np.abs(arr[:, 0])) + 16))
    i2 = np.argmax(arr[:, 2])
    print("[%s] n=%d  d in [%d,%d]" % (tag, len(rows), int(arr[:, 0].min()), int(arr[:, 0].max())))
    print("   min L_d(31/32) = %.12f  at d=%d (q=%d)"
          % (arr[i0, 2], int(arr[i0, 0]), int(arr[i0, 1])))
    print("   max L_d(31/32) = %.12f  at d=%d" % (arr[i2, 2], int(arr[i2, 0])))
    print("   #(L_d(31/32) <= 0) = %d" % int(np.sum(arr[:, 2] <= 0)))
    w = arr[:, 3] * (np.log(np.abs(arr[:, 0])) + 16)
    print("   min L_d(1)*(log|d|+16) = %.12f  at d=%d" % (w[i1], int(arr[i1, 0])))
    print("   min L_d(1) = %.12f  at d=%d" % (arr[:, 3].min(), int(arr[np.argmin(arr[:, 3]), 0])))
    print("   #(L_d(1)*(log|d|+16) < 1/2) = %d ;  < 288/625 = %d"
          % (int(np.sum(w < 0.5)), int(np.sum(w < 288.0 / 625.0))))
    return {"min_sign": float(arr[i0, 2]), "argmin_sign": int(arr[i0, 0]),
            "min_w": float(w[i1]), "argmin_w": int(arr[i1, 0]),
            "n_neg_sign": int(np.sum(arr[:, 2] <= 0)),
            "n_w_below_half": int(np.sum(w < 0.5))}


if __name__ == '__main__':
    which = sys.argv[1] if len(sys.argv) > 1 else 'small'
    lo, hi, tag = (int(sys.argv[2]), int(sys.argv[3]), sys.argv[4]) if len(sys.argv) > 4 else (-3000, 3000, which)
    ds = [d for d in range(lo, hi + 1) if d != 0 and dirl.is_squarefree(d)]
    rows = scan(ds, [S0, 1.0], tag)
    json.dump(rows, open('rows_%s.json' % tag, 'w'))
    report(rows, tag)
