# Source-first formal audit of Davis's finite algebra and interpolation

## Verdict and scope

**Bounded partial verification; no gap found in the checked steps.** I read the
pinned 23,669-byte `sources/strict.md` directly (SHA-256
`b377f4fc27d2a375cc39a17a09a5847b213f19841fd6cd4392dd1d93761a3f0c`)
and did **not** read the previous
`REPORT.md`, `AUDIT.md`, the quantitative `gap.md`, or the author's
`gap_check.py`. The numerical `10^-24000` claim plays no role here.

The checked chain is:

1. the two displayed field identities and their recovery hypotheses;
2. the exact rearrangements (4)--(5) and the saturation at `strict.md:125`;
3. the algebraic assertions in (6)--(7), including the otherwise compressed
   proof of `x_s=1`;
4. six-point interpolation, recovery of all five lines using direction
   uniqueness, and the exact finite cardinality injection;
5. the cubic endpoint contradiction.

This is **not** a verification of the qualitative theorem. In particular, it
does not establish the entropy inequalities before limits, the moving-parameter
quantifiers, the dense-relation/BSG/Petridis chain, the conditional lifting, or
sixfold persistence. Those are listed as external inputs below, not treated as
passing by default.

Artifacts:

- `DavisCuts.lean`: real-algebra formalization.
- `DavisInterpolation.lean`: field recovery, polynomial interpolation and
  finite counting.
- `exact_controls.py`: independent sparse-polynomial and rational-arithmetic
  controls, written without consulting or executing author code.
- `cuts_axioms.out`, `interpolation_axioms.out`, `exact_controls.out`: captured
  successful outputs.

Toolchain actually used: **Lean 4.35.0**. The repository pin is **4.33.1**; no
claim is made that these files compile unchanged under the pin. The configured
`LEAN_PATH` was used. There are no `sorry` declarations. Every printed theorem
axiom list contains only `propext`, `Classical.choice`, and `Quot.sound` (no
`sorryAx`).

## Checked claims (R IDs)

### R1 — First-cut recovery and coordinate identity

**Source:** `strict.md:72--90`.

For lines `B=(a_B,d_B)`, `C=(a_C,d_C)`, the source identity is checked over an
arbitrary field. The necessary relation `P_v(B)=P_v(C)` and nonvanishing
`t-s`, `t-v` are explicit. Given `B` and `Z=P_s(B)+λd(C)`, the recovery of
`d(C)` uses `λ≠0`; recovery of `a(C)` then uses the chain relation at `v`.
The shifted parameter is proved unequal to `v` when `λ≠0`, `t≠v`.

**Evidence:** `DavisInterpolation.first_cut_recover_C`,
`first_cut_coordinate_identity`, `shifted_parameter_ne`, and
`line_ext_of_proj_eq`.

The limiting inequality
`2h-1-z ≤ h(q-z)` is equivalent, for `h>1`, to
`z ≤ (hq-2h+1)/(h-1)`. **Evidence:** `Davis.le_z0_of_first_cut`.

### R2 — Second-cut recovery and substitution giving (5)

**Source:** `strict.md:92--123`.

The second displayed identity is checked with the necessary relation
`P_s(A)=P_s(B)` and with `r-s,r-u` nonzero. The full recovery is also explicit:
nonzero `c` recovers `d(C)` from `A,Y`; direction uniqueness recovers `C`; the
projections at distinct `s,v` then recover `B`. The raw limiting second cut
rearranges to
`y ≤ h z_0/(h-1)-2`; substituting `z_0=(hq-2h+1)/(h-1)` gives exactly
the printed upper bound in (5). The lower bound `h-(2-q) ≤ y` follows from
`h+q-x_u-x_v ≤ y` and `x_u,x_v≤1`.

**Evidence:** `DavisInterpolation.second_cut_recovery_on_graph`,
`second_cut_coordinate_identity`; `Davis.second_cut_raw`,
`le_cutUpper_of_second_cut`, and the `hylo` derivation inside `saturation`.

An exact residual independently exposes the saturation mechanism. With
`ρ=2-q`, upper-minus-lower in (5) is

```math
\frac{-(h^3-4h+2)+(1-2h)\rho}{(h-1)^2}.
```

This identity is proved both inside the Lean saturation argument and by the
independent sparse polynomial checker.

### R3 — Saturation `h=α`, `q=2`, `y=h`

**Source:** `strict.md:125`.

Assume `α>1`, `cubic(α)=0`, `h≥α`, `q≤2`, and the exact limiting lower and
upper inequalities from R2. First, `cubic(h)≥0`: indeed

```math
p(h)=(h-\alpha)(h^2+\alpha h+\alpha^2-4),
```

