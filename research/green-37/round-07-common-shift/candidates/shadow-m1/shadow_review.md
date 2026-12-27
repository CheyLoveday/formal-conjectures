# Independent shadow review — Green 37 common-shift attempt

Attempt reviewed: `um-8752f45312467fcde0ca75813ad659256993c00d9cbbba1833f9896c29a86197`.

## Verdict

1. **A valid direct proof exists on Davis's actual maximizing branch.** The
   two cuts force `h=alpha`, `q=2`, `y=h`, and `x_s=x_u=x_v=1`. Their joint
   cap then gives `H(Z_r|Y)<=a_y/h+o(1)`, and exact recovery plus the dyadic
   lemma proves the requested genuine-distribution legal-walk bound. My
   independent reconstruction is in `direct_saturation_proof.md`.
2. **This is not a common-shift closure of the below-cubic problem.** No
   artifact constructs the required common `A,C,B,J` reservoir or proves
   middle-line survival on it. If the campaign is intended to include the
   independently imposed regime `1<h<alpha`, the direct argument leaves a
   fixed positive deficit and is not a proof of the stated target there.
3. **G37-S3 is proved as an exact entropy/stratification lemma.** Its loss is
   only `o(log M)`; no extra positive margin is needed in the direct proof.
   The positive reservoir margin computed by the primaries is correct but its
   common-survival premise remains unproved.
4. **No full-premise counterexample was produced.** The finite rational,
   XOR, and capped/local models are adverse controls only. On the actual
   Davis branch, a model satisfying every premise and violating the target
   would contradict the direct proof.
5. **The sign issue requires an explicit convention.** The requested plus
   sign for `d(A_t)` is correct with `P_l(a,d)=a-l d`. Pinned `strict.md`
   instead defines `P_l(a,d)=a+l d`, under which the correct sign is minus.
   In both conventions the projection increments and exact `Y,W` invariance
   are as required.

This is a non-author mathematical review only. It makes no journal,
admission, release, or acceptance-status decision.

## Issue G37-SCOPE-1 — endpoint proof versus the unqualified campaign target

The frozen statement specifies the available-height range but does not
explicitly say `h>=alpha`. All six primary direct-proof artifacts use Davis's
contradiction branch `h>=alpha`. This hypothesis is essential: with
`F(h)=h^3-4h+2`, the saturation step uses `F(h)>=0`.

At saturation the old cap is

\[
 b_r:=H(Z_r\mid Y)\le b_{\rm old}:=1+\frac1{h-1}-h+o(1).
\]

Exact algebra gives

\[
 b_{\rm old}-\frac{2h-2}{h}
 =-\frac{F(h)}{h(h-1)}=:\delta(h).
\]

At `h=alpha`, `delta=0`, and the proof closes. For `1<h<alpha`, `delta>0`;
for example `h=5/3` gives `delta=1/30`, proved reverse exponent `1/2`, and
requested exponent `8/15`. Thus the endpoint argument does not settle the
below-cubic target. It reconstructs the known second-cut closure rather than
supplying the proposed new common-shift mechanism.

**Review consequence:** accept the direct proof only with its explicit Davis
branch scope. Do not describe it as an unqualified below-cubic or Green 37
closure. If the frozen target is deliberately read only on the original
maximizing branch, it is proved; if it is meant as the round-05 below-cubic
continuation, the main premise remains open.

## Issue G37-SIGN-A/B — required correction and source-convention conflict

I derived the shift identities before opening the primary artifacts. With
`P_r(A_t)=P_r(A)` and `P_s(A_t)=P_s(B_t)=xi_0+t`, two-point interpolation gives

\[
 P_l(A_t)=P_l(A)+\frac{r-l}{r-s}t.
\]

With the campaign's implicit `P_l=a-l d` convention, this yields the requested

\[
 \boxed{d(A_t)=d(A)+\frac{t}{r-s}}.
\]

The original brief's minus sign is therefore wrong **under that convention**.
However, `strict.md` explicitly uses `P_l=a+l d`; differentiating the same
interpolation identity then gives `d(A_t)=d(A)-t/(r-s)`. Both statements
cannot be transferred to one unchanged coordinate convention.

Independently of that choice, fixed `W_r` implies

\[
 d(C_t)=d(C)-\frac{t}{lambda},\qquad
 lambda=c\frac{r-s}{r-u},
\]

and hence

\[
\begin{aligned}
P_u(A_t)+c d(C_t)
&=P_u(A)+\frac{r-u}{r-s}t+c d(C)-\frac{c}{lambda}t\\
&=Y.
\end{aligned}
\]

