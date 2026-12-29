# m4/d9 residual and handover — independent collision/projection oracle

Member: m4 (`deepseek/deepseek-v4.1-flash`), swarm `smy7zdvbv`, direction d9.
Role: Flash 4, independent collision/projection oracle (G2 support).

## Outcome against the five bankable classes

* **(1) uniform cap proof:** not proved.
* **(2) strict positive uniform geometric inequality on the exact source /
  covered regime:** not proved (no new asymptotic inequality).
* **(3) rigorous exclusion of a surviving adverse regime:** not proved here;
  the only new boundary statement is the sharp scope failure at $\rho=s$
  (below), which is a scope correction, not an adverse-range exclusion.
* **(4) exact full-premise adverse construction:** not constructed.
* **(5) sharp reconstruction / nonredundant obligation:** partial.  The exact
  finite-chain algebra (Theorems A–C in `THEOREMS.md`), the corrected
  identity atlas (`IDENTITIES.md`), minimal exact countermodels
  (`COUNTERMODELS.md`), and the exact oracle/replay suite (`CHECKS.md`) give
  a checked reduction of the collision/projection part: the remaining
  obligation is a genuinely geometric/chord-incidence bound on the
  direction-intercept graph $(\mathcal D,A)$, not another entropy identity.
  This is a bounded verification/obstruction artifact, not a proof of the
  cap and not an adverse sequence.

## What is established exactly (all replayed, empty stderr)

1. **Theorem A (recovery/entropy atlas)** on every finite direction-unique
   graph and genuine sampled chain: all recoveries including
   $(W,Y)\mapsto Z$, $(S,Y)\mapsto T$, two-slope $(O_r,O_t)\mapsto$ walk;
   all conditional independences $A\perp D\mid U$, $A\perp D\mid V$,
   $Z_\rho\perp W_\rho\mid U$; and the exact unnormalized identities
   (A1)–(A4), in particular
   $$I(Z_\rho;U\mid W_\rho)=H(Z_\rho)+H(U)-H(A)-K_\rho
     =H(Z_\rho,W_\rho)-H(W_\rho)-H(A)+H(U).$$
   Under $\mathrm{Sat}(h)$ ($H(U)/\log M=1+o(1)$) this is the corrected
   normalized formula $x+1-h-K$, **not** $H(Z,W)-h$.
2. **Theorem B (chord-collision atlas)** with the mandatory guards:
   exact collision equations $\Delta U=(s-\rho)\Delta d(A)$,
   $\Delta D=(\rho-u)\Delta d(A)/c$, $\Delta X=(u-\rho)\Delta d(A)$;
   the sharp qualifier $\Delta D\ne0\iff\rho\ne u$ (at $\rho=u$ every
   off-diagonal collision has $D=D'$, at $\rho\ne u$ every one has
   $D\ne D'$; at $\rho=s$ every one has $U=U'$); two-slope disjointness of
   off-diagonal collisions; the scalar chord determinant
   $A(\alpha)-A(\alpha')=-\rho(\alpha-\alpha')$; fibre affine law
   $D=\eta\,d(A)+\beta_o$; and the round-10 m6 posterior formula
   $q_o(u)=\mathbf 1_{A_{u,z}\in G}\,\mu_u(d_u)$.
3. **Sharp scope boundary:** at $\rho=s$, $O_s=(U,Y)$ contains $U$, so
   $H(U\mid O_s)=0$ and the round-10 m1 inequality
   $T_s\ge2^{-H(U\mid O_s)}$ and identity $H(\Xi\mid O_s)=H(U\mid O_s)$
   fail (exact W5: $T_s=19/20<1$, $H(\Xi\mid O_s)=1/10>0$).  At $\rho=u$
   and all nonbase slopes they hold on all controls.  The stated scope
   $\rho\notin\{s,u\}$ is therefore sharp.
4. **Refuted identities with exact differences and minimal models:**
   * $I(Z;U\mid W)$ vs $H(Z,W)-h$: difference exactly $H(U)-H(W_r)$
     (W5: $0.4$ bits; G3: $7.199331947$ bits; W3c: $\log_2 3$ bits).
   * f10 forms $K_r=I(Z_r;Y)$, $J_r+K_r=I(A;Y)$: differences exactly
     $H(Y)-H(W_r)$ (W5 $-0.037744$ bits; G2 $0.517508$; G3 $4.655765$).
   * wrong shift sign, wrong collision polarity, output-only posterior
     retention, posterior formula, and same-$J$ weights.
5. **Independent oracle checks of other lanes' claimed lemmas** (exact on
   controls): m3 f7 fibre affine law/four linear relations/denominator
   divisibility ($q_r\mid\Delta$, $q_\eta\mid\Delta$,
   $|p_\eta|\mid(D-D')$) on scaled-W3a integer graphs with rational output
   slopes $5/2,7/3$; m9 f9 identities
   $H(Z,W)=H(Z)+H(D\mid U)+I(U;W\mid Z)$ and $J+K=H(W)-H(D\mid U)$;
   m8 f1/f8 chain $T^2\le\mathbb E[\mathcal C]\le T\le T^{(J)}$ and
   $T_\rho\ge2^{-H(U\mid O_\rho)}$ (for $\rho\notin\{s,u\}$); round-10 m1
   Theorem 1 at $\delta=1/10$ on every output fiber.
6. **Controls with exact legal-walk mass / same-$J$ / polarity:** W5, G2,
   G3 (216 lines, 46,656 walks), W3a/b/c.  G3 exact values: $T_1=13/18$,
   $T_{-2}=8/9$, $K_1=0$, $I(Z_1;U\mid W_1)=0$; scalar embedding
   $L=-97x+y$ preserving the whole entropy profile.

## First missing implication (unchanged, in chord form)

On the direction-intercept graph $(\mathcal D,A)$ with outer projection
caps on the growing-height roster and fresh global $q$-maximality: exclude
(or realize) the round-10 reservoir — a genuine-output set of mass at least
$1/31-o(1)$ whose $O_r$ fibers have posterior collision at least
$M^{-31/60+o(1)}$ and hence contain the exact chord-$r$ pairs of Theorem B
with $\gamma-\gamma'=\frac{r-u}{c}(\alpha-\alpha')$.  All scalar entropy
identities and caps cannot do this: the round-10 $\mathbb F_2^{18}$ two-base
law realizes the interface with $H(Z,W)/\log M=5/2$ (and the corrected
value $I(Z;U\mid W)=2$ bits, not $5$).  No asymptotically uniform bound on
the direction graph is proved here.

## Files

* `oracle.py`, `checks.py`, `incidence.py` — exact engine and checks.
* `run_checks.py`, `run_incidence.py`, `run_samej.py`,
  `verify_artifacts.py`, `verify_board_lemmas.py`, `witness_details.py`,
  `minimal_search.py`, `run_all.sh`.
* `THEOREMS.md`, `IDENTITIES.md`, `COUNTERMODELS.md`, `CHECKS.md`,
  `RESIDUAL.md`, `SHA256SUMS.txt`, `run_all.log`, `*.out/*.err`.
* Source reading: round-11 `brief.md` / `campaign/*` / `GOVERNANCE.md`;
  round-10 `README.md`, `STATUS.json`, `issues/02-shadow-review-corrections/README.md`,
  `issues/01-f10-entropy-identity/README.md`; primary candidate residuals
  m1/m2/m3/m4/m5/m6/m10 and Davis `strict.md` §1–2.
* No edits outside `.ultramath/smy7zdvbv/m4/`; no Lean, journal, admission,
  release or public action.
