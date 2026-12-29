#!/usr/bin/env python3
"""Exploratory exact statistics of genuine sampled chains on small graphs.

Independent code for member m2 (dyadic/adverse-fibre controls).
No repository files are modified.  This script is a diagnostic to guide
conjectures; it is not offered as a proof of any asymptotic statement.
"""
from collections import Counter, defaultdict
from fractions import Fraction
from math import log2
import sys


def rational_add(x, y):
    return tuple(a + b for a, b in zip(x, y))


def rational_sub(x, y):
    return tuple(a - b for a, b in zip(x, y))


def rational_mul(t, x):
    return tuple(t * a for a in x)


def proj(t, g):
    return rational_add(g[0], rational_mul(t, g[1]))


def build_chain(lines, s, v, u, r, c):
    """Return list of genuine legal walk rows with exact integer/fraction data.

    lines: list of (a, d) with a,d tuples of Fractions or ints, distinct d.
    The sampled law is B uniform on lines; A uniform in P_s(B) fiber;
    C uniform in P_v(B) fiber.
    """
    lines = [(tuple(Fraction(x) for x in a), tuple(Fraction(x) for x in d))
             for a, d in lines]
    by_s = defaultdict(list)
    by_v = defaultdict(list)
    for i, g in enumerate(lines):
        by_s[proj(s, g)].append(i)
        by_v[proj(v, g)].append(i)
    deg_s = {k: len(x) for k, x in by_s.items()}
    deg_v = {k: len(x) for k, x in by_v.items()}
    rows = []
    for ib, B in enumerate(lines):
        U = proj(s, B)
        for ia in by_s[U]:
            A = lines[ia]
            X = proj(u, A)
            for ic in by_v[proj(v, B)]:
                C = lines[ic]
                D = C[1]
                Y = rational_add(X, rational_mul(c, D))
                Z = proj(r, A)
                lam = Fraction(c) * Fraction(r - s, r - u)
                W = rational_add(U, rational_mul(lam, D))
                rows.append({
                    'A': ia, 'B': ib, 'C': ic, 'U': U, 'V': proj(v, B),
                    'D': D, 'X': X, 'Y': Y, 'Z': Z, 'W': W,
                    'deg_s': deg_s[U], 'deg_v': deg_v[proj(v, B)],
                    'weight': 1,  # unnormalized count; normalize later
                })
    return rows, deg_s, deg_v


