# Green 37 — Round 12: legal fibres and geometric obstructions

## Outcome

**Green 37 remains open.** Round 12 found no uniform joint-cap proof, no positive uniform
portion of the missing $1/30$ at $h=5/3$, and no exact full-premise counterexample.
The canonical Lean file is unchanged and `Green37.green_37_lower_bound` still contains
`sorry`.

Swarm `smy8hzmhr` finished with **14 scoped acceptances** and **two abandoned unsubmitted
directions** (m8/d11 and m12/d4). One acceptance (m16) is deterministic custody only.
The host's `solved` state means that all submitted reports were judged; it is not a
mathematical solution or admission.

The local target remains
$$H(Z_r,W_r)/\log M\le h+\frac{2h-2}{h}+o(1),$$
on the original direction-unique rational graph and genuine sampled three-line chain,
with all $\mathrm{Sat}(h)$, moving-height, outer-cap and fresh-global-$q$ premises.
Equivalently,
$$\mathbb E\log L_{O_r,J}\ge R(h)\log M+o(\log M),
\qquad R(h)=\frac{2(h-1)^2}{h}.$$
At $h=5/3$, the old and required joint caps are $5/2$ and $37/15$, the old and required
reverse exponents are $1/2$ and $8/15$, and the combined missing slack is $1/30$.

## Principal advances

- **Dual-pencil incidence capacity (m6):** $mN\le512M^2$ for $m\ge2$ capped slopes and
  $N=|G|\ge2M$, giving roster and height exponents $2-h$ and $1-h/2$ before chain premises.
- **Degree concentration (m1):** saturation excludes fixed-power degree-dispersed adverse
  regimes and localizes the counting target to central degree windows. The stronger
  minimum-bin target is shown unnecessary.
- **Quantitative near-kernel stability (m2):** an exact singular-value/chi-square bound
  proves the cap in the covered spectral regime and isolates the complementary small-defect
  alternative.
- **Algebraic and finite-roster boundaries (m4, m5, m7, m14):** new degree exclusions,
  explicit three-slope records, constructive SD upper certificates and a four-slope lower
  obstruction sharpen the geometry, but give no $\beta<5/3$ certificate.
- **Exact legal-fibre structure (m3, m9, m11, m13):** arbitrary middle-degree profiles,
  diagonal-fibre reconstruction, the $Y$-fibre slope partition and the modification calculus
  clarify what any proof must count. The m11 deletion asymptotics and pinned classification
  are expressly not accepted.
- **Independent countercontrols (m15):** $K_r\to0$ with positive normalized information gap
  does not by itself force pencil singularity; the max-atom degree product uses the minimum.

None of these results supplies the required uniform legal-middle count. Davis and
Green–Ruzsa transport and fixed-$k$ lower exponents tending to $1$ remain separate even
after a future local cap.

## Read next

- [Mathematical frontier](FRONTIER.md)
- [Accepted theorem ledger](THEOREMS.md)
- [Geometric reconstruction](GEOMETRY.md)
- [Exact entropy and slope budgets](BUDGET.md)
- [Countermodels and failed premises](COUNTERMODELS.md)
- [Review and verification record](REVIEW.md)
- [Next-round entry conditions](NEXT_ROUND.md)
- [Final status](STATUS.json)

Evidence: [candidate manifest](candidates/manifest.json),
[lead verdicts](candidates/lead-verdicts.json),
[actual roster](roster-v2.json), and the mandatory correction notices in
[`issues/`](issues/). The m11 scope is incomplete without
[its correction notice](issues/06-m11-modification/README.md).

No Lean build, canonical edit, SnakeMath journal write, normalization, dry-run, application,
admission, release, owner acceptance, public PR or upstream submission occurred. Review was
lead-led and non-author, with an independent in-swarm shadow for selected results, not
external peer review or a separate fresh-context referee architecture.
