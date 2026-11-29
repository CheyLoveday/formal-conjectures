# A343099 adverse-control audit (member m1, direction d4)

Lean 4.35.0, Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679`
(`/opt/mathlib`, `lean-toolchain` = `leanprover/lean4:v4.35.0`).

Deliverable: [`Controls.lean`](Controls.lean) — `lean Controls.lean` succeeds,
**34 theorems, no `sorry`, no custom axiom, no `native_decide`**. Every theorem is
audited by `#print axioms` at the end of the file; all audits are exactly
`[propext, Classical.choice, Quot.sound]` and `sorryAx` never appears.

This is an *interface* audit plus one new brick, not a proof of the deep sign
obligations. It fixes what each obligation may be read as, proves the reality of the
objects the signs are taken of, and records the exact remaining obligations.

---

## 1. What the pin gives (quoted by `#check` inside `Controls.lean`)

```
DirichletCharacter.LFunction_eq_LSeries :
  1 < s.re → LFunction χ s = LSeries (fun x => χ ↑x) s
DirichletCharacter.LFunction_ne_zero_of_one_le_re :
  (χ ≠ 1 ∨ s ≠ 1) → 1 ≤ s.re → LFunction χ s ≠ 0
DirichletCharacter.LFunction_apply_one_ne_zero : χ ≠ 1 → LFunction χ 1 ≠ 0
DirichletCharacter.differentiableAt_LFunction : (s ≠ 1 ∨ χ ≠ 1) → DifferentiableAt ℂ (LFunction χ) s
riemannZeta_residue_one : Tendsto (fun s => (s - 1) * riemannZeta s) (𝓝[≠] 1) (𝓝 1)
LSeries.positive_of_differentiable_of_eqOn :
  0 ≤ a → 0 < a 1 → Differentiable ℂ f → x ≤ abscissaOfAbsConv a →
  EqOn f (LSeries a) {s | x < s.re} → ∀ y : ℝ, 0 < f y
SummableLocallyUniformlyOn.differentiableOn
jacobiSym.mod_left / mul_left / eq_zero_iff_not_coprime / at_neg_one
```

What is *not* at the pin: the series identity for `LFunction` with `re s ≤ 1`; any
reality, sign or lower bound for `L(1,χ)`; any statement about nonvanishing on
`[31/32,1)` or `[19/20,1)`; any zero-free interval below `1`.

## 2. Controls (all proved)

### 2a. Squarefreeness is load-bearing (Jacobi coefficients kept verbatim)

| name | statement |
|---|---|
| `jacobiSym_sq_eq_ite` | `jacobiSym (a:ℤ)^2 n = if Nat.Coprime a n then 1 else 0` (`n ≠ 0`) |
| `jacobiCoeff_trichotomy` | coefficient values are `0, ±1` (real-valued) |
| `jacobiCoeff_mul` | coefficient is multiplicative in its argument (Euler product exists) |
| `jacobiSym_apply_prime_of_dvd` | `p.Prime → (p:ℤ) ∣ D → jacobiSym D p = 0` |
| `jacobiCoeff_prime_pow_of_dvd` | `p.Prime → (p:ℤ) ∣ D → j ≠ 0 → coeff (p^j) = 0` |
| `not_summable_one_add_mul_rpow_neg` | `1 ≤ a → s ≤ 1 → ¬ Summable (k ↦ (1+k*a)^(-s))` |
| `not_summable_jacobiCoeff_sq` | same for the square-core coefficient series |

For a square core `a^2` the recovered coefficient is only the coprimality indicator
(it sees `rad a`); the local factor at every `p ∣ D` is `1`, not
`(1 − χ(p)p^{-s})^{-1}`; and the Dirichlet series is **not summable at any real
`s ≤ 1`** (coefficient `1` on `n = 1+k*a`, dominating `(1/a)·1/(k+1)`). So for a
non-squarefree core, `L_d(31/32)` and `L_d(1)` are not series values, the bound
`L_d(1) ≥ c/(log d+16)` is vacuous (pole at `1`), and the companion
`L_d(1)√d ≤ (18/5)H(d)` fails. The two-sided constraint is what encodes squarefreeness.