Also `P_s(B_t)+lambda d(C_t)=W_r` exactly. An isolated typo in `d(A_t)` does
not itself add a term to `Y`; the invariant calculation uses `P_u(A_t)` and
`d(C_t)`, not `d(A_t)`.

The final primary artifacts handle this accurately: m1/m3/m4 retain Davis's
convention and obtain minus (m4 also records the opposite formal convention),
while m5/m6 explicitly distinguish both conventions. Any synthesis must state
which convention it uses. See
`shift_audit.md` and the exact two-convention control `shift_check.py`.

## G37-S1 — outer reservoir exists; common reservoir is not constructed

Reviewed:
`.ultramath/smy0bfqy5/m1/reservoir.md` and the corresponding sections of
`m4/proof.md` and `m6/direct_entropy.md`.

The following construction is exact and correct. For
`F_{r,z}={a in G:P_r(a)=z}`, `n_z=|F_{r,z}|`, and a realized first line `A`,
set

\[
 K_\gamma^A=\{P_s(a)-P_s(A):a\in F_{r,z}\}.
\]

Projections at distinct `r,s` determine a line, so `|K_\gamma^A|=n_z`, the
zero shift occurs, and every shift is A-legal. Since the genuine first
marginal is uniform on `G`,

\[
 \mathbb E\log n_{Z_r}=\log|G|-H(Z_r)
 \ge(h-1+o(1))\log M.
\]

The stated tail bound is also correct:

\[
 \Pr(n_{Z_r}<|G|M^{-1-\delta})
 \le |P_r(G)|M^{-1-\delta}=M^{-\delta+o(1)}.
\]

Choosing `delta` slowly enough gives `n_{Z_r}=M^{h-1-o(1)}` on genuine
probability `1-o(1)`. The requested exponent leaves the positive surplus

\[
 \Delta=h-1-(1-1/h)(2h-2)=\frac{(h-1)(2-h)}h>0.
\]

**Limitation:** this is only an outer A-fibre. It does not prove that a large
same-shift subset also satisfies the required C-direction, reconstructed-B,
and J conditions. The relaxed survival criterion with fixed `eta<Delta` is
valid conditional counting, but its premise is exactly the missing theorem.
Near-saturation or popular direction shifts are not shown to supply it.

## G37-S2 — exact support reduction, but no positive survival theorem

Reviewed: `.ultramath/smy0bfqy5/m3/middle_incidence.md`.

The legal-support reduction is correct. Let
`S_y={a:Pr(A=a,Y=y)>0}`. Direction uniqueness and the two joining recoveries
show that every `a in S_y` has exactly one legal completion with `Y=y`.
Consequently, before degree stratification,

\[
 K_A\cap K_C\cap K_B=\{t:A_t\in S_y\},
\]

and adding the prescribed bin condition gives the four-way intersection.
Thus proving membership in the **legal** support `S_y` already includes
middle-line legality; testing only `A_t in G` and `D_t in d(G)` is weaker.

The finite family with arbitrarily many outer-viable shifts and no middle
survivor correctly refutes an outer-only composition lemma. I independently
reran its exact rational controls with two and eight shifts. It checks unique
directions, the genuine chain law, uniform marginals, all observations and
recovery maps, and middle nonmembership. The artifact explicitly does not
establish q-maximality, outer caps, moving-height uniformity, or an
asymptotic roster/M relation. It is therefore not a full-premise
counterexample and not a positive G37-S2 survival theorem.

## G37-S3 — exact weighted logarithmic count is valid

The primary m1, m2, m4, m5, and m6 reports all use the correct exact finite
inequalities. Conditional on `O=(Z_r,W_r)`, the projective recovery makes `O`
information-equivalent to `(Z_r,Y)`, and `(A,Y)` recovers the full legal walk.
Within a dyadic endpoint-degree stratum, genuine posterior weights are
proportional to inverse degree products and have ratio less than four. Hence,
for `L_j>0`,

\[
 \log L_j-\log4\le H(\Xi\mid O,J=j)\le\log L_j.
\]

Averaging under the genuine sampled-walk law gives

\[
 \mathbb E\log L_J-\log4
 \le H(\Xi\mid O)
 \le\mathbb E\log L_J+2\log(1+\lfloor\log_2|G|\rfloor).
\]

These errors are `o(log M)`. This is the complete degree-bin loss; it does
not require uniform output fibres, minimum fibre sizes, or degree regularity.
No positive margin is consumed by J in the direct proof.

### Round-06 executable-control qualification

I independently audited the actual round-06 control rather than relying on a
transcript claim. Its accumulation expression is not the general chain-law
formula, but in the implemented graph every meeting-degree product is exactly
`72*3=216`. After normalization its posterior is therefore exactly the
genuine chain law. Independent enumeration of all 46,656 legal walks matched
every `(Z,W,J)` atom and recomputed both advertised quantities.