and the second factor is positive. On the other hand, the residual and
`ρ≥0` give `cubic(h)≤(1-2h)ρ≤0`. Thus both sides vanish; positivity of the
quadratic factor yields `h=α`, and `1-2h≠0` yields `ρ=0`. Substitution gives
`y=h`.

**Evidence:** `Davis.cubic_nonneg_of_ge_root`, `saturation`. This uses no
floating-point approximation and does not silently assume `q=2`.

### R4 — The claims `x_u=x_v=x_s=1`

**Source:** `strict.md:125`.

After limits, `q=2` and joint entropy at most the sum of the two marginals give
`2≤x_u+x_v`; with both marginals at most one, this forces `x_u=x_v=1`.

The source's compressed assertion that `x_s=1` follows by equality in the last
application of (2) can be made explicit. At saturation,
`z_0=1/(h-1)`, `y=h`, and

```math
h(1+z_0-h)=h\,b=a=2h-2.
```

But the exact chain-rule expression is
`H(A|Y)=3h-x_s-x_v-y=2h-x_s-1`. The upper bound therefore gives `x_s≥1`;
the graph projection bound gives `x_s≤1`.

**Evidence:** `Davis.projections_eq_one_of_joint_two`, `z0_at_q_two`,
`last_cut_upper_at_endpoint`, `xs_eq_one_at_endpoint`. Thus this step does not
require an unexamined generic entropy equality case.

### R5 — Algebraic content of (6)--(7)

**Source:** `strict.md:127--157`.

At `q=2`, `z_0=1/(h-1)`. Consequently the final conditional joint-entropy
bound is exactly `H(P_r(A)|Y)≤b`, where
`b=1+1/(h-1)-h`. The exact identity

```math
b-\frac{2h-2}{h}=-\frac{h^3-4h+2}{h(h-1)}
```

shows that `b=a/h` is equivalent to the cubic at the endpoint. On `1<h<2`,
the formal sign lemma gives `0<a<h`, `0<b<1`, and `a=bh`. Every root above one
is also above `3/2`, so at `α` one has `a-1>0`.

**Evidence:** `Davis.fiberExponent_eq_div_of_cubic`,
`fiberExponent_sub_div`, `lifting_exponent_bounds`,
`conditional_fiber_le_endpoint`, `root_gt_three_halves`.

Not formalized here: the probabilistic derivation of (6), independence given
`P_v(B)`, or the uniform-height assertion following (7).

### R6 — Six evaluations determine the polynomial

**Source:** `strict.md:277--292`.

The file defines

```math
\operatorname{graphPoly}(g)=\sum_{j=0}^{4}
 (C(a_j)X^j+C(d_j)X^{j+1}),
```

proves its evaluation is the source's `∑ t^j(a_j+t d_j)`, and proves
`natDegree≤5`. Six distinct evaluations therefore determine the polynomial via
Mathlib's domain theorem `eq_of_natDegree_lt_card_of_eval_eq`.

**Evidence:** `DavisInterpolation.eval_graphPoly`,
`natDegree_graphPoly_le`, `graphPoly_eq_of_six_eval`.

### R7 — Recovery of all five lines and exact finite counting

**Source:** `strict.md:292--296`.

Coefficient five gives `d_4`. Direction uniqueness on `G` recovers the entire
line `g_4`; its two polynomial terms are cancelled. Repeating at coefficients
4,3,2,1 recovers `g_3,g_2,g_1,g_0`. The formal proof performs all five stages,
not just the first. Hence six evaluations are injective on `G^5`.

If every evaluation at `t_i` lies in a finite set `S_i`, this gives the exact
finite inequality

```math
|G|^5\le \prod_{i=1}^{6}|S_i|.
```

**Evidence:** `DavisInterpolation.graphPoly_injective_of_unique_directions`,
`evaluation_injective_on_graph`, `card_graph_fifth_le_eval_product`.

### R8 — Final cubic contradiction

**Source:** `strict.md:294--298`.

The source arithmetic `6a=12h-12` is correct, so `5h≤6a` is `7h≥12`. Independently,
`p(12/7)=62/343>0`; factoring `p(α)-p(12/7)` rules out `α≥12/7`. Therefore the
saturated endpoint and the interpolation inequality are incompatible.

**Evidence:** `Davis.root_lt_twelve_sevenths`,
`interpolation_contradiction`, and the combined conditional theorem
`no_endpoint_under_finite_premises`.

The independent rational control gives
`α=1.6751308705666460708896217...`,
`a=1.350261741133292141779...`,
`b=0.806063433525369551743...`, and certifies

