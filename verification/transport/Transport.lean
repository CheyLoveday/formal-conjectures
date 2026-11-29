/-
A343099 structural work package -- member m3, direction d5.

Transport layer of PT3 of
`erdos-code/docs/research/2026-11-29-a343099-completion/source/prime-transport/PROOF.md`:
from a norm-`p` eigenline congruence `α * β = r • β + p • δ` in the integral
Hamilton quaternions `ℍ[ℤ]`, extract the lifted integral element
`α' = star β * α * β / p` *without division*, and prove purity, the norm
identity, nonvanishing, the two structural identities and the coordinate
parity of PT3, plus the norm-two anticommuting quaternion.

No `sorry`, no axioms, no `native_decide`.
-/
import Mathlib

set_option linter.unusedSimpArgs false

namespace A343099.Transport

open Quaternion

variable {α β δ : Quaternion ℤ} {r p d : ℤ}

/-! ### 0. A small utility: cancellation by an integer scalar -/

/-- Multiplication by a nonzero integer is injective on `ℍ[ℤ]` (via the norm form). -/
theorem smul_eq_zero_of_ne_zero (hp : p ≠ 0) {z : Quaternion ℤ} (h : p • z = 0) : z = 0 := by
  have h2 : normSq (p • z) = 0 := by rw [h, map_zero]
  rw [normSq_smul] at h2
  rcases mul_eq_zero.mp h2 with h3 | h3
  · exact absurd h3 (pow_ne_zero 2 hp)
  · exact normSq_eq_zero.mp h3

/-! ### 1. Integrality: the exact division identity -/

/-- The lifted quaternion, in the integral form `r + conj β * δ`.
PT3 writes it as `α' = conj β * α * β / p`; `star_mul_mul_eq` proves that
this division is exact with quotient `lift r β δ`. -/
def lift (r : ℤ) (β δ : Quaternion ℤ) : Quaternion ℤ :=
  (r : Quaternion ℤ) + star β * δ

/-- **Integrality of the transport (PT3).** If `β` is an integral quaternion of
norm `p` and `α * β` lies in the eigenline of `α` with eigenvalue `r` modulo
`p` (i.e. `α * β = r • β + p • δ` for an integral `δ`), then the denominator
`p` in `star β * α * β / p` cancels exactly. -/
theorem star_mul_mul_eq (hN : normSq β = p) (h : α * β = r • β + p • δ) :
    star β * α * β = p • lift r β δ := by
  rw [mul_assoc, h, mul_add, mul_smul_comm, mul_smul_comm, star_mul_self, hN, lift, smul_add]
  congr 1
  rw [zsmul_eq_mul, zsmul_eq_mul]
  exact Int.cast_comm r (p : Quaternion ℤ)

/-- The same identity in multiplication form. -/
theorem transport_eq (hN : normSq β = p) (h : α * β = r • β + p • δ) :
    star β * α * β = (p : Quaternion ℤ) * ((r : Quaternion ℤ) + star β * δ) := by
  rw [star_mul_mul_eq hN h, lift, zsmul_eq_mul]

/-! ### 2. Purity of the transported element -/

/-- For pure `α`, the real part of `star β * α * β` vanishes, for *any* `β`.
(Coordinate computation: the real part is `-re β * <α,β> + <β, α × β>`, and the
cross product is orthogonal to `β`.) -/
theorem re_star_mul_mul_mul (hα : α.re = 0) : (star β * α * β).re = 0 := by
  simp only [Quaternion.re_mul, Quaternion.imI_mul, Quaternion.imJ_mul, Quaternion.imK_mul,
    Quaternion.re_star, Quaternion.imI_star, Quaternion.imJ_star, Quaternion.imK_star, hα]
  ring

/-- **The transported element is pure** (PT3), given that `α` is pure and `p ≠ 0`.
No purity hypothesis on `β` is needed. -/
theorem lift_re (hα : α.re = 0) (hN : normSq β = p) (h : α * β = r • β + p • δ)
    (hp : p ≠ 0) : (lift r β δ).re = 0 := by
  have h1 : (p • lift r β δ).re = 0 := by
    rw [← star_mul_mul_eq hN h]
    exact re_star_mul_mul_mul hα
  rw [re_smul] at h1
  exact (mul_eq_zero.mp h1).resolve_left hp

/-! ### 3. Norm of the transported element -/

/-- **Transport preserves the norm** (PT3): `normSq α' = normSq α`. -/
theorem lift_normSq (hN : normSq β = p) (h : α * β = r • β + p • δ) (hp : p ≠ 0) :
    normSq (lift r β δ) = normSq α := by
  have key : p ^ 2 * normSq (lift r β δ) = p ^ 2 * normSq α := by
    rw [← normSq_smul (r := p), ← star_mul_mul_eq hN h, map_mul, map_mul, normSq_star, hN]
    ring
  exact mul_left_cancel₀ (pow_ne_zero 2 hp) key