### 2b. Relation between the two archived premise forms (load-bearing control)

| name | statement |
|---|---|
| `sign_at_thirtyOne_thirtyTwo_iff_sign_at_one` | `ContinuousOn f (Icc (31/32) 1) → (∀ s ∈ Icc (31/32) 1, f s ≠ 0) → (0 < f (31/32) ↔ 0 < f 1)` |
| `nonneg_at_thirtyOne_thirtyTwo_iff_pos_at_one` | `… → (0 ≤ f (31/32) ↔ 0 < f 1)` |
| `sign_at_thirtyOne_thirtyTwo_of_nonvanishing_of_pos_one` | `… → 0 < f 1 → 0 < f (31/32)` |
| `nonvanishing_not_imp_nonneg` | nonvanishing on `[31/32,1)` does **not** give `0 ≤ f (31/32)` |
| `nonneg_not_imp_nonvanishing` | `0 ≤ f (31/32)` does **not** give nonvanishing on `[31/32,1)` |
| `continuousOn_LFunction_ofReal` | `χ ≠ 1 → ContinuousOn (σ ↦ LFunction χ (σ:ℂ)) (Icc (31/32) 1)` |
| `interval_subset_thirtyOne_thirtyTwo` | `Icc (31/32) 1 ⊆ Icc (19/20) 1` (nesting direction only) |

Reading: for continuous nonvanishing `L(·,χ)` on `[31/32,1]`, the sign at `31/32` is
the sign at `1`. Hence the "mathematically sufficient alternative" of obligation (1)
is **not weaker** than positivity at `1`: it is equivalent to it given the
interval-nonvanishing premise. Sign data never replaces that premise.

### 2c. The sign obligation, spelled out

| name | statement |
|---|---|
| `complexOrder_nonneg_iff` | `(0:ℂ) ≤ z ↔ z = (z.re:ℂ) ∧ 0 ≤ z.re` |
| `re_nonneg_not_imp_complexOrder_nonneg` | `0 ≤ z.re` alone does **not** give `(0:ℂ) ≤ z` |
| `signAtThirtyOneThirtyTwo_iff` | the sign obligation with its reality conjunct |

Mathlib's `ComplexOrder` is faithful here: `0 ≤ z` forces `z` real and nonnegative,
so `0 ≤ LFunction χ (31/32)` is the correct formal target for `L_d(31/32) ≥ 0`; a
proof of `0 ≤ (LFunction χ (31/32)).re` alone is strictly weaker.

### 2d. Reality of the L-values (new brick; closes the reality gap)

| name | statement |
|---|---|
| `conj_cpow_natCast`, `conj_LSeries_term`, `conj_LSeries_eq_self` | real coefficients ⇒ `LSeries` value real at every real point (unconditional `tsum` identity) |
| `LFunction_conj_eq_self` | real-valued `χ`, real `s > 1` ⇒ `LFunction χ s` real (via `LFunction_eq_LSeries`) |
| `LFunction_conj_eq_self_of_ne_one` | `χ ≠ 1`, `χ` real-valued, **every** real `σ`: `conj (L σ) = L σ` |
| `isReal_LFunction` | `χ ≠ 1`, real-valued `χ`, every real `σ`: `L σ = ((L σ).re : ℂ)` |
| `isReal_LFunction_thirtyOne_thirtyTwo` | the `31/32` case |
| `LFunction_real_at_thirtyOne_thirtyTwo_of_series_bridge`, `LFunction_real_at_one_of_series_bridge` | the same, conditionally on the series bridge (documenting the missing `re s ≤ 1` identity) |

