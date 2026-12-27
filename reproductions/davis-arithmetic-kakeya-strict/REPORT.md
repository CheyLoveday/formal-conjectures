# Reproduction report — *A strict improvement in the finite-slope sum-difference problem*

**Exact version:** Cinna Davis, revision `77db719ac21bf1eb4dfcf9634c3c79864dc99934`, obtained 2026-12-23; see `source/SOURCE.md`.

**Status:** at least **20 results inventoried**, **0 fully formalized as stated in Lean** (**13 local Lean theorems proved**); **0 refuted**, **0 proved only in modified form**; issues: **0 fatal**, **0 major**, **2 minor confirmed in the source/supplement** (**2 repaired mathematically**), **0 suspected source issues**; reproduction: **4 of 4 coordinator-selected item groups agree**. Paper-audit coverage: **R1–R18 and R20 accepted**, **R19 not audited**. Lean coverage is local and does not certify any whole inventoried result.

**Referee outcome:** the complete qualitative dependency chain R1–R17 passed independent, source-first model review. The quantitative chain R20 also passed after the minor iteration-index repair I3. This is not human peer review, not a full Lean formalization, and not a project acceptance/status change. Green 37 remains open.

## 1. Paper and scope

The primary source claims a finite rational parameter certificate with $\beta<\alpha$, $\alpha^3-4\alpha+2=0$, $\alpha=1.675130870566646\ldots$. The supplement claims the explicit $\beta=\alpha-10^{-24000}$. This report covers:

- the qualitative theorem and its full Sections 1–5 dependency chain;
- the graph-to-entropy/AP transport and the long-progression consequence R18;
- the quantitative supplement R20;
- finite Lean reproduction of the cut algebra, saturation, recovery identities, interpolation and exact finite counting;
- attempts to extend the same mechanism below the cubic.

It does **not** cover Hu's transfer theorem or the self-powers application R19. It does not claim an effective slope set, an effective $K(R)$, or certificates tending to $1$.

## 2. Main results and proof strategy

R1's strategy is now independently reconstructed as follows:

1. **Extremal sequences and cuts (R2–R10).** Constant-one graph inequalities and joint types give conditional entropy bounds. Moving maximizing triples and two cuts force saturation under $h\ge\alpha$: $h=\alpha$, $q=2$, and the required marginal entropies equal one.
2. **Ordinary sumsets (R11–R14).** Dense relations, popular shifts, a four-walk BSG count, translation bounds and Petridis growth produce a small five-term projection sum at every prescribed small parameter.
3. **Conditional lifting (R15–R16).** Typical conditional fibers become extremal at the inner scale. Applying R14 and lifting all outer fibers preserves the improved projection-sum bound and outer extremality.
4. **Interpolation (R17).** Six repetitions and six distinct evaluations recover a degree-five polynomial and all five lines by direction uniqueness. The exact injection gives $|G|^5\le\prod_i|S_i|$, then $5h\le12h-12$, contradicting $\alpha<12/7$.
5. **Transport (R18 and the interface audit).** Joint types remove fixed constants in the entropy limit. The parameter AP construction gives $m(N,k)\ge N^{1/\beta}$ for every $N\ge1$ and fixed $k\ge K(R)$.
6. **Quantitative gap (R20).** Explicit loss budgets amplify one lift by at most $10^{3920}$. Six lifts and a positive final interpolation margin yield $h<\alpha-10^{-24000}$, subject to repair I3.

Independent audit files are under `audit/`:

- R1–R13, Sections 1–2: `audit/m1-sections12/referee.md`.
- Global definitions and quantifiers: `audit/m2-global/independent-global-audit.md`.
- Section 3: `audit/m4-section3/section3-independent.md`.
- Sections 4–5: `audit/m3-sections45/independent-audit.md`.
- Quantitative supplement: `audit/m5-quantitative/REFEREE.md`.
- Graph/AP interface: `audit/m8-interface/interface_independent.md`.
- Below-cubic analysis: `audit/m6-below-cubic/below_cubic.md`.
- Formal local audit: `audit/m7-formal/formal_audit.md`.

## 3. Issues