```math
0.274083906033477503772647 < 12-7\alpha
 <0.274083906033477503772649.
```

Thus `6a-5h=7α-12` is strictly negative by a wide margin. This is not evidence
for the separate `10^-24000` claim.

## External inputs and unverified load-bearing steps (E IDs)

These are explicit premises or unaudited dependencies, not lemmas established
by this work.

- **E1 (root and range).** The source supplies the largest real root `α` and its
  decimal; the formal saturation takes `1<α` and `cubic(α)=0` as premises. The
  independent exact control certifies the largest-root interval using the sign
  change and monotonicity for `x≥3/2`.
- **E2 (conditional entropy transport).** Equation (2), including rational
  types, continuity, witness translates and all forbidden-parameter avoidance,
  is not formalized. The limiting first-cut inequality is an explicit input to
  `le_z0_of_first_cut`.
- **E3 (moving extrema and uniformity).** Existence of extremal sequences with
  uniform errors, existence/attainment of the moving `q` supremum, the chain
  entropies, and the `o(1)` limit interchanges are not formalized.
- **E4 (second-cut entropy input).** The joint bound
  `H(Y,P_r(A))≤1+z_0+o(1)`, the last application of (2), and the limiting
  inequality `3h-2-y≤h(1+z_0-y)` are explicit premises. Likewise
  `h+q-x_u-x_v≤y`, `x_u,x_v≤1`, and the exact `H(A|Y)` expression are external
  entropy facts.
- **E5 (chain relations).** The field proofs assume `P_s(A)=P_s(B)`,
  `P_v(B)=P_v(C)`, nonzero coefficients and the stated denominator conditions.
  These are available in the source construction but must be preserved by every
  parameter restriction.
- **E6 (dense relation and ordinary sumsets).** Section 3's dense relation,
  popular shifts, four-walk BSG argument (8), translation bound (9), Petridis
  step and prescribed-parameter structure (10) are outside this local audit.
  In particular, original versus restricted direction sets and uniform `o(1)`
  claims are not certified here.
- **E7 (conditional lifting).** Typical-fiber construction (12), inner-scale
  extremality, the full outer-fiber lift (11), and persistence of height and
  exception bounds under powers/restrictions are external. The formal identity
  `a=bh` checks only the scale arithmetic, not those assertions.
- **E8 (six repetitions).** Obtaining six distinct parameters with the six
  sumset bounds on one final graph is an external premise. The formal counting
  theorem starts after those sets and their evaluation containment are given.
- **E9 (asymptotic counting).** The formal theorem proves `|G|^5≤∏|S_i|`.
  Deriving `5h≤6a` additionally uses `|G|=M^{h+o(1)}`, all six
  `|S_i|≤M^{a+o(1)}`, and division of logarithmic limits by `log M`; that limit
  inference is not formalized.
- **E10 (global quantifiers).** Existence of the finite parameter set and beta,
  removal of fixed multiplicative constants, the reduction to integer
  dimension one, and transport to `m(N,k)` are outside this audit.

## Issues (I IDs), severity, and evidence

- **I1 — Full-chain certification blocked; severity: unresolved scope, not a
  source defect.** E2--E10 remain unverified by this direction. No claim of a
  complete independent proof is made. Evidence: the formal theorem statements
  themselves expose these premises.
- **I2 — Compressed `x_s` justification; severity: resolved expository issue.**
  At `strict.md:125`, “equality in the last application of (2)” is not a
  standalone justification until the exact `H(A|Y)` expression is used. R4
  supplies the missing elementary derivation, so this is not a remaining gap.
- **I3 — Recovery relations must not be dropped; severity: resolved local
  hazard.** The raw displayed coordinate identities are false for arbitrary
  unrelated triples of lines. R1/R2 include the chain relations already
  furnished by the source construction, so no counterexample to the actual
  claims results.
- **I4 — Development control failure; severity: no source impact.** An initial
  assertion in my checker incorrectly required the printed truncation
  `1.675130870566` to lie inside the final exact root bracket. It lies below
  the bracket, as a truncation should. The control was corrected to the
  one-sided interval `printed_prefix<α<printed_prefix+10^-12`; all final
  controls pass. Early Lean failures (`cuts.out`) were tactic/sign errors in
  the formalization and were replaced by the successful logged runs; none
  yielded a mathematical counterexample.

## Reproduction

From this member directory:

```bash
lean DavisCuts.lean
lean DavisInterpolation.lean
python3 exact_controls.py
```

Expected result: exit status zero for all three; Lean prints axiom lists without
`sorryAx`, and the Python control prints `Exact polynomial controls: PASS` and
`6a-5h = 7alpha-12 < 0: PASS`.