def stats(rows, label):
    # total mass denominator: sum over walks 1/(N deg_s deg_v)
    N = len(set((r['A']) for r in rows)) if False else None
    # Compute exact total weight denominator using Fractions
    total = sum(Fraction(1, r['deg_s'] * r['deg_v']) for r in rows)
    # Pr(walk) = (1/Nlines) * (1/(deg_s deg_v)); total over walks should be Nlines
    # because sum_B deg_s deg_v / (deg_s deg_v) = Nlines.
    Nlines = total
    assert Nlines.denominator == 1
    Nlines = int(Nlines)
    # group by O=(Z,Y)
    groups = defaultdict(list)
    for i, row in enumerate(rows):
        groups[(row['Z'], row['Y'])].append(i)
    # exact probabilities: weight_unnorm = 1/(deg_s deg_v), divide by Nlines
    outmass = {}
    ent_o = Fraction(0)  # use float for entropy
    H_O = 0.0
    H_UO = 0.0
    T = 0.0
    w_bits = 0.0
    fibre_sizes = Counter()
    maxatoms = []
    degree_products = Counter()
    for o, idx in groups.items():
        mass = sum(Fraction(1, rows[i]['deg_s'] * rows[i]['deg_v']) for i in idx) / Nlines
        # exact entropy of posterior over walks in this fibre
        Zsum = sum(Fraction(1, rows[i]['deg_s'] * rows[i]['deg_v']) for i in idx)
        probs = [Fraction(1, rows[i]['deg_s'] * rows[i]['deg_v']) / Zsum for i in idx]
        Ho = -sum(float(p) * log2(float(p)) for p in probs)
        outmass[o] = mass
        H_O += float(mass) * Ho
        maxatom = max(probs)
        T += float(mass) * float(maxatom)
        # H(U|O=o): since (U,O) injective on walks, equals Ho
        H_UO += float(mass) * Ho
        fibre_sizes[len(idx)] += 1
        maxatoms.append(float(maxatom))
        for i in idx:
            dp = rows[i]['deg_s'] * rows[i]['deg_v']
            degree_products[dp] += 1
    H_O_bits = -sum(float(p) * log2(float(p)) for p in outmass.values())
    # H(U) = entropy of P_s(B), uniform over |P_s(G)| values
    # compute from rows via U marginal
    Ucnt = Counter()
    for r in rows:
        Ucnt[r['U']] += 1
    # P(U=u) = deg_s(u)/Nlines; rows count = Nlines*deg_s? Actually each B gives
    # deg_s*deg_v walks; U=B's P_s. Count rows per U = sum_B in fiber deg_s*deg_v.
    # Better compute exact P(U=u) = sum_B with P_s(B)=u 1/Nlines.
    B_U = {}
    for r in rows:
        B_U.setdefault(r['B'], r['U'])
    ucount = Counter(B_U.values())
    total_lines = len(B_U)
    H_U_bits = -sum((c / total_lines) * log2(c / total_lines) for c in ucount.values())
    w_bits = H_U_bits - (H_O_bits - H_O)  # H(U|O)=H(U)-I(U;O)=H(U)-H(O)+H(O|U)
    # H(O|U): average over U of H(O|U=u)
    # compute directly as H(U,O)-H(U); H(U,O) = H(O)+H(U|O)
    H_UO_joint = 0.0
    # joint entropy of (U,O)
    joint = Counter()
    for o, idx in groups.items():
        for i in idx:
            joint[(rows[i]['U'], o)] += Fraction(1, rows[i]['deg_s'] * rows[i]['deg_v'])
    # normalize by Nlines
    H_UO_joint = -sum(float(v / Nlines) * log2(float(v / Nlines)) for v in joint.values())
    w_check = H_UO_joint - H_O_bits
    # dyadic J bins: J=(floor log2 deg_s, floor log2 deg_v)
    ElogL = 0.0
    HJ = 0.0
    Jcount = Counter()
    for r in rows:
        Jcount[(r['deg_s'].bit_length() - 1, r['deg_v'].bit_length() - 1)] += 1
    # J distribution under genuine walk law: P(walk) proportional 1/(deg_s deg_v)
    # compute P(J=j) from rows
    Jprob = Counter()
    for r in rows:
        j = (r['deg_s'].bit_length() - 1, r['deg_v'].bit_length() - 1)
        Jprob[j] += Fraction(1, r['deg_s'] * r['deg_v'])
    Jprob = {j: v / Nlines for j, v in Jprob.items()}
    HJ = -sum(float(p) * log2(float(p)) for p in Jprob.values() if p > 0)
    for o, idx in groups.items():
        by_j = defaultdict(list)
        for i in idx:
            r = rows[i]
            by_j[(r['deg_s'].bit_length() - 1, r['deg_v'].bit_length() - 1)].append(i)
        mass = outmass[o]
        for j, ind in by_j.items():
            ElogL += float(mass) * log2(len(ind))
    print(f"=== {label} ===")
    print(f"lines={total_lines}, walks={len(rows)}, outputs={len(groups)}, "
          f"log2 lines={log2(total_lines):.6g}, H(U)={H_U_bits:.6g} bits, "
          f"H(O)={H_O_bits:.6g} bits, w=H(U|O)={w_check:.6g} bits, "
          f"ElogL(J)={ElogL:.6g}, H(J)={HJ:.6g}")
    print(f"T_r={T:.6g}, -log2 T={-log2(T) if T>0 else float('inf'):.6g}, "
          f"2^-w={2**(-w_check):.6g}")
    print(f"fibre size histogram (top): {fibre_sizes.most_common(10)}")
    print(f"maxatom min/max: {min(maxatoms):.6g} / {max(maxatoms):.6g}")
    return {
        'Nlines': total_lines, 'walks': len(rows), 'outputs': len(groups),
        'H_U': H_U_bits, 'H_O': H_O_bits, 'w': w_check, 'ElogL': ElogL,
        'HJ': HJ, 'T': T, 'fibre_sizes': fibre_sizes, 'groups': groups,
        'rows': rows, 'outmass': outmass,
    }


