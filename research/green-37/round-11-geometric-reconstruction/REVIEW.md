# Round 11 — review and verification record

## Target and custody

- Canonical target: `FormalConjectures/GreensOpenProblems/37.lean`, SHA-256
  `e1c00591fae8d2aaf70fa5e18289f9af69a0524d4a9b63a19c68dc8953223e9f`.
- `Green37.green_37_lower_bound` still contains `sorry` at line 104. The file
  and the complete Round-10 tree match the base commit byte-for-byte.
- Base/HEAD at launch: `de124aa3597eddf2dd3c86b90d27473167aed139` on
  `green-37-round-11-geometric`.
- No Lean build was run in Round 11; no canonical file was edited.

The primary swarm `smy7zdvbv` used 14 members, 240 minutes, 200 steps/member
and budget 5600: eight DeepSeek Flash, two Kimi and four GLM workers, all at
maximum reasoning. It ended with 12 scoped acceptances, two abandoned
unsubmitted directions (m12/d11 and m13/d7), no running members and no reports
waiting. The administrative `solved` state means only that submitted reports
were judged.

## Review independence

The lead wrote none of the primary member artifacts and reviewed them as a
non-author. Four attempted secondary referee/monitor launches returned default
limits and were stopped and excluded; no artifact from them is evidence.
Accordingly this is lead-led non-author mathematical review and deterministic
custody, **not** separate fresh-context model review, external peer review,
admission or release certification.

## Accepted reports and actual executions

The following counts include the preserved m3/m6/m8 lead replays from the
first part of the round and the later lead replays. Every compared mathematical
stdout was byte-identical to its submitted counterpart with empty mathematical
stderr, except the separately labelled $L=5$ `/usr/bin/time` resource log.

| Member | Accepted scope | Lead executions/replays |
|---|---|---:|
| m1/d16 | bounded-degree finite-field rank budget | 1 |
| m2/d6 | dyadic fibres, normalized tails, dispersion, MB | 1 |
| m3/d4 | m2-locus exclusion and collision rigidity | 5 |
| m4/d9 | exact collision/projection atlas | 7 |
| m5/d3 | entropy slack and literal linear rank budget | 3 |
| m6/d5 | Davis/Green–Ruzsa/SD transport and slope counts | 4 |
| m7/d8 | affine-linear exclusion and three-slope constructions | 6 |
| m8/d1 | legal posterior, same-J and all-slope checks | 7 |
| m9/d14 | posterior calculus and residual identities | 2 |
| m10/d10 | total projection defect and product exclusions | 1 |
| m11/d2 | exact pencil balance and full-$J$ incidence identity | 4 |
| m14/d13 | posterior/product algebra and finite controls | 12 |

Total: **53 lead-executed checks**. Of these, 48 are byte-for-byte comparisons
against preserved submitted outputs; four are deterministic m14 pairs-only
executions at $L=3,4,5,6$; and one is the newly written independent m14
marginal-weight countercontrol. Executing the same checker is custody/replay,
not an independent proof of its mathematical predicate; load-bearing steps
were separately reconstructed as described in the verdict ledger.

The m14 full balanced-box $L=5$ run enumerated 30,880,944 walks, replayed
byte-identically in 73.30 seconds, and had maximum resident set 13,518,044 KiB.
Its resource diagnostics are preserved separately as
`candidates/m14/verification-balanced_box_L5.time`; this file is not claimed
as empty mathematical stderr.

## Rejected, repaired and re-reviewed reports

Five initial submissions were rejected with explicit gaps and then repaired:

1. m1: open/closed fibre gap in the value-set proof.
2. m2: normalized/bit-scale mismatch in the left-tail formulas.
3. m7: eigenvalue sign and additional killed-eigenspace scope.
4. m14: unsupported asymptotic conclusions from finite values and missing
   product-corollary hypotheses.
5. m11: reversed collision inequality, incomplete Jensen equality condition,
   and a $J_s$/full-$J$ mismatch.

After resubmission, m14's p-box typo and $x_r/K_r$ weighting defect and m11's
asymptotic pencil-stability overclaim and posterior bracket were excluded
explicitly rather than silently accepted. See
[the mandatory correction notice](issues/01-lead-review-corrections/README.md)
and [the complete verdict ledger](candidates/lead-verdicts.json).

## Independent mathematical checks by the lead

The review checked, among other things:

- unique legal middle completion and genuine walk mass;
- $T_r\le T_r^{(J)}$, $T_r^2\le\mathbb E\mathcal C\le T_r$, and the Jensen
  equality conditions;
- the entropy residuals and $h=5/3$ arithmetic;
- the closed-component rank/value-set proof and eigenspace budgets;
- Shearer coverage and product-box entropy formulas;
- fixed-roster divergence of normalized total projection defect;
- exact $K_r=0$ pencil balance and the full-$J$ nested-set loss identity;
- the 62/12 and 45/10 exact integer three-slope constructions;
- m14's genuine-versus-unweighted $Z$ marginal on 11,223 exact-mass walks.

No finite computation was promoted to an asymptotic theorem. No scoped verdict
asserts the uniform cap, a full-premise adverse sequence or Green-37 closure.

## Not run / not established

- No Lean elaboration, kernel replay or statement-correspondence audit.
- No external fresh-context referee and no repository-wide test suite.
- No asymptotic computation of m14's $q,x_1,y$ limits.
- No proof of the joint cap, no exact full-premise counterexample, and no
  Davis-to-Green–Ruzsa transport giving fixed-$k$ exponents tending to $1$.
- No SnakeMath normalization, journal write, dry-run, application, admission,
  release, owner acceptance, public PR or upstream submission. Round-10
  authority remains `attempts: []`, `recorded_events: 0`.

The final machine checks are recorded in `verification/FINAL_RESULTS.json` and
`verification/LINK_CHECK.json`; `STATUS.json` is the authoritative final
roster.
