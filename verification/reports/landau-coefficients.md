# d6 — Landau coefficient positivity for the real-Abel sign premises: what it buys,
# what it provably cannot buy, and the `p = 2` bridge factor

Member m7, swarm smx1yko1h. Lean 4.35.0 (`lean --version` = 4.35.0, commit eb6cafb), Mathlib
as built on disk in `/opt/mathlib` (the REQUIRED pin; `Mathlib/NumberTheory/LSeries/*`,
`Mathlib/NumberTheory/LegendreSymbol/JacobiSymbol.lean`).

Files in this directory:
* `LandauCoeffs.lean` — compiling Lean 4 fragment, no `sorry`, no custom axiom, no
  `native_decide`; `import Mathlib`. Verified with `lean LandauCoeffs.lean`; `#print axioms`
  output in §1.
* `numerics2.py` — L-values of quadratic characters via Hurwitz zeta (exact representation for
  `0 < s < 1`), used for §4.
* `probe2.py` — verification of the `p = 2` Euler-factor identity of §3, and the periodicity
  witnesses.
* `numerics.py` — the (deliberately wrong) "fold the coefficients mod 4|d|" computation of §3.3.

---

## 0. Bottom line

1. **The `s = 1` end of premise 2 is already formalized at this pin and should be consumed, not
   re-proved.** Mathlib proves `LFunction χ 1 ≠ 0` for every nontrivial Dirichlet character,
   nonvanishing for `1 ≤ re s`, the Landau coefficient lemma `zetaMul_nonneg` for quadratic
   characters, and the Landau positivity/singularity step for L-series with nonnegative
   coefficients. See §2 for exact names and source lines.

2. **Landau's coefficient argument provably cannot reach the interior `s ∈ [31/32,1)`.**
   The coefficients `a_n = ∑_{e ∣ n} χ(e)` are nonnegative with `a_1 = 1`, and the abscissa of
   convergence of `∑ a_n n^{-s}` is *exactly* `1`: it converges for `re s > 1`, and `σ_c = 1` is
   forced because `σ_c` is a singularity of the sum and `ζ(s)L(s,χ)` has no singularity on
   `(0,1)`. Hence every real `s < 1` lies beyond the abscissa, where the coefficient series
   diverges and the nonnegativity machine says nothing. Any attempt to kill the `[31/32,1)`
   premise this way is a dead end (§2.4).

3. **The interior assertion is a Siegel-zero exclusion, not a bookkeeping step.** A real zero of
   `L(·,χ_D)` in `[31/32,1)` is exactly an exceptional (Siegel) zero of a quadratic character;
   their nonexistence in general is *unproved*. So the archived `CandidateNonvanishing` on
   `[31/32,1)` is, for large cores, a premise of real depth and cannot be replaced by a theorem.
   What *is* unconditional at this pin: `L(1,χ) ≠ 0` and nonvanishing for `re s ≥ 1` (§2.1), plus
   the classical zero-free region `L(s,χ) ≠ 0` for `s > 1 - c/log(q(2+|t|))`, which reaches
   `[31/32,1)` only when `log q ≤ 32c`, i.e. for bounded conductor; Siegel's theorem gives a real
   zero bound `β ≤ 1 - c(ε)q^{-ε}`, which excludes zeros in `[31/32,1)` only for a finite
   (ineffective) range of `q`. Nothing at this pin gives a sign or a zero statement below
   `re s = 1`: the only statements in `Mathlib/NumberTheory/LSeries/*` mentioning a real part
   below `1` are the functional equation `completedLFunction_one_sub` and the `riemannZeta`
   critical-line facts. In particular, a general theorem "`L(s,χ) > 0` for all real `s > 0`" is
   *false* (it would forbid Siegel zeros), so no such route can be used, and the theta-integral
   positivity that works for `ζ` (`ζ(σ) < 0` on `(0,1)` via the alternating eta series) has no
   character analogue.

4. **A bridge correction the assembly must carry.** Mathlib's coefficient system `n ↦ J(d|n)` is
   *not* the discriminant character at the prime `2`: `legendreSym 2 = quadraticChar (ZMod 2)`,
   so `jacobiSym d 2 = 1` for odd `d` (proved: `jacobiSym_two_of_odd`; `#eval`-cross-checked),
   whereas a real
   quadratic character has `χ_D(2) ∈ {0,±1}`. Consequently
   `∑_n J(d|n) n^{-s} = L(s,χ_D) · (1 - χ_D(2)2^{-s})/(1 - 2^{-s})`
   as Euler products, and the factor is strictly positive for real `s > 0`
   (`one_sub_mul_rpow_two_pos`, machine-checked). Signs and real zeros are therefore invariant
   across the bridge — but *only* with the factor; the coefficient function is not periodic in
   general, and folding it modulo `4|d|` computes a different, non-multiplicative object which is
   numerically negative at `s = 31/32` (e.g. `d = 7`: −2.8817). That artefact is not a
   counterexample to the obligation.