`LFunction_conj_eq_self_of_ne_one` is proved by the identity theorem: for `χ ≠ 1`
both `L(·,χ)` and `z ↦ conj (L (conj z))` are entire (`DifferentiableAt.conj_conj`),
they agree on the real half-line `(1,∞)` by `LFunction_conj_eq_self`, so
`AnalyticOnNhd.eqOn_of_preconnected_of_frequently_eq` gives agreement on all of `ℂ`;
at real `σ` the value equals its conjugate. Consequently **`L_d(σ)` is a real number
for every real `σ`** (including `σ = 1`) as soon as the character is real-valued —
no conditional-convergence hypothesis is needed for reality, only for the series
identity.

### 2e. The pole at `s = 1` blocks the positivity engine

| name | statement |
|---|---|
| `zeta_mul_LFunction_not_differentiableAt_one` | `χ ≠ 1 → ¬ DifferentiableAt ℂ (fun s => riemannZeta s * LFunction χ s) 1` |
| `not_differentiableAt_riemannZeta_one` | `¬ DifferentiableAt ℂ riemannZeta 1` |
| `nonvanishing_at_one_not_imp_lower_bound` | `f 1 ≠ 0` does **not** give `c/40 ≤ f 1` |

`LSeries.positive_of_differentiable_of_eqOn` needs an **entire** `f` matching a
nonnegative-coefficient L-series on a right half-plane and concludes `0 < f y` for
*all* real `y`. For `f = ζ·L(·,χ)` (`χ ≠ 1`) that hypothesis fails (ζ has residue `1`
at `s = 1`, `L(1,χ) ≠ 0`). So Landau positivity of the convolution `ζ * χ` gives
positivity only for `σ > 1`, never at `σ = 31/32`; and the "positivity on the whole
real axis" conclusion, were it available, would exclude real zeros in `(31/32,1)` for
all conductors — which the classical region `(1 − c/log d, 1)` does not do.

### 2f. The assembled interface theorem (obligation (1) reduced to (2) + the premise)

| name | statement |
|---|---|
| `sign_at_thirtyOne_thirtyTwo_of_nonvanishing_of_pos_one_LFunction` | real-valued `χ`, `χ ≠ 1`, `∀ σ ∈ Ico (31/32) 1, L(σ,χ) ≠ 0`, `0 < (L(1,χ)).re` ⇒ `0 < (L(31/32,χ)).re` |

So with the archived interval-nonvanishing premise and the value sign at `1`
(obligation (2): `L_d(1) ≥ c/(log d+16)`, `c > 0`, `log d + 16 > 0`), the `31/32`
sign follows inside the pin, with reality and continuity discharged. The converse
fails (`nonvanishing_at_one_not_imp_lower_bound`), so the L-one bound cannot be
replaced by the `31/32` sign.

## 3. Numerical sanity note

`L(31/32, χ_D) = |D|^{-31/32} Σ_{a=1}^{|D|} χ_D(a) ζ(31/32, a/|D|)` (mpmath, 20
digits) for `D ∈ {5, −3, 8, −4, 13, −7, 21}`: all positive and within 3% of
`L(1,χ_D)` (e.g. `D=5`: `0.4304089410` vs `0.4191938977`). Consistent with the sign
claim in this range; it cannot distinguish the general case, since by §2b the sign at
`31/32` is equivalent to positivity at `1` given interval nonvanishing. Systematic
sweep is d5's task.

## 4. Exact remaining mathematical obligations

* **O1 — CLOSED** (was: reality of `σ ↦ L_d(σ)` on `[31/32,1)`), by
  `isReal_LFunction` / `LFunction_conj_eq_self_of_ne_one` (§2d).
* **O2 (the archived premises).** `SquarefreeGauss` and `CandidateSign`/interval
  nonvanishing. Note (direction d3, finding f4): the cited archived file
  `ClosureWithPremises.lean` is **not reachable** (404, repo not public at that
  commit); the nearest recoverable statements are the repo's own
  `odproof-handoff/specification/OBLIGATIONS.md` rows B1 (SquarefreeGauss),
  B4 (CandidateSign at the actual `Lreal`).
