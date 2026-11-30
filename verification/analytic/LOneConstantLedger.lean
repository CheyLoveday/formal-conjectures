/-
A343099 / swarm smx2js8ff, member m6, direction d2 (ATK-LONE-EFFECTIVE-01).

# The exact constant window of the class-number route to `PintzCutoff.LOneLower`

Sources read (exact revisions as recorded in `research/a343099/PROOF_MAP.md`):

* local main tree at branch `codex/a343099-completion`,
  `8752a458037d97399a3f112e6c6271c1b87b834b`:
  `A343099/ClassicalLowerBound.lean` (`ReducedFormLowerBoundWith`, `hPrim`),
  `A343099/Tatuzawa.lean` (`ClassNumberFormula`, `NearOneZeroFree`,
  `Lemma2Pointwise`, `hPrim_lower_of_data`), `A343099/Structural.lean` (`hPrim`),
  `A343099/Defs.lean` (`Bad`).
* native candidate (separate lane, quoted not imported):
  `erdos-code/docs/research/2026-11-29-a343099-completion/odproof-handoff/candidate/`
  `PintzJoin.lean:20` (`PintzCutoff.LOneLower`), `CutoffJoin.lean:128` (`LargeBad`),
  `JacobiCharacter.lean:10` (`chi d n = jacobiSym (n : Z) d`), `JacobiAbel.lean:13`.
* A.-S. Elsenhans, J. Kluners, F. Nicolae, *Imaginary quadratic number fields with
  class groups of small exponent*, arXiv:1803.02056v1, p. 3, Lemmas 2 and 3, as
  quoted in `A343099/Tatuzawa.lean`.

What is proved here (each with only `propext`, `Classical.choice`, `Quot.sound`):

1. `loneLower_iff_hPrim` — with the development's class-number formula
   `hPrim d = sqrt d * L(1,chi)/pi` (`Tatuzawa.ClassNumberFormula`), the L-one
   inequality at `d` is **equivalent** to the reduced-form inequality
   `sqrt d / (2 pi (log d + 16)) <= hPrim d`.  No regulator and no `log log d`
   occur: the native character is odd, so the imaginary-quadratic normalisation is
   the one in force (§5).
2. `loneLower_of_reducedFormLowerBoundWith` — **supplier**: any
   `ReducedFormLowerBoundWith C` with `C <= 2 pi` closes L-one at every `d >= 10^8`.
3. `exists_required_gt_supplied` — **obstruction**: for every `C > 2 pi` there are
   arbitrarily large `d >= 10^8` at which `sqrt d/(C log d) <= hPrim d` is strictly
   weaker than the requirement.  Hence no bound of the registered
   `ReducedFormLowerBoundWith C` shape with `C > 2 pi` can imply L-one for all
   `LargeBad d`.  In particular the registered constant `14` and the source constant
   `pi e / 0.655 = 13.0378...` cannot, *regardless* of any zero-free hypothesis.
4. `two_pi_is_sharp` — `2 pi` is exactly the threshold: every `2 pi + eps` is
   attained by the data of some `d >= 10^8`, so `C <= 2 pi` cannot be weakened
   uniformly.
5. `tatuzawa_value_below_target` — even granting `NearOneZeroFree`, the value
   supplied by the source's Lemma 3, `L(1,chi) > 0.655/(e log d)`, is **strictly
   below** `1/(2(log d + 16))` for every `d >= 10^8`.  The recorded Tatuzawa route
   is short by a constant factor, not only by a missing zero-free region.
6. `trivial_bound_insufficient` — the trivial reduced-form bound `1 <= hPrim d`
   (i.e. `L(1,chi) >= pi/sqrt d`) is below the requirement for every `d >= 10^8`.

Not proved (open, and not claimed): `PintzCutoff.LOneLower` itself,
`Tatuzawa.ClassNumberFormula`, `Tatuzawa.Lemma2Pointwise`, `NearOneZeroFree`.
-/
import A343099.Tatuzawa

namespace A343099.LOneLedger

open scoped BigOperators

/-! ## §0. Quoted predicates -/

/-- Native `LargeBad d = Squarefree d ∧ Bad d ∧ PrimeSupport d ∧ 10^8 ≤ d`
(`candidate/CutoffJoin.lean:128`), with `Bad` taken from the main tree
(`A343099/Defs.lean:20`) and the `PrimeSupport` conjunct dropped: dropping a
conjunct makes every implication below strictly stronger, so each of them implies
its native `LargeBad` version. -/
def LargeBadMain (d : ℕ) : Prop := Squarefree d ∧ Bad d ∧ 100000000 ≤ d

