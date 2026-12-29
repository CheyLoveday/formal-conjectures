#!/usr/bin/env python3
"""per_line_effect.py -- Round-12 m11/d15: the exact 'variational derivative' of the reverse
entropy under single-line deletion, additivity check, and correlation with role usage.
Finite diagnostics on genuine chains (NOT asymptotic certificates)."""
import sys, json, random
from decimal import Decimal, getcontext
getcontext().prec = 50
sys.path.insert(0, 'src')
from pencil_modification import build, modify, entropies, usage_counts, independence_exact  # noqa

def run(name, theta):
    ch, label = build(name)
    e0 = entropies(ch)
    uc = usage_counts(ch)
    N = ch.N
    eff = {}
    for i, g in enumerate(ch.lines):
        keep = {h: (h != g) for h in ch.lines}
        new, _ = modify(ch, keep)
        e1 = entropies(new)
        eff[i] = dict(dU=float(e1['H_U_given_O'] - e0['H_U_given_O']), dQ=float(e1['Q'] - e0['Q']), dy=float(e1['y'] - e0['y']),
                      dK=float(e1['K'] - e0['K']), dJ=float(e1['J'] - e0['J']), uA=uc['uA'][g], uB=uc['uB'][g], uC=uc['uC'][g])
    dUs = [eff[i]['dU'] for i in range(N)]
    # additivity: top-k by most negative dU vs sum of singles; random sets
    k = max(1, int(round(theta * N)))
    order = sorted(range(N), key=lambda i: eff[i]['dU'])
    S = order[:k]
    keep = {h: (j not in set(S)) for j, h in enumerate(ch.lines)}
    new, _ = modify(ch, keep); e1 = entropies(new)
    actual = float(e1['H_U_given_O'] - e0['H_U_given_O']); predicted = sum(eff[i]['dU'] for i in S)
    rng = random.Random(1)
    R = rng.sample(range(N), k)
    keep = {h: (j not in set(R)) for j, h in enumerate(ch.lines)}
    new2, _ = modify(ch, keep); e2 = entropies(new2)
    actual_r = float(e2['H_U_given_O'] - e0['H_U_given_O']); predicted_r = sum(eff[i]['dU'] for i in R)
    # correlations
    import statistics
    def corr(xs, ys):
        mx, my = statistics.fmean(xs), statistics.fmean(ys)
        sx = sum((x - mx) ** 2 for x in xs) ** 0.5; sy = sum((y - my) ** 2 for y in ys) ** 0.5
        return sum((x - mx) * (y - my) for x, y in zip(xs, ys)) / (sx * sy) if sx > 0 and sy > 0 else float('nan')
    return dict(label=label, N=N, k=k, frac_negative_dU=sum(1 for x in dUs if x < -1e-12) / N, min_dU=min(dUs), max_dU=max(dUs),
                sum_dU=sum(dUs), actual_topk=actual, predicted_topk=predicted, ratio_topk=(actual / predicted if predicted else None),
                actual_random=actual_r, predicted_random=predicted_r, ratio_random=(actual_r / predicted_r if predicted_r else None),
                corr_dU_uC=corr(dUs, [eff[i]['uC'] for i in range(N)]), corr_dU_uB=corr(dUs, [eff[i]['uB'] for i in range(N)]),
                corr_dU_uA=corr(dUs, [eff[i]['uA'] for i in range(N)]), corr_dU_dy=corr(dUs, [eff[i]['dy'] for i in range(N)]),
                frac_dQ_negative=sum(1 for i in range(N) if eff[i]['dQ'] < -1e-12) / N, frac_dy_negative=sum(1 for i in range(N) if eff[i]['dy'] < -1e-12) / N,
                base_w=float(e0['H_U_given_O']))

if __name__ == '__main__':
    out = []
    for name in sys.argv[1:]:
        out.append(run(name, Decimal(0.2) if False else 0.2))
    for o in out:
        print(json.dumps(o, indent=1))