/-- The transported element is nonzero whenever `α ≠ 0`. -/
theorem lift_ne_zero (hN : normSq β = p) (h : α * β = r • β + p • δ) (hp : p ≠ 0)
    (hα : α ≠ 0) : lift r β δ ≠ 0 := by
  intro h0
  apply hα
  have h1 := lift_normSq (r := r) (δ := δ) hN h hp
  rw [h0, map_zero] at h1
  exact normSq_eq_zero.mp h1.symm

/-! ### 4. Structural identities of PT3 -/

/-- **PT3, first structural identity**: `α * β = β * α'`.
Holds for every integral `β` of norm `p`, without a purity hypothesis on `β`. -/
theorem mul_lift (hN : normSq β = p) (h : α * β = r • β + p • δ) :
    β * lift r β δ = α * β := by
  have hr : (r : Quaternion ℤ) = r • (1 : Quaternion ℤ) := by
    rw [zsmul_eq_mul, mul_one]
  rw [lift, hr, mul_add, mul_smul_comm, mul_one, ← mul_assoc, self_mul_star, hN, h]
  simp only [zsmul_eq_mul]
  abel

/-- **PT3, second structural identity**: `α' * conj β = conj β * α`. -/
theorem lift_mul_star (hN : normSq β = p) (h : α * β = r • β + p • δ) (hp : p ≠ 0) :
    lift r β δ * star β = star β * α := by
  have hp1 : (p : Quaternion ℤ) = p • (1 : Quaternion ℤ) := by
    rw [zsmul_eq_mul, mul_one]
  have key : p • (lift r β δ * star β) = p • (star β * α) := by
    calc p • (lift r β δ * star β)
        = p • lift r β δ * star β := (smul_mul_assoc p _ _).symm
      _ = (star β * α * β) * star β := by rw [star_mul_mul_eq hN h]
      _ = (star β * α) * (β * star β) := by rw [mul_assoc]
      _ = (star β * α) * (p : Quaternion ℤ) := by rw [self_mul_star, hN]; rfl
      _ = p • (star β * α) := by rw [hp1, mul_smul_comm, mul_one]
  have hsub : lift r β δ * star β - star β * α = 0 := by
    apply smul_eq_zero_of_ne_zero hp
    rw [smul_sub, key, sub_self]
  exact sub_eq_zero.mp hsub

/-! ### 5. Coordinates of a lifted element are odd for `d ≡ 3 mod 8` -/

/-- In `ZMod 8`, a square is `0`, `1` or `4`. -/
private lemma square_mod_eight (x : ZMod 8) : x ^ 2 = 0 ∨ x ^ 2 = 1 ∨ x ^ 2 = 4 := by
  fin_cases x <;> decide

private lemma odd_of_square_eq_one_mod_eight {x : ℤ} (hx : (x : ZMod 8) ^ 2 = 1) : Odd x := by
  by_contra hodd
  rw [Int.not_odd_iff_even, even_iff_two_dvd] at hodd
  obtain ⟨k, hk⟩ := hodd
  rw [hk] at hx
  push_cast at hx
  have heven : ∀ t : ZMod 8, (2 * t) ^ 2 = 0 ∨ (2 * t) ^ 2 = 4 := by decide
  have hk := heven (k : ZMod 8)
  rw [hx] at hk
  exact (by decide : ¬ ((1 : ZMod 8) = 0 ∨ (1 : ZMod 8) = 4)) hk

/-- **PT3, parity of the coordinates.** A sum of three integer squares equal to `8m + 3`
has all three entries odd (hence nonzero). -/
theorem odd_of_sum_sq_eq_eight_mul_add_three {x y z m : ℤ}
    (h : x ^ 2 + y ^ 2 + z ^ 2 = 8 * m + 3) : Odd x ∧ Odd y ∧ Odd z := by
  have hsum' : (x : ZMod 8) ^ 2 + (y : ZMod 8) ^ 2 + (z : ZMod 8) ^ 2 = 3 := by
    have hc := congrArg (fun t : ℤ => (t : ZMod 8)) h
    push_cast at hc
    have h8 : (8 : ZMod 8) = 0 := by decide
    simpa [h8] using hc
  have hone : (x : ZMod 8) ^ 2 = 1 ∧ (y : ZMod 8) ^ 2 = 1 ∧ (z : ZMod 8) ^ 2 = 1 := by
    rcases square_mod_eight (x : ZMod 8) with hx | hx | hx <;>
      rcases square_mod_eight (y : ZMod 8) with hy | hy | hy <;>
      rcases square_mod_eight (z : ZMod 8) with hz | hz | hz
    all_goals rw [hx, hy, hz] at hsum' ⊢
    all_goals revert hsum'
    all_goals decide
  obtain ⟨hx, hy, hz⟩ := hone
  exact ⟨odd_of_square_eq_one_mod_eight hx, odd_of_square_eq_one_mod_eight hy,
    odd_of_square_eq_one_mod_eight hz⟩