/-- The L-one lower bound of `PintzCutoff.LOneLower`
(`candidate/PintzJoin.lean:20-21`), for an arbitrary real function in place of
`JacobiAbel.Lreal d`.  Filling in `L := JacobiAbel.Lreal` and restoring the dropped
conjunct recovers the native statement verbatim. -/
def LOneLowerOf (L : ℕ → ℝ → ℝ) : Prop :=
  ∀ d : ℕ, LargeBadMain d → 1 / (2 * (Real.log (d : ℝ) + 16)) ≤ L d 1

/-! ## §1. The arithmetic of the range -/

lemma largeBadMain_arith {d : ℕ} (hd : LargeBadMain d) :
    Squarefree d ∧ d % 4 = 3 ∧ 100000000 ≤ d := by
  obtain ⟨h1, h2, h3⟩ := hd
  obtain ⟨h8, _⟩ := h2
  exact ⟨h1, by omega, h3⟩

lemma one_lt_of_large {d : ℕ} (hd : 100000000 ≤ d) : (1 : ℝ) < (d : ℝ) := by
  have : (1 : ℕ) < d := by omega
  exact_mod_cast this

/-! ## §2. The exact arithmetic form of the obligation

With `hPrim d = sqrt d * L(1,chi)/pi` the inequality `1/(2(log d + 16)) <= L(1,chi)`
is *equivalent* to `sqrt d/(2 pi (log d + 16)) <= hPrim d`.  This is the exact
reduced-form target; it is stated with `pi`, not with a regulator, because the
native character `chi d n = jacobiSym n d` is odd (§5). -/

theorem loneLower_iff_hPrim (Lchi : ℕ → ℝ → ℝ) {d : ℕ}
    (hd : Squarefree d) (hd4 : d % 4 = 3) (hge : 100000000 ≤ d)
    (hCF : Tatuzawa.ClassNumberFormula Lchi) :
    (1 / (2 * (Real.log (d : ℝ) + 16)) ≤ Lchi d 1) ↔
      Real.sqrt (d : ℝ) / (2 * Real.pi * (Real.log (d : ℝ) + 16)) ≤ (hPrim d : ℝ) := by
  have hdpos : (0 : ℝ) < (d : ℝ) := by
    have : (0 : ℕ) < d := by omega
    exact_mod_cast this
  have hs : (0 : ℝ) < Real.sqrt (d : ℝ) := Real.sqrt_pos.mpr hdpos
  have hp : (0 : ℝ) < Real.pi := Real.pi_pos
  have hlog : (0 : ℝ) < Real.log (d : ℝ) := Real.log_pos (one_lt_of_large hge)
  have hsl : Real.sqrt (d : ℝ) * Lchi d 1 = Real.pi * (hPrim d : ℝ) := by
    rw [hCF hd hd4 hge]
    field_simp
  have hden : (0 : ℝ) < 2 * (Real.log (d : ℝ) + 16) := by linarith
  have hden2 : (0 : ℝ) < 2 * Real.pi * (Real.log (d : ℝ) + 16) := by positivity
  rw [div_le_iff₀ hden, div_le_iff₀ hden2]
  constructor
  · intro h1
    have h2 : Real.sqrt (d : ℝ) * 1 ≤
        Real.sqrt (d : ℝ) * (Lchi d 1 * (2 * (Real.log (d : ℝ) + 16))) :=
      mul_le_mul_of_nonneg_left h1 hs.le
    nlinarith [h2, hsl]
  · intro h1
    have h2 : Real.sqrt (d : ℝ) ≤
        (Real.sqrt (d : ℝ) * Lchi d 1) * (2 * (Real.log (d : ℝ) + 16)) := by
      calc Real.sqrt (d : ℝ) ≤ (hPrim d : ℝ) * (2 * Real.pi * (Real.log (d : ℝ) + 16)) := h1
        _ = (Real.sqrt (d : ℝ) * Lchi d 1) * (2 * (Real.log (d : ℝ) + 16)) := by
            rw [hsl]; ring
    exact le_of_mul_le_mul_left (by linarith [h2]) hs

/-! ## §3. The supplier: `C ≤ 2 pi` suffices -/

