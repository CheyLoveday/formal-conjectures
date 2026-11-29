# A343099 analytic sign work package — report of member m4

Lean 4.35.0, Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679` (the required pin),
prebuilt Mathlib at `/opt/mathlib`, all files checked with `lean -o` and `#print axioms`.

## 1. The archived `ClosureWithPremises.lean`

The URL in the work package is dead: `github.com/CheyLoveday/odskills` returns 404 for the
repository (checked with the GitHub API and with plain HTTPS), and no file of that name exists
anywhere in the project working tree (`rg` over the whole repo). **The archived file cannot be
read**, so its exact premise names cannot be quoted. Its reconstructed content *is* on disk at

    erdos-code/docs/research/2026-11-29-a343099-completion/odproof-handoff/candidate/

(a Lake project whose `lean-toolchain` is `leanprover/lean4:v4.35.0` and whose `lakefile.toml`
pins mathlib to exactly `56a0058…`, i.e. the required pin). I copied it to `archive-candidate/`
and built **every** module. Result: **all 44 modules elaborate, with no `sorry`, no `axiom`,
no `native_decide`** (grep over the directory) and only `propext`, `Classical.choice`,
`Quot.sound` in `#print axioms` of `Closure`, `CutoffJoin`, `RemainingAudit`, `Constants`,
`OrderedEta`, `SignedRepresentation`, `PrimeNormTwo`, `SquarefreeAssembly`, `JacobiAbel`,
`JacobiCharacter`, `GaussCount`, `PintzCutoff`, `PintzJoin`.

### The premises that are actually consumed

* `A343099.Consolidated.Cutoff.registered_from_revised_suppliers`
  (`CutoffJoin.lean`, the real-Abel assembly):
  `L : ℕ → ℝ → ℝ`, `SquarefreeObstructions`, `UpperCount`, `Density L`,
  `∀ eta, Eta.OrderedValue (31/32) eta → AbelComparison L eta`, and
  `CandidateSign L`, where

      def CandidateSign (L : ℕ → ℝ → ℝ) : Prop := ∀ d, LargeBad d → 0 ≤ L d (31/32)

  **This premise is a sign, not a nonvanishing statement.** The assembly multiplies it by the
  negative number `1 - 2^(1-31/32)` and needs `≤ 0` for the product.
* `A343099.RemainingAudit.registered_from_count_and_analytic_inputs` (`RemainingAudit.lean`):
  `SquarefreeGauss` (= `∀ d, Squarefree d → d % 8 = 3 → 3 < d → 24 * h d ≤ r3 d`), the
  repeated-pair count, the prime support, root count + hyperbola tail, `AbelComparison`, and
  again `CandidateSign L`.