/-- **PT3, coordinate parity of the transported element.** If `normSq α = 8m+3` and
`α` is pure, the lifted element is pure with all three imaginary coordinates odd. -/
theorem lift_odd_coords (hα : α.re = 0) (hN : normSq β = p) (h : α * β = r • β + p • δ)
    (hp : p ≠ 0) {m : ℤ} (hd : normSq α = 8 * m + 3) :
    Odd (lift r β δ).imI ∧ Odd (lift r β δ).imJ ∧ Odd (lift r β δ).imK := by
  have hre := lift_re hα hN h hp
  have hn := lift_normSq (r := r) (δ := δ) hN h hp
  rw [hd, Quaternion.normSq_def', hre] at hn
  refine odd_of_sum_sq_eq_eight_mul_add_three (x := (lift r β δ).imI)
    (y := (lift r β δ).imJ) (z := (lift r β δ).imK) (m := m) ?_
  rw [← hn]
  ring

/-! ### 6. The norm-two anticommuting quaternion -/

/-- For pure integer quaternions, the product identity underlying anticommutation. -/
theorem mk_pure_mul_add (a b c x y z : ℤ) :
    (⟨0, a, b, c⟩ : Quaternion ℤ) * ⟨0, x, y, z⟩ + ⟨0, x, y, z⟩ * ⟨0, a, b, c⟩ =
      ⟨-2 * (a * x + b * y + c * z), 0, 0, 0⟩ := by
  ext <;> simp [Quaternion.re_mul, Quaternion.imI_mul, Quaternion.imJ_mul, Quaternion.imK_mul] <;>
    ring

/-- Two pure integral quaternions with orthogonal imaginary parts anticommute. -/
theorem anticommute_of_pure_of_dot {v σ : Quaternion ℤ} (hv : v.re = 0) (hσ : σ.re = 0)
    (hdot : v.imI * σ.imI + v.imJ * σ.imJ + v.imK * σ.imK = 0) : v * σ + σ * v = 0 := by
  have hv' : v = ⟨0, v.imI, v.imJ, v.imK⟩ := by ext <;> simp [hv]
  have hσ' : σ = ⟨0, σ.imI, σ.imJ, σ.imK⟩ := by ext <;> simp [hσ]
  rw [hv', hσ', mk_pure_mul_add, hdot, mul_zero]
  rfl

/-- `x ^ 2 = y ^ 2` over `ℤ` gives `x = y` or `x = -y`. -/
lemma eq_or_eq_neg_of_sq_eq_sq {x y : ℤ} (h : x ^ 2 = y ^ 2) : x = y ∨ x = -y := by
  have h' : (x - y) * (x + y) = 0 := by linear_combination h
  rcases mul_eq_zero.mp h' with h1 | h1
  · exact Or.inl (by linarith)
  · exact Or.inr (by linarith)

/-- **PT3, the norm-two quaternion.** If two imaginary coordinates of the pure integral
quaternion `σ` have equal squares, there is a pure integral `v` with `normSq v = 2` and
`v * σ + σ * v = 0`. This is the `u`-analogue used in PT4. -/
theorem exists_norm_two_anticommuting {σ : Quaternion ℤ} (hσ : σ.re = 0)
    (h : σ.imI ^ 2 = σ.imJ ^ 2 ∨ σ.imJ ^ 2 = σ.imK ^ 2 ∨ σ.imI ^ 2 = σ.imK ^ 2) :
    ∃ v : Quaternion ℤ, v.re = 0 ∧ normSq v = 2 ∧ v * σ + σ * v = 0 := by
  rcases h with hxy | hyz | hxz
  · rcases eq_or_eq_neg_of_sq_eq_sq hxy with hxy | hxy
    · have hdot : (1 : ℤ) * σ.imI + (-1) * σ.imJ + 0 * σ.imK = 0 := by rw [hxy]; ring
      refine ⟨⟨0, 1, -1, 0⟩, rfl, ?_, anticommute_of_pure_of_dot rfl hσ hdot⟩
      rw [Quaternion.normSq_def']
      norm_num
    · have hdot : (1 : ℤ) * σ.imI + 1 * σ.imJ + 0 * σ.imK = 0 := by rw [hxy]; ring
      refine ⟨⟨0, 1, 1, 0⟩, rfl, ?_, anticommute_of_pure_of_dot rfl hσ hdot⟩
      rw [Quaternion.normSq_def']
      norm_num
  · rcases eq_or_eq_neg_of_sq_eq_sq hyz with hyz | hyz
    · have hdot : (0 : ℤ) * σ.imI + 1 * σ.imJ + (-1) * σ.imK = 0 := by rw [hyz]; ring
      refine ⟨⟨0, 0, 1, -1⟩, rfl, ?_, anticommute_of_pure_of_dot rfl hσ hdot⟩
      rw [Quaternion.normSq_def']
      norm_num
    · have hdot : (0 : ℤ) * σ.imI + 1 * σ.imJ + 1 * σ.imK = 0 := by rw [hyz]; ring
      refine ⟨⟨0, 0, 1, 1⟩, rfl, ?_, anticommute_of_pure_of_dot rfl hσ hdot⟩
      rw [Quaternion.normSq_def']
      norm_num
  · rcases eq_or_eq_neg_of_sq_eq_sq hxz with hxz | hxz
    · have hdot : (1 : ℤ) * σ.imI + 0 * σ.imJ + (-1) * σ.imK = 0 := by rw [hxz]; ring
      refine ⟨⟨0, 1, 0, -1⟩, rfl, ?_, anticommute_of_pure_of_dot rfl hσ hdot⟩
      rw [Quaternion.normSq_def']
      norm_num
    · have hdot : (1 : ℤ) * σ.imI + 0 * σ.imJ + 1 * σ.imK = 0 := by rw [hxz]; ring
      refine ⟨⟨0, 1, 0, 1⟩, rfl, ?_, anticommute_of_pure_of_dot rfl hσ hdot⟩
      rw [Quaternion.normSq_def']
      norm_num

/-! ### 7. The PT1 seed as a special case: `u = i - j` anticommutes with `a i + a j + b k` -/

/-- **PT1 control.** For the primitive seed `α = a i + a j + b k` of `d = 2a² + b²`, the
pure norm-two quaternion `u = i - j` anticommutes with `α`. -/
theorem seed_anticommutes (a b : ℤ) :
    (⟨0, 1, -1, 0⟩ : Quaternion ℤ) * ⟨0, a, a, b⟩ + ⟨0, a, a, b⟩ * ⟨0, 1, -1, 0⟩ = 0 := by
  have hdot : (1 : ℤ) * a + (-1) * a + 0 * b = 0 := by ring
  exact anticommute_of_pure_of_dot rfl rfl hdot

/-- The seed has pure norm `d = 2a² + b²`. -/
theorem seed_normSq (a b : ℤ) :
    normSq (⟨0, a, a, b⟩ : Quaternion ℤ) = 2 * a ^ 2 + b ^ 2 := by
  rw [Quaternion.normSq_def']
  ring

/-! ### 8. Adverse control: the congruence hypothesis is not removable -/

/-- The concrete value of the control transport: `star β * α * β = -i + 2j + 2k`. -/
theorem control_value :
    star (⟨0, 1, 1, 1⟩ : Quaternion ℤ) * (⟨0, 1, 0, 0⟩ : Quaternion ℤ) * ⟨0, 1, 1, 1⟩ =
      ⟨0, -1, 2, 2⟩ := by
  ext <;> simp [Quaternion.re_mul, Quaternion.imI_mul, Quaternion.imJ_mul, Quaternion.imK_mul,
    Quaternion.re_star, Quaternion.imI_star, Quaternion.imJ_star, Quaternion.imK_star]

/-- **Adverse control.** Without the eigenline congruence `α * β = r • β + p • δ` the
transport quotient is *not* integral: for `α = i` and `β = i + j + k` (so `normSq β = 3`)
one has `star β * α * β = -i + 2 j + 2 k`, which is not divisible by `3` inside `ℍ[ℤ]`.
This is exactly why PT3 needs PT2. -/
theorem transport_not_integral_without_congruence :
    ¬ ∃ γ : Quaternion ℤ, 3 • γ = ⟨0, -1, 2, 2⟩ := by
  rintro ⟨γ, hγ⟩
  have hR : (⟨0, -1, 2, 2⟩ : Quaternion ℤ).imI = -1 := rfl
  have h : (3 • γ).imI = -1 := by rw [hγ]
  rw [Quaternion.imI_smul] at h
  norm_num at h
  omega

/-! ### 9. Capstone: the full PT3 output in one statement -/

/-- **PT3 capstone.** Let `α` be a pure integral quaternion of norm `d = 8m+3` (the
transported seed of PT1), `p ≠ 0`, and let `β` be an integral quaternion of norm `p`
whose product with `α` lies in the `r`-eigenline modulo `p`. Then there is an integral
pure quaternion `α'` with

* `star β * α * β = p • α'` (the division `conj β * α * β / p` is exact),
* `normSq α' = d`,
* all three imaginary coordinates of `α'` odd (hence nonzero),
* `β * α' = α * β` and `α' * conj β = conj β * α`.

This is PT3 of `source/prime-transport/PROOF.md`, checked. -/
theorem transport_capstone (hα : α.re = 0) (hN : normSq β = p)
    (h : α * β = r • β + p • δ) (hp : p ≠ 0) {m : ℤ} (hd : normSq α = 8 * m + 3) :
    ∃ α' : Quaternion ℤ, star β * α * β = p • α' ∧ α'.re = 0 ∧ normSq α' = 8 * m + 3 ∧
      Odd α'.imI ∧ Odd α'.imJ ∧ Odd α'.imK ∧ β * α' = α * β ∧ α' * star β = star β * α := by
  have hre := lift_re hα hN h hp
  have hn := lift_normSq (r := r) (δ := δ) hN h hp
  obtain ⟨o1, o2, o3⟩ := lift_odd_coords hα hN h hp hd
  exact ⟨lift r β δ, star_mul_mul_eq hN h, hre, by rw [hn, hd],
    o1, o2, o3, mul_lift hN h, lift_mul_star hN h hp⟩

/-- **PT3 for bad `d`.** If moreover the three coordinates of the lifted element have a
repeated square (which badness of `d`, i.e. absence of three pairwise distinct positive
odd squares, forces), then there is a pure integral norm-two `v` anticommuting with `α'`.
This supplies the `v` of PT4. -/
theorem transport_bad (hα : α.re = 0) (hN : normSq β = p)
    (h : α * β = r • β + p • δ) (hp : p ≠ 0) {m : ℤ} (hd : normSq α = 8 * m + 3)
    (hrep : (lift r β δ).imI ^ 2 = (lift r β δ).imJ ^ 2 ∨
      (lift r β δ).imJ ^ 2 = (lift r β δ).imK ^ 2 ∨
      (lift r β δ).imI ^ 2 = (lift r β δ).imK ^ 2) :
    (lift r β δ).re = 0 ∧ normSq (lift r β δ) = 8 * m + 3 ∧
      ∃ v : Quaternion ℤ, v.re = 0 ∧ normSq v = 2 ∧ v * lift r β δ + lift r β δ * v = 0 := by
  refine ⟨lift_re hα hN h hp, ?_, exists_norm_two_anticommuting (lift_re hα hN h hp) hrep⟩
  rw [lift_normSq (r := r) (δ := δ) hN h hp, hd]

/-! ### 10. Non-vacuity: a concrete norm-`p` eigenline lift -/

/-- **Non-vacuity control.** The hypotheses of the transport are satisfiable with genuine
integer data: `α = i`, `β = 2j + k` (so `normSq β = 5`), `r = 2`, `δ = -j` satisfy the
eigenline congruence for `p = 5` (`r² = 4 ≡ -1 = -normSq α mod 5`). -/
theorem lift_instance_congruence :
    (⟨0, 1, 0, 0⟩ : Quaternion ℤ) * ⟨0, 0, 2, 1⟩ = (2 : ℤ) • (⟨0, 0, 2, 1⟩ : Quaternion ℤ)
      + (5 : ℤ) • (⟨0, 0, -1, 0⟩ : Quaternion ℤ) := by
  ext <;> simp [Quaternion.re_mul, Quaternion.imI_mul, Quaternion.imJ_mul, Quaternion.imK_mul]

/-- The transported element of the instance, computed exactly: it is `-α` (the eigenline
is only defined up to sign, and PT3 makes no claim about which sign appears). -/
theorem lift_instance_value :
    lift 2 (⟨0, 0, 2, 1⟩ : Quaternion ℤ) ⟨0, 0, -1, 0⟩ = ⟨0, -1, 0, 0⟩ := by
  have h2 : ((2 : ℤ) : Quaternion ℤ) = ⟨2, 0, 0, 0⟩ := rfl
  rw [lift, h2]
  ext <;> simp [Quaternion.re_mul, Quaternion.imI_mul, Quaternion.imJ_mul, Quaternion.imK_mul,
    Quaternion.re_star, Quaternion.imI_star, Quaternion.imJ_star, Quaternion.imK_star]


/-! ### 11. Badness forces a repeated square -/

/-- Negation of "`d` is a sum of three pairwise distinct positive odd squares"
(the `Bad` predicate of the OEIS comment for `d ≡ 3 mod 8`). -/
def NotThreeDistinctOddSquares (d : ℤ) : Prop :=
  ¬ ∃ a b c : ℤ, 0 < a ∧ 0 < b ∧ 0 < c ∧ Odd a ∧ Odd b ∧ Odd c ∧
    a ≠ b ∧ b ≠ c ∧ a ≠ c ∧ a ^ 2 + b ^ 2 + c ^ 2 = d

/-- **Badness gives a repeated square.** If `d` is not a sum of three pairwise distinct
positive odd squares and `x² + y² + z² = d` with `x, y, z` odd, then two of the squares
coincide. -/
theorem repeated_square_of_not_three_distinct {d : ℤ} (hbad : NotThreeDistinctOddSquares d)
    {x y z : ℤ} (hx : Odd x) (hy : Odd y) (hz : Odd z) (hsum : x ^ 2 + y ^ 2 + z ^ 2 = d) :
    x ^ 2 = y ^ 2 ∨ y ^ 2 = z ^ 2 ∨ x ^ 2 = z ^ 2 := by
  by_contra hcon
  push_neg at hcon
  obtain ⟨hxy, hyz, hxz⟩ := hcon
  have hne : ∀ t : ℤ, Odd t → t ≠ 0 := by
    intro t ht h0
    rw [h0] at ht
    exact (by decide : ¬ Odd (0 : ℤ)) ht
  have hsign : ∀ t : ℤ, Odd t → ∃ a : ℤ, 0 < a ∧ Odd a ∧ a ^ 2 = t ^ 2 := by
    intro t ht
    rcases lt_or_gt_of_ne (hne t ht) with hneg | hpos
    · exact ⟨-t, by linarith, ht.neg, by ring⟩
    · exact ⟨t, hpos, ht, rfl⟩
  obtain ⟨a, ha, hao, hasq⟩ := hsign x hx
  obtain ⟨b, hb, hbo, hbsq⟩ := hsign y hy
  obtain ⟨c, hc, hco, hcsq⟩ := hsign z hz
  refine hbad ⟨a, b, c, ha, hb, hc, hao, hbo, hco, ?_, ?_, ?_, ?_⟩
  · intro h; exact hxy (by rw [← hasq, ← hbsq, h])
  · intro h; exact hyz (by rw [← hbsq, ← hcsq, h])
  · intro h; exact hxz (by rw [← hasq, ← hcsq, h])
  · rw [hasq, hbsq, hcsq]; exact hsum

/-- **PT3 for bad `d`, unconditional.** If `d = 8m+3` is not a sum of three pairwise
distinct positive odd squares, then the transported element carries a pure integral
norm-two quaternion `v` anticommuting with it — the `v` that PT4 consumes. -/
theorem transport_bad' (hα : α.re = 0) (hN : normSq β = p)
    (h : α * β = r • β + p • δ) (hp : p ≠ 0) {m : ℤ} (hd : normSq α = 8 * m + 3)
    (hbad : NotThreeDistinctOddSquares (8 * m + 3)) :
    (lift r β δ).re = 0 ∧ normSq (lift r β δ) = 8 * m + 3 ∧
      ∃ v : Quaternion ℤ, v.re = 0 ∧ normSq v = 2 ∧
        v * lift r β δ + lift r β δ * v = 0 := by
  have hre := lift_re hα hN h hp
  obtain ⟨o1, o2, o3⟩ := lift_odd_coords hα hN h hp hd
  have hn := lift_normSq (r := r) (δ := δ) hN h hp
  rw [hd] at hn
  have hsum : (lift r β δ).imI ^ 2 + (lift r β δ).imJ ^ 2 + (lift r β δ).imK ^ 2
      = 8 * m + 3 := by
    rw [Quaternion.normSq_def', hre] at hn
    rw [← hn]
    ring
  exact ⟨hre, hn, exists_norm_two_anticommuting hre
    (repeated_square_of_not_three_distinct hbad o1 o2 o3 hsum)⟩


/-! ### 12. End-to-end control: `d = 11` (bad), `p = 3`, `r = 1`

Seed `α = i + j + 3k` has `normSq α = 11` (`11 = 2·1² + 3²`, `11 ≡ 3 mod 8`, and `11`
is not a sum of three pairwise distinct positive odd squares since `1 + 9 + 25 > 11`).
The split prime `p = 3` has `r = 1` with `r² = 1 ≡ -11 (mod 3)`. -/

/-- PT2 output for the control: `β = -i + j - k` has norm `3` and lies in the
`1`-eigenline of `α = i + j + 3k` modulo `3`. -/
theorem d11_congruence :
    (⟨0, 1, 1, 3⟩ : Quaternion ℤ) * ⟨0, -1, 1, -1⟩
      = (1 : ℤ) • (⟨0, -1, 1, -1⟩ : Quaternion ℤ)
        + (3 : ℤ) • (⟨1, -1, -1, 1⟩ : Quaternion ℤ) := by
  ext <;> simp [Quaternion.re_mul, Quaternion.imI_mul, Quaternion.imJ_mul, Quaternion.imK_mul]

theorem d11_beta_norm : normSq (⟨0, -1, 1, -1⟩ : Quaternion ℤ) = 3 := by
  rw [Quaternion.normSq_def']
  norm_num

theorem d11_alpha_norm : normSq (⟨0, 1, 1, 3⟩ : Quaternion ℤ) = 11 := by
  rw [Quaternion.normSq_def']
  norm_num

/-- PT3 output for the control: the transported element is `i - 3j - k`, of norm `11`. -/
theorem d11_lift_value :
    lift 1 (⟨0, -1, 1, -1⟩ : Quaternion ℤ) ⟨1, -1, -1, 1⟩ = ⟨0, 1, -3, -1⟩ := by
  have h1 : ((1 : ℤ) : Quaternion ℤ) = ⟨1, 0, 0, 0⟩ := rfl
  rw [lift, h1]
  ext <;> simp [Quaternion.re_mul, Quaternion.imI_mul, Quaternion.imJ_mul, Quaternion.imK_mul,
    Quaternion.re_star, Quaternion.imI_star, Quaternion.imJ_star, Quaternion.imK_star]

/-- The exact division for the control. -/
theorem d11_transport :
    star (⟨0, -1, 1, -1⟩ : Quaternion ℤ) * (⟨0, 1, 1, 3⟩ : Quaternion ℤ) * ⟨0, -1, 1, -1⟩
      = 3 • (⟨0, 1, -3, -1⟩ : Quaternion ℤ) :=
  star_mul_mul_eq d11_beta_norm d11_congruence

/-- The transported element of the control has norm `11` and is pure. -/
theorem d11_lift_norm : normSq (⟨0, 1, -3, -1⟩ : Quaternion ℤ) = 11 := by
  rw [Quaternion.normSq_def']
  norm_num

/-- The PT4 input for the control: `v = i + k` is a pure norm-two quaternion
anticommuting with the transported element `i - 3j - k`. -/
theorem d11_v :
    (⟨0, 1, 0, 1⟩ : Quaternion ℤ) * ⟨0, 1, -3, -1⟩
        + ⟨0, 1, -3, -1⟩ * (⟨0, 1, 0, 1⟩ : Quaternion ℤ) = 0 := by
  have hdot : (1 : ℤ) * 1 + 0 * (-3) + 1 * (-1) = 0 := by norm_num
  exact anticommute_of_pure_of_dot rfl rfl hdot

/-- The same `v` obtained from the general bad-case theorem. -/
theorem d11_v_via_theorem :
    (⟨0, 1, 0, 1⟩ : Quaternion ℤ).re = 0 ∧ normSq (⟨0, 1, 0, 1⟩ : Quaternion ℤ) = 2 ∧
      (⟨0, 1, 0, 1⟩ : Quaternion ℤ) * ⟨0, 1, -3, -1⟩
        + ⟨0, 1, -3, -1⟩ * (⟨0, 1, 0, 1⟩ : Quaternion ℤ) = 0 :=
  ⟨rfl, by rw [Quaternion.normSq_def']; norm_num, d11_v⟩


/-! ### 13. The PT4 element: conjugation sandwich commuting with `α` -/

/-- **PT4 element, norm.** If `normSq u = 2`, `normSq v = 2` and `normSq β = p`, then the
integral quaternion `G = conj u * β * v * conj β` of PT4 has `normSq G = 4p²`. -/
theorem pt4_element_normSq {u v β : Quaternion ℤ} {p : ℤ} (hNu : normSq u = 2)
    (hNv : normSq v = 2) (hN : normSq β = p) :
    normSq (star u * β * v * star β) = 4 * p ^ 2 := by
  rw [map_mul, map_mul, map_mul, normSq_star, normSq_star, hNu, hNv, hN]
  ring

/-- **PT4 element, commutation.** Let `α` be the pure seed, `u` a pure integral quaternion
anticommuting with `α`, `β` a norm-`p` eigenline element with transport `α' = lift r β δ`,
and `v` a pure integral quaternion anticommuting with `α'`. Then the integral quaternion
`G = conj u * β * v * conj β` commutes with `α`.

Both sign changes come from anticommutation; `β * α' = α * β` and `α' * conj β = conj β * α`
are the transport identities. -/
theorem pt4_element_commutes {α u v : Quaternion ℤ} {r p : ℤ} (δ : Quaternion ℤ)
    (hu : u.re = 0) (hN : normSq β = p) (h : α * β = r • β + p • δ) (hp : p ≠ 0)
    (huα : u * α + α * u = 0) (hvα' : v * lift r β δ + lift r β δ * v = 0) :
    α * (star u * β * v * star β) = (star u * β * v * star β) * α := by
  have hαu : α * star u = -(star u * α) := by
    have hsu : star u = -u := (Quaternion.star_eq_neg).mpr hu
    have h1 : α * u = -(u * α) := (eq_neg_iff_add_eq_zero).mpr (by rw [add_comm]; exact huα)
    rw [hsu, mul_neg, neg_mul, neg_neg, h1, neg_neg]
  have hβL : β * lift r β δ = α * β := mul_lift hN h
  have hLβ : lift r β δ * star β = star β * α := lift_mul_star hN h hp
  have hvL : v * lift r β δ = -(lift r β δ * v) := (eq_neg_iff_add_eq_zero).mpr hvα'
  have hvL' : lift r β δ * v = -(v * lift r β δ) := by rw [hvL, neg_neg]
  have hP : α * (β * (v * star β)) = -((β * (v * star β)) * α) := by
    calc α * (β * (v * star β))
        = (α * β) * (v * star β) := (mul_assoc α β (v * star β)).symm
      _ = (β * lift r β δ) * (v * star β) := by rw [hβL]
      _ = β * (lift r β δ * (v * star β)) := mul_assoc β (lift r β δ) (v * star β)
      _ = β * ((lift r β δ * v) * star β) := by rw [mul_assoc (lift r β δ) v (star β)]
      _ = β * ((-(v * lift r β δ)) * star β) := by rw [hvL']
      _ = β * (-((v * lift r β δ) * star β)) := by rw [neg_mul]
      _ = -(β * ((v * lift r β δ) * star β)) := by rw [mul_neg]
      _ = -(β * (v * (lift r β δ * star β))) := by rw [mul_assoc v (lift r β δ) (star β)]
      _ = -(β * (v * (star β * α))) := by rw [hLβ]
      _ = -((β * (v * star β)) * α) := by
            rw [← mul_assoc β v (star β * α), ← mul_assoc (β * v) (star β) α,
              ← mul_assoc β v (star β)]
  have hG : α * (star u * (β * (v * star β))) = star u * (β * (v * star β)) * α := by
    calc α * (star u * (β * (v * star β)))
        = (α * star u) * (β * (v * star β)) := (mul_assoc α (star u) _).symm
      _ = (-(star u * α)) * (β * (v * star β)) := by rw [hαu]
      _ = -(star u * (α * (β * (v * star β)))) := by rw [neg_mul, mul_assoc]
      _ = -(star u * (-((β * (v * star β)) * α))) := by rw [hP]
      _ = -(-(star u * ((β * (v * star β)) * α))) := by rw [mul_neg]
      _ = star u * ((β * (v * star β)) * α) := by rw [neg_neg]
      _ = (star u * (β * (v * star β))) * α := (mul_assoc (star u) (β * (v * star β)) α).symm
  have h1 : (star u * β * v * star β : Quaternion ℤ) = star u * (β * (v * star β)) := by
    rw [mul_assoc (star u * β) v (star β), mul_assoc (star u) β (v * star β)]
  rw [h1]
  exact hG


/-- The PT4 element of the control `d = 11`, `p = 3`:
`G = conj u * β * v * conj β` with `u = i - j`, `β = -i + j - k`, `v = i + k`. -/
theorem d11_pt4_element_norm :
    normSq (star (⟨0, 1, -1, 0⟩ : Quaternion ℤ) * (⟨0, -1, 1, -1⟩ : Quaternion ℤ)
        * (⟨0, 1, 0, 1⟩ : Quaternion ℤ) * star (⟨0, -1, 1, -1⟩ : Quaternion ℤ)) = 36 := by
  rw [pt4_element_normSq (u := ⟨0, 1, -1, 0⟩) (v := ⟨0, 1, 0, 1⟩) (β := ⟨0, -1, 1, -1⟩) (p := 3)
    (by rw [Quaternion.normSq_def']; norm_num) (by rw [Quaternion.normSq_def']; norm_num)
    d11_beta_norm]
  norm_num

/-- The PT4 element of the control commutes with the seed `α = i + j + 3k`. -/
theorem d11_pt4_commutes :
    (⟨0, 1, 1, 3⟩ : Quaternion ℤ) * (star (⟨0, 1, -1, 0⟩ : Quaternion ℤ)
        * (⟨0, -1, 1, -1⟩ : Quaternion ℤ) * (⟨0, 1, 0, 1⟩ : Quaternion ℤ)
        * star (⟨0, -1, 1, -1⟩ : Quaternion ℤ)) =
      (star (⟨0, 1, -1, 0⟩ : Quaternion ℤ) * (⟨0, -1, 1, -1⟩ : Quaternion ℤ)
        * (⟨0, 1, 0, 1⟩ : Quaternion ℤ) * star (⟨0, -1, 1, -1⟩ : Quaternion ℤ))
        * (⟨0, 1, 1, 3⟩ : Quaternion ℤ) := by
  refine pt4_element_commutes (α := ⟨0, 1, 1, 3⟩) (u := ⟨0, 1, -1, 0⟩)
    (v := ⟨0, 1, 0, 1⟩) (β := ⟨0, -1, 1, -1⟩) (r := 1) (p := 3) ⟨1, -1, -1, 1⟩
    rfl d11_beta_norm d11_congruence (by norm_num) ?_ ?_
  · have hdot : (1 : ℤ) * 1 + (-1) * 1 + 0 * 3 = 0 := by norm_num
    exact anticommute_of_pure_of_dot rfl rfl hdot
  · have hdot : (1 : ℤ) * 1 + 0 * (-3) + 1 * (-1) = 0 := by norm_num
    have hv : (⟨0, 1, 0, 1⟩ : Quaternion ℤ) * ⟨0, 1, -3, -1⟩
        + ⟨0, 1, -3, -1⟩ * (⟨0, 1, 0, 1⟩ : Quaternion ℤ) = 0 :=
      anticommute_of_pure_of_dot rfl rfl hdot
    rw [d11_lift_value]
    exact hv

end A343099.Transport

/-! ### Axiom audit (no `sorry`, no extra axioms) -/

#print axioms A343099.Transport.transport_capstone
#print axioms A343099.Transport.transport_bad
#print axioms A343099.Transport.star_mul_mul_eq
#print axioms A343099.Transport.lift_normSq
#print axioms A343099.Transport.transport_not_integral_without_congruence
#print axioms A343099.Transport.odd_of_sum_sq_eq_eight_mul_add_three
#print axioms A343099.Transport.transport_bad'
#print axioms A343099.Transport.repeated_square_of_not_three_distinct
#print axioms A343099.Transport.d11_transport
#print axioms A343099.Transport.d11_v
#print axioms A343099.Transport.pt4_element_commutes
#print axioms A343099.Transport.pt4_element_normSq
#print axioms A343099.Transport.d11_pt4_commutes