theorem loneLower_of_reducedFormLowerBoundWith (Lchi : ℕ → ℝ → ℝ) {C : ℝ}
    (hC : 0 < C) (hC2 : C ≤ 2 * Real.pi)
    (hCF : Tatuzawa.ClassNumberFormula Lchi)
    (hLB : ReducedFormLowerBoundWith C) :
    ∀ d : ℕ, Squarefree d → d % 4 = 3 → 100000000 ≤ d →
      1 / (2 * (Real.log (d : ℝ) + 16)) ≤ Lchi d 1 := by
  intro d hd hd4 hge
  refine (loneLower_iff_hPrim Lchi hd hd4 hge hCF).mpr ?_
  refine le_trans ?_ (hLB hd hd4 hge)
  have hdpos : (0 : ℝ) < (d : ℝ) := by
    have : (0 : ℕ) < d := by omega
    exact_mod_cast this
  have hs : (0 : ℝ) < Real.sqrt (d : ℝ) := Real.sqrt_pos.mpr hdpos
  have hp : (0 : ℝ) < Real.pi := Real.pi_pos
  have hlog : (0 : ℝ) < Real.log (d : ℝ) := Real.log_pos (one_lt_of_large hge)
  have hd1 : (0 : ℝ) < C * Real.log (d : ℝ) := mul_pos hC hlog
  have hd2 : (0 : ℝ) < 2 * Real.pi * (Real.log (d : ℝ) + 16) := by positivity
  rw [div_le_div_iff_of_pos_left hs hd2 hd1]
  nlinarith [hC2, hlog, hp]

/-- §3 instantiated on the native `LargeBad` domain (main-tree `Bad`). -/
theorem loneLowerMain_of_reducedFormLowerBoundWith (Lchi : ℕ → ℝ → ℝ) {C : ℝ}
    (hC : 0 < C) (hC2 : C ≤ 2 * Real.pi)
    (hCF : Tatuzawa.ClassNumberFormula Lchi)
    (hLB : ReducedFormLowerBoundWith C) :
    ∀ d : ℕ, LargeBadMain d → 1 / (2 * (Real.log (d : ℝ) + 16)) ≤ Lchi d 1 := by
  intro d hdm
  have hd := largeBadMain_arith hdm
  exact loneLower_of_reducedFormLowerBoundWith Lchi hC hC2 hCF hLB d hd.1 hd.2.1 hd.2.2

/-! ## §4. The obstructions -/