5. **Numerical evidence for the obligation itself:** `L_D(31/32) > 0` for all 485 discriminant
   characters attached to squarefree cores `1 < |d| ≤ 400`, minimum `0.22943` (`d = -163`,
   `D = -163`), maximum `3.51605` (`d = -311`). No counterexample; consistent with the classical
   positivity theorem. Evidence only — not a proof.

---

## 1. What is machine-checked here (`LandauCoeffs.lean`)

All five theorems, with `#print axioms` output:

```
'LandauCoeffs.geom_sum_nonneg_of_trichotomy' depends on axioms: [propext, Classical.choice, Quot.sound]
'LandauCoeffs.mul_zeta_apply_nonneg'         depends on axioms: [propext, Classical.choice, Quot.sound]
'LandauCoeffs.jacobi_divisor_sum_nonneg'     depends on axioms: [propext, Classical.choice, Quot.sound]
'LandauCoeffs.jacobi_divisor_sum_one'        depends on axioms: [propext, Classical.choice, Quot.sound]
'LandauCoeffs.tsum_pos_of_nonneg_of_pos_one' depends on axioms: [propext, Classical.choice, Quot.sound]
'LandauCoeffs.jacobiSym_two_of_odd'           depends on axioms: [propext, Classical.choice, Quot.sound]
'LandauCoeffs.one_sub_mul_rpow_two_pos'      depends on axioms: [propext, Classical.choice, Quot.sound]
```

* `geom_sum_nonneg_of_trichotomy {x : ℤ} (hx : x = 0 ∨ x = 1 ∨ x = -1) (k : ℕ) :
    0 ≤ ∑ i ∈ range (k+1), x^i`.
* `mul_zeta_apply_nonneg (f : ArithmeticFunction ℤ) (hf : f.IsMultiplicative)
    (hpp : ∀ p k, p.Prime → 0 ≤ ∑ i ∈ range (k+1), f (p^i)) :
    ∀ n, 0 ≤ (f * (ζ : ArithmeticFunction ℤ)) n`
  — the abstract Landau coefficient lemma: `n ↦ ∑_{e ∣ n} f e ≥ 0`.
* `jacobi_divisor_sum_nonneg (d : ℤ) (n : ℕ) : 0 ≤ ∑ e ∈ n.divisors, jacobiSym d e`
  — the same statement for the *raw* Mathlib coefficient system `n ↦ J(d|n)`, i.e. without
  passing through `DirichletCharacter` at all. This is the form the archived files use if they
  work directly with `jacobiSym`; the character-level version is already Mathlib's
  `zetaMul_nonneg` (§2).