* **O3 (value sign at `1`).** `L_d(1) ≥ c/(log d + 16)` with `c > 0`
  (`c > 288/625` suffices, direction d3; target `c = 1/2`). Together with O2 this
  gives the `31/32` sign by §2f.
* **O4 (interval selection).** `[19/20,1)` strictly contains `[31/32,1)`; only
  `[19/20,1) ⇒ [31/32,1)` is free, so a native interval statement must not be
  weakened or shifted silently.
* **O5 (non-squarefree cores).** Any statement about a non-squarefree core has no
  series value at `s ≤ 1` (§2a); "squarefree core"/fundamental discriminant must not
  be dropped.

## 5. Reproduction

```bash
cd .ultramath/smx1yko1h/m1
lean Controls.lean     # 0 errors; 31 theorems; #print axioms audit; no sorryAx
```


## 6. The two `jacobiSym` conventions (corrected; supersedes an earlier claim)

`jacobiSym a b` has two argument slots and they are **not** interchangeable. The
A343099 sources use **convention A**, and an earlier version of this section mixed it
up with the reciprocal convention B; that claim (a conductor-`4d` character with a
`(1 + 2^{-s})^{-1}` factor) is **withdrawn for the native target**.

* **Convention A — native.** Verified in
  `odproof-handoff/candidate/JacobiCharacter.lean`:
  `def chi (d n : ℕ) : ℤ := jacobiSym (n : ℤ) d` (index `n` in the first slot),
  `def integerCharacter (d : ℕ) [NeZero d] : DirichletCharacter ℤ d` with
  `integerCharacter_intCast : integerCharacter d (z : ZMod d) = jacobiSym z d` and
  `integerCharacter_natCast : integerCharacter d (n : ZMod d) = chi d n`.
  So the native coefficients **are** the values of a `DirichletCharacter` at modulus
  `d`; there is no 2-adic Euler factor and no `4d` in the native object. The generic
  facts behind that construction are re-proved here independent of the tree:
  `jacobiSym_numerator_mul` (multiplicative in the first slot),
  `jacobiSym_numerator_mod` (periodic mod `d`, so it descends to `ZMod d`), and
  `jacobiSym_numerator_eq_zero_iff` (`J(n|d) = 0 ↔ ¬ Nat.Coprime n d`, i.e. the zero
  set matches the non-units, as a character's must).
* **Convention B — reciprocal, `jacobiSym d n`** (core in the first slot). This is *not*
  a function of `n mod d`: `jacobiSym_reciprocal_not_periodic` proves
  `1 % 3 = 7 % 3 ∧ jacobiSym 3 1 ≠ jacobiSym 3 7` (with `jacobiSym_three_seven :
  jacobiSym 3 7 = -1`). Consequently `dirichletCharacter_two_eq_zero`,
  `jacobiCoeff_two_ne_zero` and `no_dirichletCharacter_of_even_modulus` say something
  about convention B only; they are **not** an obstruction for the native coefficient
  `chi d n`, and they must not be read as one.
* **The bridge for B4, stated in convention A.** With `χ := complexCharacter d`
  (the complexification of `integerCharacter d`, modulus `d`) and
  `Lreal d s = s * ∫_{t>1} partialChi d ⌊t⌋₊ · t^{-s-1} dt`:
  `Lreal d s = (LFunction χ s).re` for real `s > 0`. This is an identity of real
  numbers — the right-hand side is real for every real `s` by `isReal_LFunction`
  (`χ` is real-valued, `χ ≠ 1` on the actual cores) — and its content is exactly the
  conditional-convergence/Abel step from the partial sums to the continued
  `LFunction`, which Mathlib at the pin does not provide (`LFunction_eq_LSeries`
  needs `1 < re s`). Once it is in place, §2f applies verbatim to `χ` and yields the
  `31/32` sign from interval nonvanishing plus `0 < (LFunction χ 1).re`.