/-- **`C > 2 pi` never suffices.**  For every `C > 2 pi` there is `d >= 10^8` at
which the registered reduced-form shape `sqrt d/(C log d) <= hPrim d` is strictly
weaker than what `loneLower_iff_hPrim` requires. -/
theorem exists_required_gt_supplied {C : ℝ} (hC : 2 * Real.pi < C) :
    ∃ d : ℕ, 100000000 ≤ d ∧
      Real.sqrt (d : ℝ) / (C * Real.log (d : ℝ)) <
        Real.sqrt (d : ℝ) / (2 * Real.pi * (Real.log (d : ℝ) + 16)) := by
  have hp : (0 : ℝ) < Real.pi := Real.pi_pos
  have hlog10 : (0 : ℝ) < Real.log 10 := Real.log_pos (by norm_num)
  have hpos : (0 : ℝ) < (C - 2 * Real.pi) * Real.log 10 := mul_pos (by linarith) hlog10
  obtain ⟨M, hM⟩ := exists_nat_gt (32 * Real.pi / ((C - 2 * Real.pi) * Real.log 10))
  have hM' : 32 * Real.pi < (C - 2 * Real.pi) * ((M : ℝ) * Real.log 10) := by
    rw [div_lt_iff₀ hpos] at hM
    nlinarith [hM]
  set N : ℕ := max M 8 with hN
  have hNM : M ≤ N := le_max_left M 8
  have hN8 : 8 ≤ N := le_max_right M 8
  refine ⟨10 ^ N, ?_, ?_⟩
  · have h8 : (100000000 : ℕ) = 10 ^ 8 := by norm_num
    rw [h8]
    exact Nat.pow_le_pow_right (by norm_num) hN8
  · have hcast : (((10 ^ N : ℕ)) : ℝ) = (10 : ℝ) ^ N := by push_cast; ring
    have hlogd : Real.log (((10 ^ N : ℕ)) : ℝ) = (N : ℝ) * Real.log 10 := by
      rw [hcast, Real.log_pow]
    have hs : (0 : ℝ) < Real.sqrt (((10 ^ N : ℕ)) : ℝ) := by
      apply Real.sqrt_pos.mpr; rw [hcast]; positivity
    have hCpos : (0 : ℝ) < C := by linarith
    have hl : (0 : ℝ) < Real.log (((10 ^ N : ℕ)) : ℝ) := by rw [hlogd]; positivity
    have hmono : (M : ℝ) * Real.log 10 ≤ (N : ℝ) * Real.log 10 := by
      have hMN : (M : ℝ) ≤ (N : ℝ) := by exact_mod_cast hNM
      nlinarith [hlog10, hMN]
    have hbig : 32 * Real.pi < (C - 2 * Real.pi) * Real.log (((10 ^ N : ℕ)) : ℝ) := by
      rw [hlogd]
      have hCp : (0 : ℝ) < C - 2 * Real.pi := by linarith
      nlinarith [hM', hmono, hCp]
    have hC2 : (0 : ℝ) < C * Real.log (((10 ^ N : ℕ)) : ℝ) := mul_pos hCpos hl
    have hden2 : (0 : ℝ) < 2 * Real.pi * (Real.log (((10 ^ N : ℕ)) : ℝ) + 16) := by
      positivity
    rw [div_lt_div_iff_of_pos_left hs hC2 hden2]
    nlinarith [hbig]

/-- **`2 pi` is the exact threshold**: every constant above `2 pi` occurs as the
"admissible constant" `2 pi (1 + 16/log d)` of some `d >= 10^8`, so the hypothesis
`C <= 2 pi` of §3 cannot be weakened uniformly. -/
theorem two_pi_is_sharp (eps : ℝ) (heps : 0 < eps) :
    ∃ d : ℕ, 100000000 ≤ d ∧
      2 * Real.pi * (1 + 16 / Real.log (d : ℝ)) < 2 * Real.pi + eps := by
  have hp : (0 : ℝ) < Real.pi := Real.pi_pos
  have hlog10 : (0 : ℝ) < Real.log 10 := Real.log_pos (by norm_num)
  have hpos : (0 : ℝ) < eps * Real.log 10 := mul_pos heps hlog10
  obtain ⟨M, hM⟩ := exists_nat_gt (32 * Real.pi / (eps * Real.log 10))
  have hM' : 32 * Real.pi < eps * ((M : ℝ) * Real.log 10) := by
    rw [div_lt_iff₀ hpos] at hM
    nlinarith [hM]
  set N : ℕ := max M 8 with hN
  have hNM : M ≤ N := le_max_left M 8
  have hN8 : 8 ≤ N := le_max_right M 8
  refine ⟨10 ^ N, ?_, ?_⟩
  · have h8 : (100000000 : ℕ) = 10 ^ 8 := by norm_num
    rw [h8]
    exact Nat.pow_le_pow_right (by norm_num) hN8
  · have hcast : (((10 ^ N : ℕ)) : ℝ) = (10 : ℝ) ^ N := by push_cast; ring
    have hlogd : Real.log (((10 ^ N : ℕ)) : ℝ) = (N : ℝ) * Real.log 10 := by
      rw [hcast, Real.log_pow]
    have hl : (0 : ℝ) < Real.log (((10 ^ N : ℕ)) : ℝ) := by rw [hlogd]; positivity
    have hmono : (M : ℝ) * Real.log 10 ≤ (N : ℝ) * Real.log 10 := by
      have hMN : (M : ℝ) ≤ (N : ℝ) := by exact_mod_cast hNM
      nlinarith [hlog10, hMN]
    have hbig : 32 * Real.pi < eps * Real.log (((10 ^ N : ℕ)) : ℝ) := by
      rw [hlogd]; nlinarith [hM', hmono, heps]
    have hkey : 32 * Real.pi / Real.log (((10 ^ N : ℕ)) : ℝ) < eps := by
      rw [div_lt_iff₀ hl]; linarith [hbig]
    have hsplit : 2 * Real.pi * (1 + 16 / Real.log (((10 ^ N : ℕ)) : ℝ))
        = 2 * Real.pi + 32 * Real.pi / Real.log (((10 ^ N : ℕ)) : ℝ) := by
      field_simp; ring
    rw [hsplit]
    linarith [hkey]

/-- The source constant `pi e / 0.655 = 13.0378...` of Tatuzawa's Lemma 3 lies
strictly above the threshold `2 pi = 6.2831...`. -/
theorem two_pi_lt_tatuzawa_constant : 2 * Real.pi < Real.pi * Real.exp 1 / 0.655 := by
  have hp : (0 : ℝ) < Real.pi := Real.pi_pos
  have he : (2.7182818283 : ℝ) < Real.exp 1 := Real.exp_one_gt_d9
  rw [lt_div_iff₀ (by norm_num : (0 : ℝ) < 0.655)]
  nlinarith

/-- **At the cutoff the admissible constant is already below `13`**: for every
`d >= 10^8` the requirement is met only by `C <= 2 pi (1 + 16/log d) < 13`. -/
theorem admissible_at_cutoff_lt_thirteen {d : ℕ} (hd : 100000000 ≤ d) :
    2 * Real.pi * (1 + 16 / Real.log (d : ℝ)) < 13 := by
  have hp : (0 : ℝ) < Real.pi := Real.pi_pos
  have hpi_lt : Real.pi < 3.1416 := Real.pi_lt_d4
  have hlog2 : (0.6931471803 : ℝ) < Real.log 2 := Real.log_two_gt_d9
  have hd8 : (0 : ℝ) < (100000000 : ℝ) := by norm_num
  have hdle : (100000000 : ℝ) ≤ (d : ℝ) := by exact_mod_cast hd
  have hlog8 : Real.log (100000000 : ℝ) = 8 * Real.log 10 := by
    rw [show (100000000 : ℝ) = 10 ^ 8 by norm_num, Real.log_pow]
    push_cast; ring
  have hlog10 : Real.log 10 > 3 * Real.log 2 := by
    have h : Real.log (8 : ℝ) < Real.log 10 := Real.log_lt_log (by norm_num) (by norm_num)
    rw [show (8 : ℝ) = 2 ^ 3 by norm_num, Real.log_pow] at h
    simpa using h
  have hlogd : Real.log (d : ℝ) ≥ Real.log (100000000 : ℝ) := Real.log_le_log hd8 hdle
  have hL : (16.6 : ℝ) < Real.log (d : ℝ) := by
    rw [hlog8] at hlogd
    nlinarith
  have hL0 : (0 : ℝ) < Real.log (d : ℝ) := by linarith
  have hkey : 32 * Real.pi / Real.log (d : ℝ) < 13 - 2 * Real.pi := by
    rw [div_lt_iff₀ hL0]
    nlinarith [hL, hpi_lt, hp]
  have hsplit : 2 * Real.pi * (1 + 16 / Real.log (d : ℝ))
      = 2 * Real.pi + 32 * Real.pi / Real.log (d : ℝ) := by
    field_simp; ring
  rw [hsplit]
  linarith

/-- **The source's own conclusion is below the target.**  Even granting the
`NearOneZeroFree` hypothesis that Lemma 3 needs, its value bound
`L(1,chi) > 0.655/(e log d)` is strictly smaller than the required
`1/(2(log d + 16))`, for every `d >= 10^8`. -/
theorem tatuzawa_value_below_target {d : ℕ} (hd : 100000000 ≤ d) :
    0.655 / (Real.exp 1 * Real.log (d : ℝ)) <
      1 / (2 * (Real.log (d : ℝ) + 16)) := by
  have he : (2.7182818283 : ℝ) < Real.exp 1 := Real.exp_one_gt_d9
  have he0 : (0 : ℝ) < Real.exp 1 := Real.exp_pos 1
  have hlog2 : (0.6931471803 : ℝ) < Real.log 2 := Real.log_two_gt_d9
  have hd8 : (0 : ℝ) < (100000000 : ℝ) := by norm_num
  have hdle : (100000000 : ℝ) ≤ (d : ℝ) := by exact_mod_cast hd
  have hlog8 : Real.log (100000000 : ℝ) = 8 * Real.log 10 := by
    rw [show (100000000 : ℝ) = 10 ^ 8 by norm_num, Real.log_pow]
    push_cast; ring
  have hlog10 : Real.log 10 > 3 * Real.log 2 := by
    have h : Real.log (8 : ℝ) < Real.log 10 := Real.log_lt_log (by norm_num) (by norm_num)
    rw [show (8 : ℝ) = 2 ^ 3 by norm_num, Real.log_pow] at h
    simpa using h
  have hlogd : Real.log (d : ℝ) ≥ Real.log (100000000 : ℝ) := Real.log_le_log hd8 hdle
  have hL : (16.6 : ℝ) < Real.log (d : ℝ) := by
    rw [hlog8] at hlogd
    nlinarith
  have hL0 : (0 : ℝ) < Real.log (d : ℝ) := by linarith
  have hden1 : (0 : ℝ) < Real.exp 1 * Real.log (d : ℝ) := by positivity
  have hden2 : (0 : ℝ) < 2 * (Real.log (d : ℝ) + 16) := by linarith
  rw [div_lt_iff₀ hden1]
  have hstep : 1 / (2 * (Real.log (d : ℝ) + 16)) * (Real.exp 1 * Real.log (d : ℝ))
      = (Real.exp 1 * Real.log (d : ℝ)) / (2 * (Real.log (d : ℝ) + 16)) := by ring
  rw [hstep, lt_div_iff₀ hden2]
  nlinarith

/-- **The trivial reduced-form bound does not suffice.**  `1 <= hPrim d` gives only
`L(1,chi) >= pi/sqrt d`, and the required reduced-form inequality asks for more than
`hPrim d >= 1` at every `d >= 10^8`. -/
theorem trivial_bound_insufficient {d : ℕ} (hd : 100000000 ≤ d) :
    1 < Real.sqrt (d : ℝ) / (2 * Real.pi * (Real.log (d : ℝ) + 16)) := by
  have hp : (0 : ℝ) < Real.pi := Real.pi_pos
  have hdpos : (0 : ℝ) < (d : ℝ) := by
    have : (0 : ℕ) < d := by omega
    exact_mod_cast this
  have hlog : (0 : ℝ) < Real.log (d : ℝ) := Real.log_pos (one_lt_of_large hd)
  set u : ℝ := (d : ℝ) ^ ((4 : ℝ)⁻¹) with hu
  have hu0 : (0 : ℝ) < u := Real.rpow_pos_of_pos hdpos _
  have hlog_bound : Real.log (d : ℝ) ≤ 4 * u := by
    have h := Real.log_le_rpow_div hdpos.le (show (0 : ℝ) < (4 : ℝ)⁻¹ by norm_num)
    have h4 : ((4 : ℝ)⁻¹) = 1 / 4 := by norm_num
    have hval : (d : ℝ) ^ ((4 : ℝ)⁻¹) / ((4 : ℝ)⁻¹) = 4 * u := by
      rw [hu, h4]; field_simp
    rw [hval] at h
    exact h
  have hu4 : u ^ 4 = (d : ℝ) := by
    rw [hu]; exact Real.rpow_inv_natCast_pow hdpos.le (by norm_num)
  have hsq : u * u = Real.sqrt (d : ℝ) := by
    have h2 : (u * u) ^ 2 = (d : ℝ) := by rw [show (u * u) ^ 2 = u ^ 4 by ring, hu4]
    rw [← h2, Real.sqrt_sq (by positivity)]
  have hu100 : (100 : ℝ) ≤ u := by
    have h1 : ((100 : ℝ) ^ 4) ≤ (d : ℝ) := by
      have h2 : ((100 : ℝ) ^ 4) = (100000000 : ℝ) := by norm_num
      rw [h2]
      exact_mod_cast hd
    have h3 : ((100 : ℝ) ^ 4) ^ ((4 : ℝ)⁻¹) ≤ (d : ℝ) ^ ((4 : ℝ)⁻¹) :=
      Real.rpow_le_rpow (by positivity) h1 (by norm_num)
    have h4 : ((100 : ℝ) ^ 4) ^ ((4 : ℝ)⁻¹) = 100 := by
      rw [← Real.rpow_natCast (100 : ℝ) 4, ← Real.rpow_mul (by norm_num : (0 : ℝ) ≤ 100)]
      norm_num
    calc (100 : ℝ) = ((100 : ℝ) ^ 4) ^ ((4 : ℝ)⁻¹) := h4.symm
      _ ≤ (d : ℝ) ^ ((4 : ℝ)⁻¹) := h3
      _ = u := by rw [hu]
  have hpi_lt : Real.pi < 3.1416 := Real.pi_lt_d4
  have hden : (0 : ℝ) < 2 * Real.pi * (Real.log (d : ℝ) + 16) := by positivity
  have hmain : 2 * Real.pi * (Real.log (d : ℝ) + 16) < u * u := by
    nlinarith [hlog_bound, hu100, hu0, hp, hpi_lt]
  rw [lt_div_iff₀ hden]
  rw [← hsq]
  nlinarith [hmain]

/-! ## §4b. Which *shapes* of class-number estimate can work at all -/

lemma log_ten_lt : Real.log 10 < 2.3105 := by
  have h1 : Real.log (1000 : ℝ) < Real.log (1024 : ℝ) :=
    Real.log_lt_log (by norm_num) (by norm_num)
  rw [show (1000 : ℝ) = 10 ^ 3 by norm_num, Real.log_pow] at h1
  rw [show (1024 : ℝ) = 2 ^ 10 by norm_num, Real.log_pow] at h1
  push_cast at h1
  nlinarith [Real.log_two_lt_d9]

/-- **No bound of logarithmic shape can suffice.**  This is the shape of the only
unconditionally *effective* lower bounds for imaginary-quadratic class numbers
(Goldfeld's method with the Gross-Zagier input: `h(-d) >= c log d` with an explicit
`c`, of the classical order `1/55`).  For every constant `c <= 10^6` the value
`c log d` is below the requirement at `d = 10^100 >= 10^8`. -/
theorem log_shape_insufficient (c : ℝ) (hc : c ≤ 1000000) :
    ∃ d : ℕ, 100000000 ≤ d ∧
      c * Real.log (d : ℝ) < Real.sqrt (d : ℝ) / (2 * Real.pi * (Real.log (d : ℝ) + 16)) := by
  have hpi : Real.pi < 3.1416 := Real.pi_lt_d4
  have hp : (0 : ℝ) < Real.pi := Real.pi_pos
  have hlog10pos : (0 : ℝ) < Real.log 10 := Real.log_pos (by norm_num)
  refine ⟨10 ^ 100, ?_, ?_⟩
  · have h8 : (100000000 : ℕ) = 10 ^ 8 := by norm_num
    rw [h8]
    exact Nat.pow_le_pow_right (by norm_num) (by norm_num)
  · have hcast : (((10 ^ 100 : ℕ)) : ℝ) = (10 : ℝ) ^ 100 := by push_cast; ring
    have hlogd : Real.log (((10 ^ 100 : ℕ)) : ℝ) = 100 * Real.log 10 := by
      rw [hcast, Real.log_pow]; push_cast; ring
    have hsq : Real.sqrt (((10 ^ 100 : ℕ)) : ℝ) = (10 : ℝ) ^ 50 := by
      rw [hcast, show ((10 : ℝ) ^ 100) = ((10 : ℝ) ^ 50) ^ 2 by ring,
        Real.sqrt_sq (by positivity)]
    rw [hlogd, hsq]
    have hLHS : c * (100 * Real.log 10) ≤ 1000000 * (100 * 2.3105) := by
      nlinarith [hc, log_ten_lt, hlog10pos]
    have hmono : (10 : ℝ) ^ 50 / (2 * Real.pi * (100 * 2.3105 + 16))
        ≤ (10 : ℝ) ^ 50 / (2 * Real.pi * (100 * Real.log 10 + 16)) := by
      apply div_le_div_of_nonneg_left (by positivity)
      · positivity
      · nlinarith [log_ten_lt]
    have hnum : 1000000 * (100 * 2.3105)
        < (10 : ℝ) ^ 50 / (2 * Real.pi * (100 * 2.3105 + 16)) := by
      rw [lt_div_iff₀ (by positivity)]
      nlinarith [hpi, hp, pow_pos (by norm_num : (0 : ℝ) < 10) 50]
    linarith [hLHS, hmono, hnum]

/-- **A square-root bound suffices.**  `√d/(2π) ≤ hPrim d` implies L-one at every
`d ≥ 10^8`; this is the `ε = 0` case of Siegel's shape `h ≫ |D|^{1/2-ε}`, so the
requirement sits exactly at the boundary that no known theorem reaches. -/
theorem loneLower_of_sqrt_bound (Lchi : ℕ → ℝ → ℝ)
    (hCF : Tatuzawa.ClassNumberFormula Lchi)
    (hB : ∀ d : ℕ, 100000000 ≤ d → Real.sqrt (d : ℝ) / (2 * Real.pi) ≤ (hPrim d : ℝ)) :
    ∀ d : ℕ, Squarefree d → d % 4 = 3 → 100000000 ≤ d →
      1 / (2 * (Real.log (d : ℝ) + 16)) ≤ Lchi d 1 := by
  intro d hd hd4 hge
  refine (loneLower_iff_hPrim Lchi hd hd4 hge hCF).mpr ?_
  refine le_trans ?_ (hB d hge)
  have hs : (0 : ℝ) < Real.sqrt (d : ℝ) :=
    Real.sqrt_pos.mpr (by exact_mod_cast (by omega : (0:ℕ) < d))
  have hlog : (0 : ℝ) < Real.log (d : ℝ) := Real.log_pos (one_lt_of_large hge)
  have hpi : (0 : ℝ) < Real.pi := Real.pi_pos
  have h1 : (0 : ℝ) < 2 * Real.pi := by positivity
  have h2 : (0 : ℝ) < 2 * Real.pi * (Real.log (d : ℝ) + 16) := by positivity
  rw [div_le_div_iff_of_pos_left hs h2 h1]
  nlinarith [hlog, hpi]

/-! ## §5. Semantic control: the native character is odd, so the imaginary
normalisation is the one in force

`chi d n = jacobiSym n d` at `n = d - 1` equals `-1` when `d = 3 (mod 4)`, whereas
the even character `n |-> jacobiSym d n` that belongs to the *real* quadratic field
`Q(sqrt d)` equals `+1` there.  Hence the class number formula applicable to the
native character is Dirichlet's imaginary-quadratic one,
`L(1,chi) = 2 pi h/(w sqrt d) = pi h/sqrt d` for `d > 3` — the normalisation used by
`Tatuzawa.ClassNumberFormula` — and not the real-quadratic `2 h R/sqrt d` with a
regulator. -/

lemma neg_one_emod_eq {d : ℕ} (hd : 1 ≤ d) : ((-1 : ℤ) % (d : ℤ)) = ((d - 1 : ℕ) : ℤ) := by
  have hdpos : (0 : ℤ) < (d : ℤ) := by exact_mod_cast hd
  have h1 : ((d : ℤ) - 1) = ((d - 1 : ℕ) : ℤ) := by
    have : d = (d - 1) + 1 := by omega
    rw [this]; push_cast; ring
  have key : (-1 : ℤ) = ((d : ℤ) - 1) - (d : ℤ) := by ring
  rw [key, Int.sub_emod, Int.emod_self, sub_zero, Int.emod_emod, ← h1,
    Int.emod_eq_of_lt (by linarith) (by linarith)]

theorem chi_odd {d : ℕ} (hd4 : d % 4 = 3) :
    jacobiSym ((d - 1 : ℕ) : ℤ) d = -1 := by
  have hd : 3 ≤ d := by omega
  have hodd : Odd d := by
    have h2 : d % 2 = 1 := by omega
    exact Nat.odd_iff.mpr h2
  rw [jacobiSym.mod_left']
  · rw [jacobiSym.at_neg_one hodd, ZMod.χ₄_nat_mod_four, hd4]
    decide
  · show ((d - 1 : ℕ) : ℤ) % (d : ℤ) = (-1 : ℤ) % (d : ℤ)
    have hd1 : 1 ≤ d := by omega
    have hlt : ((d - 1 : ℕ) : ℤ) < ((d : ℕ) : ℤ) := by
      exact_mod_cast (by omega : d - 1 < d)
    rw [Int.emod_eq_of_lt (by positivity) hlt, neg_one_emod_eq hd1]

theorem chiAF_at_pred {d : ℕ} (hd : 2 ≤ d) : jacobiSym ((d : ℕ) : ℤ) (d - 1) = 1 := by
  have hd1 : ((d : ℕ) : ℤ) = ((d - 1 : ℕ) : ℤ) + 1 := by
    have : d = (d - 1) + 1 := by omega
    rw [this]; push_cast; ring
  rw [jacobiSym.mod_left']
  · rw [jacobiSym.one_left]
  · show ((d : ℕ) : ℤ) % ((d - 1 : ℕ) : ℤ) = (1 : ℤ) % ((d - 1 : ℕ) : ℤ)
    rw [hd1, Int.add_emod, Int.emod_self, zero_add, Int.emod_emod]

end A343099.LOneLedger

#print axioms A343099.LOneLedger.largeBadMain_arith
#print axioms A343099.LOneLedger.loneLower_iff_hPrim
#print axioms A343099.LOneLedger.loneLower_of_reducedFormLowerBoundWith
#print axioms A343099.LOneLedger.loneLowerMain_of_reducedFormLowerBoundWith
#print axioms A343099.LOneLedger.exists_required_gt_supplied
#print axioms A343099.LOneLedger.two_pi_is_sharp
#print axioms A343099.LOneLedger.two_pi_lt_tatuzawa_constant
#print axioms A343099.LOneLedger.admissible_at_cutoff_lt_thirteen
#print axioms A343099.LOneLedger.tatuzawa_value_below_target
#print axioms A343099.LOneLedger.trivial_bound_insufficient
#print axioms A343099.LOneLedger.log_ten_lt
#print axioms A343099.LOneLedger.log_shape_insufficient
#print axioms A343099.LOneLedger.loneLower_of_sqrt_bound
#print axioms A343099.LOneLedger.chi_odd
#print axioms A343099.LOneLedger.chiAF_at_pred