| id | location | kind/severity | status | evidence and repair | Lean name |
| --- | --- | --- | --- | --- | --- |
| I1 | `strict.md` §1, tensor constants | ambiguity raised in review; no source defect | withdrawn | $C^{1/m}\to1$ proves exact constant one pointwise for each fixed graph. | n/a |
| I2 | `strict.md` §4, conditional fiber | routine omitted implication; minor | repaired | Per-word/image probability ratio plus successful mass restores the fiber bound. | not separately formalized |
| I3 | `gap.md` §4, iteration index | wrong justification; minor | repaired | Use input $e_5=10^{-4400}$, not post-sixth $10^{-480}$; exact integer budget and final margin pass. | not formalized |
| I4 | first global-review artifact | entropy-chain typo in review, not source | corrected | $H(D,X)=H(D)+H(X\mid D)=h+Q-x_v$; resubmitted and accepted. | n/a |

See `issues.md` for full evidence. No fatal or major source issue was confirmed.

## 4. Reproduction

| item | independent method and evidence | expected / tolerance | observed | verdict |
| --- | --- | --- | --- | --- |
| Cut algebra and cubic endpoint | `repro/cut_algebra.py`, `repro/cut_algebra.txt` | all symbolic residuals exactly $0$; $p(12/7)=62/343$ | all passed exactly | agree |
| Six-evaluation injection | `repro/interpolation.py`, `repro/interpolation.txt` | $1024$ distinct inputs, no collisions | $1024/1024$ unique | agree |
| Interface/AP transport | `audit/m8-interface/interface_controls.py`, `controls.out` | exact AP indices, affine normalization, residue and type controls | 294 residue cases, 1,568 odd-step/residue APs, 12-word type example passed | agree |
| Quantitative budgets | `audit/m5-quantitative/quantitative_controls.py`, `controls.out` | 25 exact rational/integer/polynomial controls, including I3 and positive final margin | all 25 passed; margin $>0.010-5\cdot10^{-480}$ | agree with I3 repaired |

Additional formal exact arithmetic is in `repro/formal_exact_controls.py` and `.txt`. It gives $12-7\alpha>0.2740839060334775$ and does not use author code. Initial checker failures in the quantitative and formal tracks were preserved, diagnosed as test-encoding errors, corrected and rerun; they were not source counterexamples.

## 5. Lean status

Thirteen local theorems compile, and all printed axiom lists contain only `propext`, `Classical.choice`, and `Quot.sound`. There are no custom axioms, `sorry`, `admit`, or `native_decide`. The statements expose their limiting, entropy and combinatorial hypotheses explicitly; clean axioms do not discharge those hypotheses or establish whole-paper correspondence.

| id | paper result | Lean coverage and fidelity | proof status |
| --- | --- | --- | --- |
| R1 | finite-slope strict improvement | not formalized as a whole | accepted by independent paper audit only |
| R2 | parameter/dimension reductions | not formalized | accepted by paper audit |
| R3 | conditional entropy (2) | type argument not formalized | accepted by paper audit |
| R4 | extremal sequences | not formalized | accepted by paper audit |
| R5 | maximizing moving triple | not formalized | accepted by paper audit |
| R6 | first cut | coordinate identity and real rearrangement in `DavisInterpolation.first_cut_coordinate_identity`, `Davis.le_z0_of_first_cut` | local lemmas proved; entropy/limit premises explicit |
| R7 | second cut | coordinate/recovery and rearrangement in `second_cut_coordinate_identity`, `second_cut_recovery_on_graph`, `second_cut_raw`, `le_cutUpper_of_second_cut` | local lemmas proved; full entropy chain not formalized |
| R8 | saturation | `Davis.saturation`, `no_endpoint_under_finite_premises`, `projections_eq_one_of_joint_two`, `xs_eq_one_at_endpoint` | exact finite algebraic claims proved from explicit limiting hypotheses |
| R9 | consequence (6) | not formalized probabilistically | accepted by paper audit |
| R10 | consequence (7) | `fiberExponent_eq_div_of_cubic`, `fiberExponent_sub_div`, `conditional_fiber_le_endpoint`, `lifting_exponent_bounds` | algebraic claims proved; uniformity not formalized |
| R11 | dense relation | not formalized | accepted by paper audit |
| R12 | popular shifts / four-walk BSG | not formalized | accepted by paper audit |
| R13 | translation and Petridis | not formalized | accepted by paper audit |
| R14 | prescribed parameter (10) | not formalized | accepted by paper audit |
| R15 | conditional typical fibers (12) | not formalized | accepted by paper audit; I2 repaired |
| R16 | full outer lift (11) | not formalized | accepted by paper audit |
| R17 | six repetitions and interpolation | `graphPoly_eq_of_six_eval`, `graphPoly_injective_of_unique_directions`, `evaluation_injective_on_graph`, `card_graph_fifth_le_eval_product`; final cubic contradiction in `Davis.interpolation_contradiction` | exact finite recovery/counting proved; sixfold persistence and logarithmic limits not formalized |
| R18 | long progressions | not formalized | direct graph/residue argument accepted by interface audit |
| R19 | self-powers | not formalized | **not audited**; Hu's transfer is outside scope |
| R20 | explicit $10^{-24000}$ gap | not formalized | accepted by exact-control/paper audit after I3 |

