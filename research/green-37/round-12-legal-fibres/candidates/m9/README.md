# m9 / direction d16 — Round 12 return (member directory `.ultramath/smy8hzmhr/m9/`)

**Outcome.** Green 37 remains open. I obtained no uniform joint cap, no strict positive portion of
the $1/30$, no exclusion of a surviving regime on the original source, and no full-premise
adverse sequence. The return is a type-(5) reconstruction, with its limits stated in
`LIMIT_OBJECT.md` §5.

**Contents**

* `LIMIT_OBJECT.md` — the frozen objects (§0); the uniform target $U(h)$ with exact quantifiers
  and its negation as an adverse sequence with a moving slope and a fixed margin (Lemma 1.2);
  the limit profile of an adverse sequence and the closed list (C1)–(C6) it satisfies
  (Proposition 2.1); the exact slope partition of the legal $Y$-fibre (Theorem 1), the reservoir and
  spread lemmas, and the decomposition / necessary condition / sufficient obligation / adverse
  structure (Theorem 4); countermodel coverage (§4); guards and limits (§5).
* `checks.py`, `checks.out`, `checks.stdout`, `checks.stderr` (empty), exit status 0 — exact
  rational checks of the identity on the Round-11 62-line and 45-line graphs (including the
  parameters used in Round 11) and on 24 random direction-unique graphs, with the controls C1b,
  C3, C4, C5 and a hostile equity control.
* `SHA256SUMS`.

**New exact fact.** For a walk $\xi$ with $Y(\xi)=y$, the walks sharing $y$ are indexed by their
first line, and each one other than $\xi$ shares the $r$-projection of its first line with
$\xi$'s at exactly one slope $r$. Hence $\sum_{r\in\mathbb Q}(L_r(\xi)-1)=n_y-1$, with the
bin version $\le$, and per fibre $\sum_{\text{walks}}(L_r-1)=\sum_z L_r(z,y)^2-n_y$.

**What it does not give.** The per-slope loss $\mathbb E_w\log(n_{Y,J}/L_{r,J})$ is
$H(Z_r\mid Y)$ up to $o(\log M)$, so the per-slope budget is the known target in count form.
The only inequality beyond the reservoir (Theorem 4(2), corrected form) is a dichotomy that is
vacuous on admissible height ranges, because its bracket is $o(\log M)$ there.

**Revision 2 (after a rejected first submission).** The first submission's necessary condition
$\mathbb E_w\log n_{Y,J}/\log M\ge R(h)+\liminf\log|R_n|/\log M_n$ was wrong (sign of the
correction term in Lemma 3) and is withdrawn; `LIMIT_OBJECT.md` §6 records it. The exact slope
partition, Lemma 1.2, Proposition 2 and the sufficient obligation YFSE$(\eta)$ were not rejected
and are unchanged. The limit-object list is not violated by the abstract two-base law
through entropy constraints alone; it separates that law only through the all-slope premises
(C4), (C5), which are analytic here, not re-encoded.

**Replay.** `python3 checks.py` (Python 3.12, standard library only, about 2.5 s) prints the JSON
also saved in `checks.out`; a failing exact check exits with status 1.

**Not run.** Lean; other members' scripts; the Round-10 $\mathbb F_2^{18}$ law or the nonlinear
finite-field family; any asymptotic computation. No canonical, campaign, journal or other-member
file was modified.
