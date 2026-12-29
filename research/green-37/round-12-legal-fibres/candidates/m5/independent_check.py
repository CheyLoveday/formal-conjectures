#!/usr/bin/env python3
# Independent replay of Round-12 m5 finite-roster SD certificates.
# Reads rosters.json; does not import the construction script. Exact rational arithmetic only.
import json
from fractions import Fraction as F

def parse(s):
    return F(s)

def T(t, sigma):
    t = F(t); sigma = F(sigma)
    if sigma == 0 or t == 0:
        raise ValueError("degenerate T")
    return ((sigma + 1) * t - 1) / (sigma * t)

with open('rosters.json', encoding='utf-8') as fh:
    data = json.load(fh)

report = []
# --- explicit four-slope certificates ---
for name, rec in data['explicit_4_slope_rosters'].items():
    S = [parse(x) for x in rec['S']]
    sig = parse(rec['sigma'])
    R = sorted(parse(x) for x in rec['R'])
    assert len(S) == 2 and len(set(S)) == 2
    assert all(x not in (F(0), F(1)) for x in S)
    assert len(R) == 4 and len(set(R)) == 4
    Ts = sorted({T(t, sig) for t in S})
    R2 = sorted(set([F(0), F(1)]) | set(S) | set(Ts))
    assert R2 == R, (name, R2, R)
    assert [str(x) for x in Ts] == rec['T_S'] or sorted(F(str(z)) for z in rec['T_S']) == Ts
    report.append(f"explicit4 {name}: S={rec['S']} sigma={rec['sigma']} T(S)={[str(x) for x in Ts]} R={[str(x) for x in R]} OK")

# --- one-parameter family ---
for a_str, rec in data['family_checks'].items():
    a = parse(a_str)
    assert a not in (F(-2), F(-1), F(0))
    S = [parse(x) for x in rec['S']]
    sig = parse(rec['sigma'])
    R = sorted(parse(x) for x in rec['R'])
    assert sig == a + 1 and len(S) == 2
    assert all(x not in (F(0), F(1)) for x in S)
    R2 = sorted(set([F(0), F(1)]) | set(S) | {T(t, sig) for t in S})
    assert R2 == R
    assert R == sorted({F(0), F(1), F(1)/(a+1), F(1)/(a+2)})
    report.append(f"family a={a_str}: R={rec['R']} OK")

# --- normalized classification condition examples ---
for rec in data['normalized_examples']:
    C = parse(rec['C']); D = parse(rec['D'])
    cond = rec['condition']
    if cond == 'A':
        ok = (D - C == 1) or (C - D == 1)
        # check dual pair: sigma=C+1 fixes C and sends D to oo if D=C+1
        if D - C == 1:
            sig = C + 1
            ok = ok and (C / (sig - C) == C) and (D == sig)
        else:
            sig = D + 1
            ok = ok and (D / (sig - D) == D) and (C == sig)
    elif cond in ('B1', 'B2'):
        ok = (D*D - D*C - C == 0) or (C*C - C*D - D == 0)
        if D*D - D*C - C == 0:
            sig = D
            ok = ok and (C / (sig - C) == D) and (D == sig)
        else:
            sig = C
            ok = ok and (D / (sig - D) == C) and (C == sig)
    elif cond == 'C':
        ok = (C*D + C + D == 0)
        sig = F(-1)
        ok = ok and (C / (sig - C) == D) and (D / (sig - D) == C)
    else:
        raise AssertionError(cond)
    assert ok, rec
    report.append(f"normalized {rec['name']}: C={C} D={D} condition {cond} dual-pair check OK")