## 6. External assumptions

| id | reference | check | used by |
| --- | --- | --- | --- |
| E1 | Katz–Tao, *New bounds on Kakeya problems*, Definition 3.1 and §4 | primary PDF/text obtained and compared; no Lean axiom introduced | background, benchmark and old-iteration obstruction |
| E2 | Green–Ruzsa, *On the arithmetic Kakeya conjecture of Katz and Tao*, §2 and (1.1) | primary PDF/text obtained and compared; no Lean axiom introduced | entropy/AP formulation, R18 |
| E3 | Petridis growth/Plünnecke argument | the source includes its proof; independently reconstructed in Section 3 audit, primary paper not re-read | R13 only |
| E4 | Xiyu Hu, arXiv:2609.05652v2, Theorem 2.4 | **not checked** | R19 only, excluded from conclusions |
| E5 | Lasu Shin's Katz–Tao Lean development | conceptual credit only; not needed after direct reconstruction | no additional mathematical premise |

The local Lean files use explicit hypotheses rather than declaring external axioms. Those hypotheses are inventoried in `audit/m7-formal/formal_audit.md`, E1–E10.

## 7. Commands and versions

- Active compiler: `Lean (version 4.35.0, x86_64-unknown-linux-gnu, commit eb6cafb7290e8bd5f2937522d8d804f58f02bafc, Release)`.
- Repository `lean-toolchain`: `leanprover/lean4:v4.33.1`. **No pinned-toolchain build was run and no compatibility with 4.33.1 is claimed.**
- Prebuilt Mathlib was used through the configured `LEAN_PATH`; its revision string was unavailable from the installed directory.
- Python: 3.12.14.

From `reproductions/davis-arithmetic-kakeya-strict/lean/`, with `LEAN_PATH=".build${LEAN_PATH:+:$LEAN_PATH}"`:

```bash
lean -R . -o .build/Paper/DavisCuts.olean Paper/DavisCuts.lean
lean -R . -o .build/Paper/DavisInterpolation.olean Paper/DavisInterpolation.lean
lean -R . -o .build/Paper/Audit.olean Paper/Audit.lean
lean -R . -o .build/Paper.olean Paper.lean
```

All four final commands exited 0. `audit.txt` contains all 13 expected axiom records and no `sorryAx` or errors. The first root build forgot to emit `Paper/Audit.olean`; that infrastructure failure is preserved in `paper-root-initial-failure.out`, corrected, and rerun. It was not a mathematical failure.

Independent reproduction scripts were run with exit 0; see `verification.txt` and the item paths above. No repository-wide test suite was run.

## 8. Not done and extension outcome

- **Whole-paper Lean:** not done. Only the local finite lemmas listed above are proved.
- **Pinned Lean 4.33.1:** not run; no installation or toolchain change was made.
- **R19/Hu:** not audited.
- **Human expert review:** not supplied. Independence here comes from separate source-first model tracks followed by coordinator checks, not from human refereeing.
- **Canonical status:** unchanged. No edit to `FormalConjectures/`, no commit, push, PR, release, or acceptance-status change.

### Can the mechanism pass the cubic endpoint?

Not by the tested iterations:

1. The refined general-$h$ cut inequality permits non-saturated scalar solutions below $\alpha$; the maximizing triple is optimal within that two-cut schema.
2. Even independently restoring $q=2$ and all saturated entropy values leaves
   $$hb-a=-\frac{h^3-4h+2}{h-1}>0\qquad(1<h<\alpha),$$
   so the conditional fiber is subextremal and (10) loses its premise.
3. Feeding a below-$\alpha$ certificate into the old Katz–Tao map increases the exponent rather than decreasing it.

The smallest identified local repair is a new uniform conditional projection bound $H(P_r(A)\mid Y)\le a/h+o(1)$, or a structure theorem for subextremal fibers. Neither was obtained. Green 37 still requires a new family of finite graph certificates with exponents tending to $1$.