def graph_216():
    U_VALUES = list(range(6))
    V_VALUES = [4 ** j for j in range(36)]
    lines = [((u % 3, 0), (-u, v)) for u in U_VALUES for v in V_VALUES]
    return lines


def graph_Q(Q):
    # Green-Ruzsa squares graph mod Q: lines (x_d, d), d=1..Q-1
    lines = []
    for d in range(1, Q):
        x = (d * d) % Q
        lines.append(((x,), (d,)))
    return lines


def graph_nonlinear(p):
    # From round-10 m2: lines P_0=(0,0,l,m,n), d=(a,b,-l/2+am+bn,-m,-n)
    # in F_p^5, encoded as integers mod p.  For the chain s=0,v=u=1,r=2,c=1
    # we need vector operations over F_p, not rationals; handle separately.
    pass


if __name__ == '__main__':
    # 216-line graph: s=0, v=1, u=2, c=2, r=1
    lines = graph_216()
    rows, ds, dv = build_chain(lines, s=0, v=1, u=2, r=1, c=2)
    stats(rows, "216-line graph r=1")
    # Q=105 squares graph (104 lines) from m10 checks: s=0,v=1,u=2,r=3,c=1
    lines = graph_Q(105)
    rows, ds, dv = build_chain(lines, s=0, v=1, u=2, r=3, c=1)
    stats(rows, "Q=105 squares graph r=3")
    lines = graph_Q(105)
    rows, ds, dv = build_chain(lines, s=0, v=1, u=2, r=2, c=1)
    stats(rows, "Q=105 squares graph r=2")


def dyadic_identities(rows, groups, outmass, label):
    """Verify the exact dyadic fibre comparability brackets on a finite chain."""
    Nlines = None
    # total probability mass compute
    tot = sum(Fraction(1, r['deg_s'] * r['deg_v']) for r in rows)
    assert tot.denominator == 1
    Nlines = int(tot)
    # T_r (max atom weighted), T_r^J (same-J max atom sum), E[1/L_{O,J}]
    T = Fraction(0)
    TJ = Fraction(0)
    E_invL = Fraction(0)
    ElogL = 0.0
    n_bins_max = 0
    multi_outputs = 0
    max_ratio = Fraction(0)
    for o, idx in groups.items():
        massZ = sum(Fraction(1, rows[i]['deg_s'] * rows[i]['deg_v']) for i in idx)
        # max atom overall
        maxw = max(Fraction(1, rows[i]['deg_s'] * rows[i]['deg_v']) for i in idx)
        T += maxw / Nlines
        by_j = defaultdict(list)
        for i in idx:
            r = rows[i]
            by_j[(r['deg_s'].bit_length() - 1, r['deg_v'].bit_length() - 1)].append(i)
        n_bins_max = max(n_bins_max, len(by_j))
        if len(by_j) > 1:
            multi_outputs += 1
        for j, ind in by_j.items():
            mw = max(Fraction(1, rows[i]['deg_s'] * rows[i]['deg_v']) for i in ind)
            TJ += mw / Nlines
            L = len(ind)
            E_invL += (sum(Fraction(1, rows[i]['deg_s'] * rows[i]['deg_v']) for i in ind) / Nlines) / L
            ElogL += float(sum(Fraction(1, rows[i]['deg_s'] * rows[i]['deg_v']) for i in ind) / Nlines) * log2(L)
        # compare local ratio TJ_o / T_o
        lo_T = maxw
        lo_TJ = sum(max(Fraction(1, rows[i]['deg_s'] * rows[i]['deg_v']) for i in ind) for ind in by_j.values())
        if lo_T > 0:
            max_ratio = max(max_ratio, Fraction(lo_TJ, lo_T))
    # exact brackets
    assert T <= TJ
    assert E_invL / 4 <= TJ <= 4 * E_invL
    print(f"  [dyadic] {label}: T={float(T):.12g} TJ={float(TJ):.12g} "
          f"E[1/L_J]={float(E_invL):.12g} TJ/E1L={float(TJ/E_invL):.6g} "
          f"ElogL={ElogL:.6g} maxbins/output={n_bins_max} multi-outputs={multi_outputs} "
          f"max TJ_o/T_o={float(max_ratio):.6g}")
    return T, TJ, E_invL, ElogL, multi_outputs