# --- iterative rosters and beta recursion ---
allR = [[parse(x) for x in row] for row in data['all_rosters']]
betas = [parse(x) for x in data['betas']]
assert len(allR) == len(betas) == len(data['iteration_steps']) + 1
assert sorted(parse(x) for x in data['initial_roster_S1']) == allR[0]
assert sorted(allR[0]) == sorted([F(0), F(1,3), F(1,2), F(1)])
assert len(allR[0]) == 4
for i, st in enumerate(data['iteration_steps']):
    old = allR[i]
    new = allR[i+1]
    K = st['translate_K']
    Sp = sorted({z + K for z in old})
    assert [str(z) for z in Sp] == st['translated_old_roster']
    assert all(z not in (F(0), F(1)) for z in Sp)
    sig = parse(st['sigma'])
    fixed = parse(st['fixed_slope'])
    assert sig * fixed == 1
    assert T(fixed, sig) == fixed
    Ts = sorted({T(z, sig) for z in Sp})
    assert [str(z) for z in Ts] == st['T_images']
    R2 = sorted(set([F(0), F(1)]) | set(Sp) | set(Ts))
    assert R2 == sorted(new), (i, R2, new)
    assert len(new) == st['new_roster_size']
    b_new = F(2) - F(1)/(2*betas[i])
    assert b_new == betas[i+1] == parse(st['new_beta'])
    assert betas[i+1] < betas[i]
    assert betas[i+1] > F(5,3)
    assert (betas[i+1]-1)**2 > F(1,2)
    report.append(f"iteration {i+1}: |old|={len(old)} K={K} sigma={st['sigma']} |new|={len(new)} beta={betas[i+1]} OK")
assert allR[-1] == sorted(parse(x) for x in data['final_roster'])
assert betas[0] == F(7,4)
assert betas[1] == F(12,7) < F(7,4)
assert all(b > F(5,3) for b in betas)
assert all((b-1)**2 > F(1,2) for b in betas)
report.append("beta sequence decreasing, all > 1+1/sqrt(2) > 5/3, beta_1=7/4, beta_2=12/7<7/4 OK")

# --- alpha polynomial barrier ---
pv = lambda z: z**3 - 4*z + 2
assert pv(F(5,3)) == F(-1,27) < 0
assert pv(F(67,40)) == F(-37,64000) < 0
assert pv(F(2)) == 2 > 0
assert 3*F(5,3)**2 - 4 > 0  # p' > 0 on [5/3,2]
assert F(67,40) - F(5,3) == F(1,120)
assert F(1,120) > F(1, 10**10) and 10**10 < 10**24000
report.append("alpha in (67/40,2), 67/40-5/3=1/120>10^-24000 OK")

# --- 62/12 ratio ---
assert 12**5 > 62**3
report.append("12^5 > 62^3 (i.e. log62/log12 < 5/3) OK")

# --- affine equivalence of m14 finite roster and our listed affine roster ---
m14_finite = [F(0), F(1), F(2), F(4,3)]
ours = [F(-1), F(-1,3), F(0), F(1)]
assert sorted(1 - x for x in ours) == sorted(m14_finite)
report.append("affine map t->1-t sends {-1,-1/3,0,1} to {0,1,2,4/3}; certificate transfers OK")

# --- tiny countermodel / sharpness recomputation ---
for n in [3, 5, 8]:
    M = n + 1
    lines = [(F(i*M), F(j - i*M)) for i in range(1, n+1) for j in range(1, n+1)]
    assert len(lines) == n*n and len({d for a,d in lines}) == n*n
    assert len({a for a,d in lines}) == n and len({a+d for a,d in lines}) == n
    P2 = {a + 2*d for a,d in lines}
    assert len(P2) > n
report.append("two-slope grid sharpness |G|=n^2 at projections n and outside-slope blow-up OK")

# --- one-slope bush ---
for n in [3, 5]:
    lines = [(F(0), F(d)) for d in range(1, n+1)]
    assert len(lines) == n and len({a for a,d in lines}) == 1
report.append("one-slope bush |G|=n with |P_0|=1 OK")

print('\n'.join(report))
print('ALL INDEPENDENT CHECKS PASS')
