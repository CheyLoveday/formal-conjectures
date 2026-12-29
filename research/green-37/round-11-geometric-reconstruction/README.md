# Green 37 — Round 11: geometric reconstruction

## Outcome

**Green 37 remains open.** Round 11 found no uniform joint-cap proof and no
exact full-premise counterexample. The primary swarm ended with **12 scoped
acceptances** and **two abandoned unsubmitted directions**. The canonical
Lean file is unchanged and `Green37.green_37_lower_bound` still contains
`sorry`.

The accepted work gives exact legal-posterior and entropy identities, sharper
geometric exclusions, and a smaller set of obligations. It does not supply the
missing $1/30$ at $h=5/3$ or the required Davis-to-Green–Ruzsa transport.

## Main results

- **Legal posterior and dyadic budget (m2, m8, m9, m14).** Exact middle-line
  reconstruction gives the weighted transversal formula and
  $T_r\le T_r^{(J)}$. The target is equivalent to
  $\mathbb E\log L_{O_r,J}\ge R(h)\log M+o(\log M)$; max-atom and collision
  bounds are strictly stronger.
- **Exact independence rigidity (m11).** $K_r=0$ is equivalent to pencil
  balance through $\ker\mathcal N_r$, and the full-$J$ legal loss has an exact
  three-part incidence decomposition. Asymptotic $K_r\to0$ stability and the
  popular-sumset heuristic are not accepted.
- **Algebraic exclusions (m1, m3, m7).** Bounded-degree finite-field algebraic
  families cannot meet unbounded-roster extremality at $h>1$; affine-linear
  diagonalizable parameterizations cap three-slope height at $3/2$; and no
  rational growing-height extremal sequence at $h>1$ lies inside the m2 locus.
- **Global product obstruction (m10, m14).** P1 at $h>1$ forces divergent
  normalized total projection defect, excluding bounded-defect and bounded-
  factor full products. Bounded-exceptional products obey a separate exact
  height inequality.
- **Exact rational three-slope controls (m7).** A 62-line graph has three
  projections of size 12, exponent $1.660881057804\ldots$, but fails outside
  caps. This is below $5/3$ and is not a Green-37 counterexample.
- **Transport boundary (m6).** Green 37 needs $\beta_j\downarrow1$ with
  growing rosters; $SD(R,\beta)$ implies $\beta\ge|R|/(|R|-1)$, so
  $\beta<3/2$ requires at least four slopes.

## Read next

- [Mathematical frontier](FRONTIER.md)
- [Accepted theorem ledger](THEOREMS.md)
- [Geometric reconstruction](GEOMETRY.md)
- [Exact entropy and slope budgets](BUDGET.md)
- [Countermodels and their failed premises](COUNTERMODELS.md)
- [Review and verification record](REVIEW.md)
- [Next-round entry conditions](NEXT_ROUND.md)
- [Final status](STATUS.json)

For the evidence layer, see
[the candidate manifest](candidates/manifest.json),
[the lead verdicts](candidates/lead-verdicts.json), and
[the mandatory correction notice](issues/01-lead-review-corrections/README.md).

No Lean build, SnakeMath journal write, normalization, dry-run, application,
admission, release, owner acceptance, public PR or upstream submission
occurred. Review and custody were lead-led and non-author, not a separate
fresh-context referee architecture.