The control's coverage is nevertheless narrow: it has only one bin pair
`(6,1)`, constant degrees, and within-stratum weight ratio `1`. It does not
exercise varying degree products or the factor-four estimate. The later m5
control does include 12,960 nontrivial varying-weight strata, with maximum
ratio `1.0138888888888888`, and passed independently. The exact lemma itself
is proved analytically and does not depend on either script. See
`round06_control_audit.py`.

## Full-premise and counterexample audit

Reviewed `.ultramath/smy0bfqy5/m5/report.md` and all finite-model boundaries.
The report correctly uses:

* moving q-maximality for `H(P_t(B),W)<=q+o(1)`;
* outer projection caps for all `x_t<=1+o(1)` and `H(Z_r)<=1+o(1)`;
* moving-height uniformity for the first cut at `lambda_r` and the final
  uniform-r bound;
* conditional independence given B and its averaged factorization given V;
* direction uniqueness for `C<->D` and all line recoveries;
* the recoveries `(A,Y)<->(A,B,C)`, `(X,Y)<->(X,D)`, `(Z_r,X)<->A`,
  `(B,W)<->(B,C)`, and `(Z_r,Y)<->(Z_r,W_r)`.

No conditional data-processing assertion from unconditional independence is
used. My `entropy_countercontrol.py` confirms the exact XOR obstruction
`I(Z;D)=0` but `I(Z;D|Y)=1` bit; it is only a scalar adverse control and does
not model the full premises.

The parameter exclusions are substantive rather than cosmetic. At `r=u`, the
recoveries give `w_u=2h-3+o(1)`, whereas
`(1-1/h)(2h-2)-(2h-3)=(2-h)/h>0`; the requested inequality therefore cannot
be extended to `r=u`. At `r=s`, the displayed projective coefficients are
undefined. The proof and review retain exactly `r notin F union {s,u}`.

No reviewed finite model both satisfies all full-chain asymptotic premises
and violates the target. Accordingly, none is a full-premise counterexample.
This conclusion is scoped exactly like the direct proof: the below-cubic
question remains undecided here.

## Collision budget and roster audit

The distinct-projection collision inequality is an exact upper bound: two
distinct lines agree at at most one parameter. It cannot supply the desired
lower bound on reverse fibres or a common reservoir.

Davis's original condition `log T'=o(log T)` alone does not relate roster size
to M. The m2 height artifact validly makes the additional permissible choice

\[
 \log T'=(\min\{\log T,\log M\})^{1/2},
\]

which gives `log T'=o(log T)`, `log T'=o(log M)`, and
`|R(T')|<=2T'^2+1=M^{o(1)}`. Its height bound for `lambda_r` also checks out.
As the artifact correctly warns, `M^{o(1)}` roster size does not make a union
bound over arbitrary `o(1)` probability errors valid, and it does not close
the fixed below-cubic entropy deficit. The direct endpoint proof uses fixed
finite graph-entropy witnesses and worst-parameter uniformity, not a growing
roster average.

## Primary artifacts reviewed and checks rerun

* m1 `proof.md`, `reservoir.md`, `report.md`: valid scoped endpoint proof;
  exact outer reservoir only; common survival open.
* m2 `height_roster.md`: valid height/roster and averaging controls; valid
  scoped endpoint proof.
* m3 `middle_incidence.md`: valid support reduction and outer-only adverse
  family; no positive survival or full counterexample.
* m4 `proof.md`: valid scoped endpoint and S3 proof; collision limitations
  stated correctly.
* m5 `report.md`: valid scoped endpoint/no-countermodel argument; genuine
  nontrivial finite degree control; scalar Lean checks compiled.
* m6 `direct_entropy.md`: valid scoped endpoint proof and relaxed conditional
  criterion; below-cubic reservoir explicitly open.

I copied runnable primary scripts into my own `.scratch/` before execution.
The following all exited zero on independent reruns: m1 `controls.py`; m2
`controls.py`; m3 `middle_incidence_control.py` with default and eight-shift
inputs; m4 `controls.py`; m5 `controls.py` and `Algebra.lean`; m6
`controls.py`. My four checks `shift_check.py`, `saturation_check.py`,
`entropy_countercontrol.py`, and `round06_control_audit.py` also exited zero.
Outputs and exact paths are recorded in `verification.txt`.

## Verification boundary

The pinned Davis graph-entropy theorem and extremal-sequence construction are
used as source premises, as requested. I checked their application and the
subsequent deductions, but did not independently formalize or re-prove that
source theorem. The Lean rerun checks m5's scalar/affine identities, not the
universal asymptotic argument. No repository-wide test suite was run, and no
files outside this member directory were edited.