* Pintz route (`PintzJoin.lean`, `PintzInputs.lean`): `UpperCount`, `RootLower`, `LOneLower`
  (`∀ d, LargeBad d → 1/(2*(log d + 16)) ≤ Lreal d 1`) imply `H2`; and `LOneLower` follows from
  `GeneralPintzLower` (Pintz's theorem, an abstract `Prop`) plus `OddIntervalSign`.

## 2. What is now proved (new, in this directory)

`SignObligations.lean` (imports the archive; standard axioms only):

* `Lreal_two_pos : 0 < JacobiAbel.Lreal d 2` for `d % 8 = 3`, **unconditional**.
  Proof: the archive's `ordered_limit` identifies `Lreal d 2` with the ordered Dirichlet sum,
  `endpoint_two_of_ordered_value` (from `SignTransfer.lean`) gives `1/4 ≤ Σ χ(n)/n²`, and
  `1/4 > 0`. This discharges the "anchor at 2" that the sign-transfer lemma needs.
* `continuousOn_Lreal : ContinuousOn (Lreal d) (Icc (31/32) 2)`, **unconditional**:
  the ordered partial sums are continuous and converge uniformly with error `d * N^(-31/32)`
  (from the archive's `ordered_error`), so `TendstoUniformlyOn.continuousOn` applies.
* `nonneg_of_oddIntervalSign` and `candidateSign_of_intervalSign`: the interval sign on
  `[19/20, 1)` implies `CandidateSign` at `31/32`, because `31/32 ∈ [19/20, 1)`.
* `Lreal_pos_of_pintz_nonzero`: interval nonvanishing on `[19/20,1)`, nonvanishing on `[1,2]`
  and the two unconditional facts above give `0 < Lreal d (31/32)`.
  (Equivalently: nonvanishing on `[19/20,1)` plus the anchor at `2`.)
* `h2_of_abel_and_interval_sign`, `h2_of_abel_and_oddIntervalSign`: `H2` with the real-Abel
  `AbelComparison`, `UpperCount`, `Density` and the **interval sign** in place of
  `CandidateSign`. So the sign at `31/32` is not an independent premise of the real-Abel route.
`LFunctionBridge.lean` (new, imports the above; standard axioms only):

* `Lreal_eq_tsum`: for `1 < s`, `Lreal d s` is the absolutely convergent Dirichlet sum
  `Σ chi(n) n^(-s)`.
* `Lreal_eq_LFunction_complex`: for `1 < s`,
  `(Lreal d s : ℂ) = (complexCharacter d).LFunction (s:ℂ)` — the **L-function equality bridge
  on the convergence region**, with the actual Jacobi character as a Mathlib
  `DirichletCharacter` (`complexCharacter_natCast`).
* `Lreal_one_eq_LFunction`: the same at `s = 1`, by continuity of both sides from the right
  (`continuousOn_Lreal` plus `differentiable_LFunction`).
* `Lreal_one_ne_zero` (Dirichlet at `1`) and `Lreal_ne_zero_of_one_le`: nonvanishing on `[1,2]`
  is now **free from Mathlib**, not a hypothesis.
* `Lreal_pos_of_pintz_only`: **Pintz nonvanishing alone gives the sign.**
  For `d % 8 = 3`, `[NeZero d]`, if `Lreal d s ≠ 0` for `19/20 ≤ s < 1`, then
  `0 < Lreal d (31/32)`.  Everything else is discharged: continuity, the anchor at `2`
  (`Lreal_two_pos`), the `[1,2]` nonvanishing, and the transfer lemma.
  So the real-Abel sign obligation is exactly the interval nonvanishing on `[19/20,1)`.

* `LFunction_sign_at_31_32_of_seven_eighths`: the donor `7/8` theorem *would* close the sign
  obligation.  Stated for a Mathlib `χ : DirichletCharacter ℂ N`, with `χ ≠ 1`, real-valuedness
  of `LFunction χ` on the real line, the anchor `0 < re (LFunction χ 2)`, and the donor hypothesis
  `7/8 < s → LFunction χ s ≠ 0`, the conclusion `0 < re (LFunction χ (31/32))` is proved.
  `hge1` (nonvanishing on `[1,2]`) is discharged inside from Mathlib's
  `LFunction_ne_zero_of_one_le_re`; the transfer uses the archived `positive_left_of_nonzero`.
  So the *only* gaps between the donor theorem and the sign at `31/32` are (i) real-valuedness
  and (ii) the anchor at `2` — not the `7/8` bound itself.
* Adverse controls, kernel-checked:
  - `nonvanishing_interval_alone_insufficient`: `(∀ s ∈ Ico (31/32) 1, L s ≠ 0) → 0 ≤ L 31/32`
    is **false** as a schema (`L x = x - 1`). A premise that is literally nonvanishing on the
    half-open interval does not give the sign.
  - `nonvanishing_closed_interval_no_sign`: continuity plus nonvanishing on the closed interval
    also does not fix the direction (`L = -1`).
  - `sign_iff_of_continuousOn_ne_zero`: what nonvanishing really gives is constancy of sign,
    `0 < f a ↔ 0 < f b`; an anchor is still required.
  - `endpoint_sum_eq`: the `endpointTerm` sums of `SignTransfer` are the ordered character sums
    (index bookkeeping, so the anchor is not accidentally about the wrong coefficients).

`ScalarBudget.lean` (new): `A343099.PintzCutoff.lt_cutoff_of_const` runs the archived scalar
argument with an arbitrary constant `c` in `c/(log d + 16) ≤ L(1)` and shows
`c > 288/625 = 4608/10000` is exactly the threshold (the conclusion is `10000 ≤ 4608/c`).
`lt_cutoff_recovered` derives the archived `c = 1/2` statement from it. So the claim
"`c > 288/625` suffices" is now kernel-checked, and the archived constant is a special case.

`ApiChecks.lean`: every declaration named in the work package exists at the pin and is used —
`jacobiSym.mod_left`, `jacobiSym.mul_left`, `jacobiSym.eq_zero_iff_not_coprime`,
`jacobiSym.at_neg_one`, `DirichletCharacter.LFunction`, `LFunction_eq_LSeries` (needs `[NeZero N]`,
valid for `1 < re s`), `differentiable_LFunction`, `differentiableAt_LFunction`,
`LFunction_apply_one_ne_zero`, `LFunction_ne_zero_of_one_le_re`, `norm_le_one`,
`SummableLocallyUniformlyOn.differentiableOn`, `TendstoUniformlyOn.continuousOn`.
`JacobiCharacter.integerCharacter` / `complexCharacter` already give the actual Jacobi symbol as a
Mathlib `DirichletCharacter` (with `map_nonunit'` proved from `eq_zero_iff_not_coprime`).

## 3. Exact remaining mathematical obligations

1. **Interval sign** on `[19/20,1)` (this is what the Pintz route consumes, and it is *stronger*
   than nonvanishing):
   `∀ d, LargeBad d → ∀ s, 19/20 ≤ s → s < 1 → 0 ≤ JacobiAbel.Lreal d s`,
   or the archived concrete form `PintzCutoff.OddIntervalSign` (nonnegative limit of the
   odd-support ordered series), which implies it via `nonneg_of_oddIntervalSign`.
2. **`AbelComparison`** for the real-Abel route (the real Abel identity/inequality with the
   hyperbola error). It is *not* in the archive; `CutoffJoin` takes it as a hypothesis.
3. **`GeneralPintzLower`** — Pintz's lower bound for `L(1,χ)`, stated abstractly in
   `PintzInputs.lean`; not proved anywhere here.
4. Structural inputs: `SquarefreeGauss`, `UpperCount`, `Density`, `RootLower`.
5. **The bridge on `(0,1)`.**  `Lreal_eq_LFunction_complex` is proved for `s > 1` (series) and
   `s = 1` (continuity).  Extending `(Lreal d s : ℂ) = LFunction (complexCharacter d) (s:ℂ)` to
   `0 < s < 1` is what would transfer Pintz's theorem (and the donor's `7/8` theorem) to the
   archive's object.  It needs holomorphy of `z ↦ z ∫_{t>1} A(t) t^(-z-1) dt` on `re z > 0` and
   the identity theorem against `LFunction`, which is entire for `χ ≠ 1`.  This is the exact
   content of the "L-function equality bridge" and it is **not** in the archive.
6. **Real-valuedness** of `DirichletCharacter.LFunction χ (s : ℂ)` at real `s` for real `χ`
   (equivalently `Im = 0`).  This is what blocks using Mathlib's `LFunction_ne_zero_of_one_le_re`
   or the donor theorem directly on the real object; it should follow from
   `LFunction χ (conj s) = conj (LFunction χ s)` (true on `re s > 1` from the series, then by the
   identity theorem), but Mathlib at this pin has no conjugation or functional-equation lemma for
   `DirichletCharacter.LFunction`.
7. The archive has **no** bridge `Lreal d s = (complexCharacter d).LFunction s` (grep: `LFunction`
   occurs only in `JacobiCharacter.lean`). The preserved bridge is `ordered_limit`:
   `Lreal d s` *is* the ordered Dirichlet series for every `s > 0`. To use a theorem stated for
   Mathlib's `LFunction` one must additionally prove that bridge and, for real `s`, that
   `LFunction χ (s:ℂ)` is real (`Im = 0`); neither is available in Mathlib at this pin
   (no functional equation/conjugation symmetry for `DirichletCharacter.LFunction`), and without
   reality, `LFunction χ s ≠ 0` does not imply `(LFunction χ s).re ≠ 0`.

## 4. External donor `OAI...LFunction_ne_zero_of_seven_eighths_lt_re`

Fetched at commit `fd4aeeb2…`: it is a 33-line wrapper around
`OAI.NumberTheory.DirichletL.Detector.FinalAssemblyUnconditional.dirichlet_nonzero`, with
`lean-toolchain = leanprover/lean4:v4.34.1` and Mathlib pinned to `d13f23b723b8a846…`, not
`56a0058…`. A bounded crawl of its transitive OAI imports reached the cap of **800 modules /
255,595 lines without exhausting the queue**, so porting is not an import: it is a large
development admission plus a toolchain bump. Its statement is *nonvanishing* for
`7/8 < re s` (principal pole excluded), so it is not the interval sign of item 1; it would yield
item 1 only after adding an anchor (positivity at `s = 1` via the Euler product) and the realness
of item 5.

## 5. Numerical control (not a proof)

Using the exact Abel formula `L(s,χ) = Σ_m A(m)(m^(-s) - (m+1)^(-s))`, `A(m) = Σ_{n≤m} χ(n)`,
with `N = 400000` and truncation error `≤ d·N^(-s)`:

* all 352 squarefree `d ≤ 6000` with `d ≡ 3 (mod 4)` and all prime factors `≡ 1,3 (mod 8)` have
  `L(31/32) > 0`; minimum `0.2294` at `d = 163`;
* all 1217 squarefree `d ≡ 3 (mod 4)`, `d ≤ 6000`, likewise (minimum `0.2294`).

No sign change was found, so the target inequalities are not near a counterexample in this range.

## 6. Reproduce

    ./REPRODUCE.sh

builds `archive-candidate/` in dependency order, then `SignObligations`, `LFunctionBridge`,
`ScalarBudget`, `ApiChecks`, and prints the axiom lines (all standard).