* `jacobi_divisor_sum_one (d : ℤ) : ∑ e ∈ (1:ℕ).divisors, jacobiSym d e = 1` (the `a_1 = 1 > 0`
  input of Landau's positivity step).
* `tsum_pos_of_nonneg_of_pos_one`: nonnegative coefficients with `a 1 > 0` give a strictly
  positive Dirichlet series at any real point where it converges (the `(1,∞)` positivity step;
  Mathlib has the same fact as `LSeries.positive`, see §2).
* `jacobiSym_two_of_odd {d : ℤ} (hd : Odd d) : jacobiSym d 2 = 1` — Mathlib's `p = 2`
  convention, now a theorem (the crux of the bridge factor of §3).
* `one_sub_mul_rpow_two_pos {ε : ℤ} (hε : ε = 0 ∨ ε = 1 ∨ ε = -1) {s : ℝ} (hs : 0 < s) :
    0 < 1 - (ε:ℝ) * 2^(-s)` — positivity of the `p = 2` bridge factor (§3).

Not proved here, deliberately: no statement about any `L`-value below `re s = 1` appears in this
file. Nothing in it can be used to claim the `[31/32,1)` premise.

Also recorded in the file as computations (cross-checks for `jacobiSym_two_of_odd`): `#eval jacobiSym 7 2 = 1`,
`jacobiSym 11 2 = 1`, `jacobiSym 3 2 = 1`, `jacobiSym 5 2 = 1`, `jacobiSym 2 3 = -1`,
`jacobiSym 7 4 = 1`, `jacobiSym 11 8 = 1`, `jacobiSym 11 16 = 1`.

---

## 2. What already exists at the pin (consume, do not re-prove)

Quoted from `/opt/mathlib` with file:line. These are the *actual* statements at the REQUIRED
pin, checked by reading the source, not from memory.

2.1 `Mathlib/NumberTheory/LSeries/Nonvanishing.lean`
* `:78` `isMultiplicative_zetaMul (χ : DirichletCharacter ℂ N) : χ.zetaMul.IsMultiplicative`
* `:105` `zetaMul_nonneg {χ} (hχ : χ ^ 2 = 1) (n : ℕ) : 0 ≤ zetaMul χ n`
  — Landau's coefficient nonnegativity, for quadratic characters, in Mathlib.
* `:199` `private theorem LFunction_apply_one_ne_zero_of_quadratic (hχ : χ ^ 2 = 1) (χ_ne : χ ≠ 1)
    : χ.LFunction 1 ≠ 0`
* `:384` `LFunction_ne_zero_of_re_eq_one {s} (hs : s.re = 1) (hχs : χ ≠ 1 ∨ s ≠ 1)`
* `:397` `LFunction_ne_zero_of_one_le_re (hχs : χ ≠ 1 ∨ s ≠ 1) (hs : 1 ≤ s.re)`
* `:405` `LFunction_apply_one_ne_zero (hχ : χ ≠ 1) : LFunction χ 1 ≠ 0`

2.2 `Mathlib/NumberTheory/LSeries/Positivity.lean` — Landau's positivity/singularity machinery
* `:60` `LSeries.positive`: nonnegative coefficients with `a 1 > 0` ⇒ the L-series is positive on
  the real axis to the right of the abscissa of absolute convergence.
* `:69` `LSeries.positive_of_differentiable_of_eqOn`: if in addition the series agrees on a right
  half-plane with a function differentiable on all of `ℂ`, that function is positive on the whole
  real axis. This is the Landau step; it is *entire-ness* that is required, which is exactly why
  it does not reach `ζ·L` (pole at `s = 1`).

2.3 `Mathlib/NumberTheory/LSeries/DirichletContinuation.lean`
* `:74` `LFunction_eq_LSeries (χ) {s} (hs : 1 < re s)` — the series bridge, on `re s > 1` only.
* `:97` `differentiable_LFunction (hχ : χ ≠ 1) : Differentiable ℂ (LFunction χ)` — `L(·,χ)` is
  entire for nontrivial `χ`, so the *statement* `LFunction χ (31/32) ≠ 0` is well posed with no
  continuation work needed.
* `:149` `LFunction_changeLevel` — level/imprimitivity bookkeeping.
* `:283` `completedLFunction_one_sub (hχ : IsPrimitive χ) (s)` — the functional equation for
  primitive `χ`.
* `:173` `LFunctionTrivChar_eq_mul_riemannZeta` — the principal character case is `ζ` up to the
  factor `∏_{p ∣ N}(1 - p^{-s})`; the pole at `s = 1` sits there and nowhere else.

2.4 Consequence for the work package: the assembly may take as *given, from Mathlib*,
`L_d(1) ≠ 0` and the nonvanishing on `re s ≥ 1`. It may not take anything about `s < 1`. The
reason is structural, not an accident of Mathlib's coverage: the coefficient series for
`ζ(s)L(s,χ)` has abscissa of convergence exactly `1`. Convergence at `s = 2` gives `σ_c ≤ 1`;
`σ_c` is a singularity of the sum (Landau), and `ζL` is analytic on `(0,1)` and has only the
simple pole at `s = 1` on `(0,∞)`, so `σ_c = 1`. For real `s < 1` the series `∑ a_n n^{-s}`
diverges, so no nonneg-coefficient argument can be applied at `31/32`. (Mathlib's own module
docstring restricts the result to `1 ≤ re s` for the same structural reason.)

---

## 3. The `p = 2` bridge factor

3.1 Mathlib's convention at `2`. `legendreSym p a` is *defined* as `quadraticChar (ZMod p) a`
(`Mathlib/NumberTheory/LegendreSymbol/Basic.lean:109–110`), and `ZMod 2` has trivial unit group,
so `legendreSym 2 a = 1` for odd `a`. `jacobiSym` is a product of `legendreSym` over the prime
factors (`JacobiSymbol.lean:86`), hence `jacobiSym d 2 = 1` for odd `d`; `#eval` confirms
(`jacobiSym 5 2 = 1`, `jacobiSym 7 2 = 1`, `jacobiSym 11 2 = 1`), and it is now also proved
outright as `LandauCoeffs.jacobiSym_two_of_odd` (via `jacobiSym.mod_left`: the symbol depends on
the top argument only modulo `2`).

3.2 The comparison. Let `d` be squarefree, `≠ 1`, and let `D` be its fundamental discriminant
(`D = d` if `d ≡ 1 mod 4`, `D = 4d` if `d ≡ 2,3 mod 4`), `χ_D(n) = (D|n)` Kronecker. For every
odd prime `p`, `χ_D(p) = J(d|p)` (both are the Legendre symbol of `d` mod `p`, the extra factor
`(4|p) = 1` covering `d ≡ 3 mod 4`), and both vanish exactly when `p ∣ d`
(`jacobiSym.eq_zero_iff_not_coprime` vs. `p ∣ D`). The Euler products therefore differ only in
the factor at `2`:
```
∑_n J(d|n) n^{-s}  =  L(s,χ_D) · (1 - χ_D(2)·2^{-s}) / (1 - 2^{-s})     (d odd)
∑_n J(d|n) n^{-s}  =  L(s,χ_D)                                            (d even)
```
(`χ_D(2) = 0` when `4 ∣ D`, i.e. for `d ≡ 2,3 mod 4`; `χ_D(2) = ±1` by the `±1 mod 8` rule when
`d ≡ 1 mod 4` — the one place where the two conventions disagree.)

Verified numerically at `s = 2` (where all series converge absolutely) to 10+ digits by
`probe2.py` for `d = -3, 5, 7, 11, 13, 15, 23, -4, 6, -7, 21, 33`:
```
d=  7  D=  28  j2=1  chiD(2)= 0 | sum = 1.421089457401   pred = 1.421089457626
d= 11  D=  44  j2=1  chiD(2)= 0 | sum = 1.262459627576   pred = 1.262459627513
d= -3  D=  -3  j2=1  chiD(2)=-1 | sum = 1.302170688132   pred = 1.302170688161
```
3.3 Why it matters for the assembly.
* The factor is strictly positive for real `s > 0` (`one_sub_mul_rpow_two_pos`, machine-checked,
  plus the trivial case `ε = 0`), so switching between the Jacobi coefficient series and
  `DirichletCharacter.LFunction` of `χ_D` preserves signs and zero sets at every real `s > 0`,
  in particular at `31/32`. Premise 2 is invariant under the repair.
* But the coefficient function itself is **not** a Dirichlet character of modulus `4|d|`: it does
  not vanish at even `n`, so `DirichletCharacter.LFunction_eq_LSeries` cannot be applied to it
  directly, and the function is not periodic in general (`probe2.py` finds witnesses
  `n, n + 4|d|` with different values for `d = 5, 7, 11, 13, 15, 21, 23`; e.g. `d = 7`:
  `(2, 1, -1)` means `J(7|2) = 1` but `J(7|30) = -1`).
* Folding the coefficients modulo `4|d|` (a tempting shortcut when computing or defining `L_d`)
  computes the series of a periodic *non*-multiplicative function. At `s = 31/32` that object is
  **negative** for many cores (`numerics.py`: `d = 7 → −2.8817`, `11 → −1.0234`, `15 → −1.4119`,
  `19 → −0.0904`, `23 → −0.7279`, `31 → −0.5771`). Those numbers are artefacts of the fold, not
  a counterexample to `L_d(31/32) ≥ 0`; they are, however, a live trap for any implementation
  that replaces the actual coefficient definition with a residue computation, and for any
  "interval nonvanishing" claim obtained numerically from such a fold.

---

## 4. Numerical evidence on the actual obligation

`numerics2.py`: `L(s,χ_D) = |D|^{-s} ∑_{a=1}^{|D|} χ_D(a) ζ(s, a/|D|)`, exact for `0 < s < 1`
because `χ_D` is periodic modulo `|D|` and vanishes off units (`mpmath`, 30 digits). Sanity:
`L(2,χ_{-3}) = 0.781302412896486297` and `L(2,χ_5) = 0.7062114032597409…` agree with the direct
series, `L(1,χ_{-4}) → π/4`.

For all 485 discriminant characters from squarefree cores `1 < |d| ≤ 400` at `s = 31/32`:
minimum `0.2294267` (`d = -163`), maximum `3.516052` (`d = -311`), **no nonpositive value**.

Grid scan for zeros in the interior (`grid.py`): for all 243 characters with squarefree core
`1 < |d| ≤ 200`, at 10 points of `(0,1)` (including `31/32`), all values are positive; global
minimum `0.0300` (`d = 5`, `s = 1/16`). Since `L(1,χ) > 0` as well, no zero of any of these
characters in `(0,1)` is visible: consistent with the known absence of Siegel zeros for small
conductors, and with the analysis in §0.3.

Limits: `|D| ≤ 1600` only. The cores the archived route uses are large (the Pintz budget in
obligation (2) works with `d ≥ 10^8`); direct Hurwitz evaluation at `|D| = 10^8` is infeasible
without the approximate functional equation, so **no numerical claim is made for large cores**.
The evidence supports the premise; it cannot replace the proof.

---

## 5. Exact remaining obligations (for the assembly)

O1. **(the only real gap of premise 2 — and it is a hypothesis, not a lemma)** `L(s,χ_D) ≠ 0`
    for real `s ∈ [31/32,1)`, equivalently: the quadratic character has no exceptional (Siegel)
    zero at height `≥ 31/32`. It is not implied by anything at this pin (§2), not a consequence of
    coefficient nonnegativity (§2.4), and not available from a general theorem: the classical
    zero-free region covers `[1 - c/log q, 1)` only, and Siegel's ineffective bound
    `β ≤ 1 - c(ε)q^{-ε}` excludes zeros in `[31/32,1)` only for a bounded range of conductors. So
    for the large bad cores it must either remain an explicit premise (as in the archived
    statement) or be replaced by an effective computation over that specific finite set of cores.
    Derived statements that would be unsound: "interval nonvanishing for modulus `4|d|` implies it
    for the discriminant character" (different object, §3), "positivity of real-character
    L-functions on the positive real axis" (false in general), and anything obtained from the
    `s = 1` anchor.
    For the record, if one *did* want to attempt the theta route, the ingredients absent at this
    pin are: the `χ`-twisted discriminant theta and its transformation law
    (`ModularForms/JacobiTheta/OneVariable.lean` has only the modular one-variable `jacobiTheta`),
    and the Mellin representation of `L` (`LSeries/MellinEqDirichlet.lean` has only the generic
    power-series-in-`exp(-t)` machinery, `hasSum_mellin`). But by the previous paragraph that
    route cannot reach the statement in general.

O2. If the assembly uses the raw `jacobiSym` coefficients while quoting
    `DirichletCharacter.LFunction` results, it must carry the `p = 2` factor of §3 (positively:
    it is harmless for signs, but it is not an equality without it). And it must not use
    `LFunction_eq_LSeries` outside `re s > 1`.

O3. The `s = 1` anchor and `re s ≥ 1` nonvanishing are free at this pin (§2.1, §2.2): do not
    spend effort there, and do not let a proof of `L_d(1) ≠ 0` be presented as if it covered
    `[31/32,1)`.

O4. Nonunit/principal characters: for `χ₀` mod `N`, `LFunction χ₀ = ζ · ∏_{p∣N}(1-p^{-s})`
    (`LFunctionTrivChar_eq_mul_riemannZeta`), so the pole at `s = 1` survives and every
    sign/nonvanishing statement must be restricted to `χ ≠ 1`. This is a real restriction on the
    archived statement, not a technicality; it is also the reason the `s = 1` end of premise 2
    can only be consumed in the `χ ≠ 1` form.

---

## 6. What was not done

* No formalization of Landau's singularity theorem, of the analytic continuation of the character
  L-function, or of anything about `L`-values below `re s = 1`. O1 is out of reach here by
  design: it is a Siegel-zero exclusion, not a positivity lemma. The fragment here is arithmetic
  plus two real inequalities; it does not touch any `L`-value below `re s = 1`.
* Closed after the first draft: `jacobiSym d 2 = 1` for odd `d` is now proved
  (`LandauCoeffs.jacobiSym_two_of_odd`), so §3 rests on a theorem plus the `#eval` cross-checks.
* Numerics only for `|D| ≤ 1600` (§4).
* No work on the donor theorem, the scalar budget or the archive re-elaboration: those are d2, d3
  and d1 respectively.
