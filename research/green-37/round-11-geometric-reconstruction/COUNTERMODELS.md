# Round 11 — countermodels and adverse controls

**None of these is a full-premise Green-37 counterexample.** Each entry lists
its exact or deterministic content and the premise that fails.

## Nonlinear finite-field family

For odd $p$, the Round-10 family has $|G|=p^5$, $M=p^3$ and
$$|P_0|=|P_1|=p^3,\qquad |P_2|=p^4,\qquad |P_t|=p^5\quad(t\notin\{0,1,2\}).$$
Thus the exponents are $1,1,4/3,5/3$. Its $p=3$ genuine chain has three legal
walks per output and $q=53/27$. It fails outer extremality at $2$ and every
other non-base slope. See `candidates/m8/RESULTS.md` Section 4 and
`candidates/m1/artifacts/THEOREM.md` for the forced rank budget.

## m2-locus rational lift exclusion and balanced box

Every $P_t$ with $t\notin\{0,1,2\}$ is injective on the full rational m2
locus, so an unbounded-height outer-extremal sequence at $h>1$ cannot live
there. The balanced box has
$$|G|=(L^2+1)(L+1)^4,\quad |P_0|=(L^2+1)(L+1)^2,$$
$$|P_1|=(L+1)^2(2L^2+1),\quad |P_2|=(L+1)^4,$$
hence $h_{\rm eff}\to3/2$, but every fourth slope is injective.
The separate $p$-box has $|P_1|=p^2(p^2-p+1)$, giving $63$ at $p=3$ and $525$
at $p=5$. A contradictory $p^2+p-1$ sentence in the revised m14 source is a
lead-excluded typo; see `REVIEW.md` when it is finalized.

Deterministic balanced-box values at $L=3,4,5$ include
$q=1.7164,1.7304,1.7443$ and $y=1.5010,1.4831,1.4797$; pairs-only $L=6$ gives
$q=1.7536$. All limits are undetermined. These are numerical controls, not a
proof or refutation of $\mathrm{Sat}(3/2)$.

## Exact rational three-slope constructions

The M12 construction has $|G|=62$ and
$|P_0|=|P_1|=|P_2|=12$, after removing the unique zero-direction witness.
Therefore
$$|G|^2/(|P_0||P_1||P_2|)=961/432>1,\qquad
\log|G|/\log12=1.660881057804\ldots.$$
The smaller M10 construction has $45$ lines and three projections of size
$10$, exponent $1.653212513775\ldots$. Cartesian powers preserve the
three-slope exponents. Outside sizes for M12 at $3,-1,1/2,2/3$ are
$61,61,58,59$, so the full roster fails. See
`candidates/m7/THREE_SLOPE_COUNTEREXAMPLE.md` and the exact certificates.

## Rational product-box boundary and preserved finite failure

The box $P=\operatorname{diag}(0,-1,-2)$, $S=[L]^3$ has three special
projections of size $L^2$ and all other projections of size $L^3$. Its
asymptotic $h=3/2$ boundary cap has margin $1/6$. At $L=3$, however,
$$H(Z,W)/\log M=2.193126721429>13/6,\qquad w=0.306873278571<1/3.$$
This finite failure is preserved; the theorem uses $L>8$ and the asymptotic
entropy of a sum of two uniforms. Generic outer caps fail.

## Genuine-chain countercontrols

- Round-07 outer-only shifts: $A_t,C_t$ remain in $G$ with fixed $Z,Y,W$, but
  every reconstructed middle $B_t$ lies outside $G$. Legal middle completion
  is nonredundant (`candidates/m8/round07_shift_check.py`).
- Same-dyadic weights: m9's six-line graph has posterior $(3/5,2/5)$ in one
  $(O,J)$ fibre, so dyadic strata are only factor-$4$ uniform
  (`candidates/m9/POSTERIOR_CALCULUS.md`).
- Same-$J$ polarity: m8's seven-line example has
  $T=23/28$, $T^{(J)}=6/7$ and $\mathbb E\mathcal C=17/21$; hence
  $T<T^{(J)}$ and $\mathbb E\mathcal C<T$.
- Exact matched pencils: m11's equal-$s$-pencil family makes every $P_r$
  fibre a transversal and gives $Z_r\perp W_r$ with a singular pencil matrix.
  Legality alone therefore does not force $K_r>0$; this says nothing about
  asymptotic $K_r\to0$ stability (`candidates/m11/matched_scaling.out`).
- Boundary scopes: m4's W3/W5 models give $r=u$ collisions with repeated $D$
  and an $r=s$ counterexample to $T_s\ge2^{-H(U\mid O_s)}$
  (`candidates/m4/COUNTERMODELS.md`).
- Strictness of sufficient bounds: m2's Q=105, $r=4$ chain has certified
  $w_r/\log M>R(h)$ while $T_r>M^{-R(h)}$ and
  $\mathbb E\mathcal C>M^{-R(h)}$. Cartesian powers make dispersion
  arbitrarily large, but the roster remains finite and unsaturated
  (`candidates/m2/artifacts/CONTROLS.md`).
- m14 engine weighting: the independent $p=3$ check gives genuine
  $H(Z)=4.394449154672\ldots$ but unweighted-walk-count
  $H(Z)=4.390013971456\ldots$. Thus m14's $x_r/K_r$ diagnostic is excluded;
  the mass-weighted posterior identities replay correctly
  (`candidates/m14/verification-marginal-weight-control.out`).

## Abstract old-cap law

The Round-10 $\mathbb F_2^{18}$ two-base law realizes the old profile and all
represented information identities, with the corrected conditional value $2$
bits rather than $5$. It lacks rational direction-unique geometry, moving
heights and fresh global $q$-maximality. m14's one-dimensional side-information
exhaustion and seeded random-subspace tests are bounded negative audits, not a
universal non-Shannon theorem.
