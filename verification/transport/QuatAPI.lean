/-
M6: verified quaternion API lock-down + adverse controls, for the A343099
prime-transport work package.  Compiled, `sorry`-free, `native_decide`-free.
-/
import Mathlib.Algebra.Quaternion
import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.Field.ZMod
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NoncommRing

set_option linter.unusedVariables false

open scoped Quaternion
open Quaternion

namespace M6

/-- `QuaternionAlgebra` carries no derived `DecidableEq`; this is the working test. -/
theorem quat_ne_zero_of_imI_ne {R : Type*} [CommRing R] {x : ℍ[R]} (h : x.imI ≠ 0) : x ≠ 0 :=
  fun hh => h (by rw [hh]; simp)

/-! ### 0. Adverse control: `normSq x = 0` does NOT imply `x = 0` over a finite field.

Mathlib's `Quaternion.normSq_eq_zero` carries `[LinearOrder R] [IsStrictOrderedRing R]`,
so it is unavailable for `R = ZMod p`.  The blanket implication is false there. -/

/-- The computed norm in the worked examples. -/
theorem mod3_normSq_ijk : Quaternion.normSq (⟨0, 1, 1, 1⟩ : ℍ[ZMod 3]) = 0 := by
  rw [Quaternion.normSq_def']; decide

theorem mod5_normSq_i2j : Quaternion.normSq (⟨0, 1, 2, 0⟩ : ℍ[ZMod 5]) = 0 := by
  rw [Quaternion.normSq_def']; decide

/-- Over `ZMod 3`, `i + j + k` is a nonzero quaternion of norm `0`. -/
theorem mod3_zero_norm :
    ∃ x : ℍ[ZMod 3], x ≠ 0 ∧ Quaternion.normSq x = 0 :=
  ⟨⟨0, 1, 1, 1⟩, quat_ne_zero_of_imI_ne (by decide), mod3_normSq_ijk⟩

/-- Over `ZMod 5`, `i + 2j` is a nonzero quaternion of norm `0`. -/
theorem mod5_zero_norm :
    ∃ x : ℍ[ZMod 5], x ≠ 0 ∧ Quaternion.normSq x = 0 :=
  ⟨⟨0, 1, 2, 0⟩, quat_ne_zero_of_imI_ne (by decide), mod5_normSq_i2j⟩

/-- Over `ZMod 3` the zero-norm element is an explicit two-sided zero divisor:
`x * star x = 0` with `x ≠ 0` and `star x ≠ 0`.  So `ℍ[ZMod 3]` has no inverse for `x`
and admits no cancellation; no argument may use `x⁻¹` or `x * y = 0 → x = 0`. -/
theorem mod3_zero_divisor :
    ∃ x : ℍ[ZMod 3], x ≠ 0 ∧ star x ≠ 0 ∧ x * star x = 0 := by
  refine ⟨⟨0, 1, 1, 1⟩, quat_ne_zero_of_imI_ne (by decide),
    quat_ne_zero_of_imI_ne (by decide), ?_⟩
  rw [Quaternion.self_mul_star, mod3_normSq_ijk]
  simp

/-- The blanket finite-field implication is refuted; do not reuse it. -/
theorem not_forall_normSq_eq_zero :
    ¬ (∀ (p : ℕ) [Fact p.Prime] (x : ℍ[ZMod p]), Quaternion.normSq x = 0 → x = 0) := by
  intro h
  obtain ⟨x, hx0, hxn⟩ := mod3_zero_norm
  exact hx0 (h 3 x hxn)

/-! ### 1. Usable replacement for `Quaternion.star_eq_neg`.

`Quaternion.star_eq_neg` needs `[NoZeroDivisors R] [CharZero R]`, so it is unusable over
`ZMod p`.  The only real ingredient is that `2` be cancellable. -/

/-- Purity test valid whenever `2` is cancellable (e.g. `ℤ`, `ℚ`, `ZMod p` for odd `p`). -/
theorem star_eq_neg_iff_re_eq_zero {R : Type*} [CommRing R] (h2 : ∀ y : R, 2 * y = 0 → y = 0)
    {x : ℍ[R]} : star x = -x ↔ x.re = 0 := by
  constructor
  · intro h
    have hc := congrArg (fun q : ℍ[R] => q.re) h
    simp only [Quaternion.re_star, Quaternion.re_neg] at hc
    have : 2 * x.re = 0 := by linear_combination hc
    exact h2 _ this
  · intro h
    ext <;> simp [h]

/-- `2` is cancellable in every odd prime field. -/
theorem two_cancel_zmod (p : ℕ) [hp : Fact p.Prime] (hp2 : p ≠ 2)
    (y : ZMod p) (hy : 2 * y = 0) : y = 0 := by
  have h2 : (2 : ZMod p) ≠ 0 := by
    intro h
    have hdvd : p ∣ 2 := (ZMod.natCast_eq_zero_iff 2 p).mp h
    have hle : p ≤ 2 := Nat.le_of_dvd (by norm_num) hdvd
    have hge : 2 ≤ p := hp.out.two_le
    exact hp2 (Nat.le_antisymm hle hge)
  exact (mul_eq_zero.mp hy).resolve_left h2

/-! ### 2. The seed quaternion algebra: `α = a i + a j + b k`, `u = i - j`.

Everything here is over an arbitrary commutative ring `R`, so it specialises to
`R = ℤ` (integral Hurwitz-free coordinates), `R = ℚ`, and `R = ZMod p`. -/

section Seed
variable {R : Type*} [CommRing R]

/-- The pure quaternion `α = a·i + a·j + b·k` of the `d = 2a² + b²` seed. -/
def sAlpha (a b : R) : ℍ[R] := ⟨0, a, a, b⟩

/-- The pure quaternion `u = i - j`, `u² = -2`. -/
def sU : ℍ[R] := ⟨0, 1, -1, 0⟩

@[simp] theorem sAlpha_re (a b : R) : (sAlpha a b : ℍ[R]).re = 0 := rfl
@[simp] theorem sAlpha_imI (a b : R) : (sAlpha a b : ℍ[R]).imI = a := rfl
@[simp] theorem sAlpha_imJ (a b : R) : (sAlpha a b : ℍ[R]).imJ = a := rfl
@[simp] theorem sAlpha_imK (a b : R) : (sAlpha a b : ℍ[R]).imK = b := rfl
@[simp] theorem sU_re : (sU : ℍ[R]).re = 0 := rfl
@[simp] theorem sU_imI : (sU : ℍ[R]).imI = 1 := rfl
@[simp] theorem sU_imJ : (sU : ℍ[R]).imJ = -1 := rfl
@[simp] theorem sU_imK : (sU : ℍ[R]).imK = 0 := rfl

/-- Coordinate kit for `α`. -/
macro "alpha_simp" : tactic =>
  `(tactic| simp only [Quaternion.re_mul, Quaternion.imI_mul, Quaternion.imJ_mul,
      Quaternion.imK_mul, sAlpha_re, sAlpha_imI, sAlpha_imJ, sAlpha_imK,
      Quaternion.re_neg, Quaternion.imI_neg, Quaternion.imJ_neg, Quaternion.imK_neg,
      Quaternion.re_add, Quaternion.imI_add, Quaternion.imJ_add, Quaternion.imK_add,
      Quaternion.re_coe, Quaternion.imI_coe, Quaternion.imJ_coe, Quaternion.imK_coe])

/-- Coordinate kit for `u`. -/
macro "unu_simp" : tactic =>
  `(tactic| simp only [Quaternion.re_mul, Quaternion.imI_mul, Quaternion.imJ_mul,
      Quaternion.imK_mul, sU_re, sU_imI, sU_imJ, sU_imK,
      Quaternion.re_neg, Quaternion.imI_neg, Quaternion.imJ_neg, Quaternion.imK_neg,
      Quaternion.re_add, Quaternion.imI_add, Quaternion.imJ_add, Quaternion.imK_add,
      Quaternion.re_coe, Quaternion.imI_coe, Quaternion.imJ_coe, Quaternion.imK_coe])

/-- `α` is pure. -/
theorem sAlpha_star (a b : R) : star (sAlpha a b : ℍ[R]) = -sAlpha a b := by
  ext <;>
    simp only [Quaternion.re_star, Quaternion.imI_star, Quaternion.imJ_star,
      Quaternion.imK_star, sAlpha_re, sAlpha_imI, sAlpha_imJ, sAlpha_imK,
      Quaternion.re_neg, Quaternion.imI_neg, Quaternion.imJ_neg, Quaternion.imK_neg]
  all_goals ring

/-- `α² = -d` with `d = 2a² + b²`. -/
theorem sAlpha_mul_self (a b : R) :
    (sAlpha a b : ℍ[R]) * sAlpha a b = -(((2 * a ^ 2 + b ^ 2 : R)) : ℍ[R]) := by
  ext <;> alpha_simp
  all_goals ring

/-- `N(α) = d`. -/
theorem sAlpha_normSq (a b : R) : Quaternion.normSq (sAlpha a b : ℍ[R]) = 2 * a ^ 2 + b ^ 2 := by
  rw [Quaternion.normSq_def', sAlpha_re, sAlpha_imI, sAlpha_imJ, sAlpha_imK]
  ring

/-- `u` is pure. -/
theorem sU_star : star (sU : ℍ[R]) = -sU := by
  ext <;>
    simp only [Quaternion.re_star, Quaternion.imI_star, Quaternion.imJ_star,
      Quaternion.imK_star, sU_re, sU_imI, sU_imJ, sU_imK,
      Quaternion.re_neg, Quaternion.imI_neg, Quaternion.imJ_neg, Quaternion.imK_neg]
  all_goals ring

/-- `u² = -2`. -/
theorem sU_mul_self : (sU : ℍ[R]) * sU = -((2 : R) : ℍ[R]) := by
  ext <;> unu_simp
  all_goals ring

/-- `N(u) = 2`. -/
theorem sU_normSq : Quaternion.normSq (sU : ℍ[R]) = 2 := by
  rw [Quaternion.normSq_def', sU_re, sU_imI, sU_imJ, sU_imK]
  ring

/-- `u` anticommutes with `α`. -/
theorem sAlpha_anticomm (a b : R) :
    (sAlpha a b : ℍ[R]) * sU = -(sU * sAlpha a b) := by
  ext <;> alpha_simp
  · simp only [sU_re, sU_imI, sU_imJ, sU_imK]
    ring
  · simp only [sU_re, sU_imI, sU_imJ, sU_imK]
    ring
  · simp only [sU_re, sU_imI, sU_imJ, sU_imK]
    ring
  · simp only [sU_re, sU_imI, sU_imJ, sU_imK]
    ring

/-- The form actually used downstream: `α · conj(u) = u · α`. -/
theorem sAlpha_mul_star_sU (a b : R) :
    (sAlpha a b : ℍ[R]) * star sU = sU * sAlpha a b := by
  rw [sU_star, mul_neg, sAlpha_anticomm, neg_neg]

end Seed

/-! ### 3. PT3: integral transport of a pure norm-`d` quaternion.

The reference derivation divides by `p` and works over `ℚ`.  Everything below stays in
`ℍ[ℤ]`: "`p` divides every coordinate of `x`" is expressed as `x = ↑p * y`, which is
equivalent and needs no division, no `Field`, and no `normSq ≠ 0` hypothesis
(which is *false* over `ZMod p`, see §0).

*API note*: the cast that matches Mathlib's `Quaternion` lemmas is `Quaternion.coe k`
(displayed `↑k`).  The `Int.cast`/`algebraMap` forms are only propositionally equal to it,
so `rw` does not interchange them; every cast below is written `Quaternion.coe`. -/
section Transport

/-- `k` divides every coordinate of `x`, without coordinates: `x` is `↑k` times something. -/
def IsDiv (k : ℤ) (x : ℍ[ℤ]) : Prop := ∃ y : ℍ[ℤ], x = Quaternion.coe k * y

/-- Left cancellation by a nonzero integer in `ℤ`. -/
theorem int_mul_left_cancel {a b c : ℤ} (h : a ≠ 0) (hab : a * b = a * c) : b = c := by
  have h1 : a * (b - c) = 0 := by rw [mul_sub, hab, sub_self]
  rcases Int.mul_eq_zero.mp h1 with h2 | h2
  · exact absurd h2 h
  · exact sub_eq_zero.mp h2

theorem isDiv_zero (k : ℤ) : IsDiv k 0 := ⟨0, by simp⟩

theorem isDiv_add {k : ℤ} {x y : ℍ[ℤ]} (hx : IsDiv k x) (hy : IsDiv k y) :
    IsDiv k (x + y) := by
  obtain ⟨a, ha⟩ := hx
  obtain ⟨b, hb⟩ := hy
  exact ⟨a + b, by rw [ha, hb, mul_add]⟩

theorem isDiv_neg {k : ℤ} {x : ℍ[ℤ]} (hx : IsDiv k x) : IsDiv k (-x) := by
  obtain ⟨a, ha⟩ := hx
  exact ⟨-a, by rw [ha, mul_neg]⟩

theorem isDiv_mul_right (q : ℍ[ℤ]) {k : ℤ} {x : ℍ[ℤ]} (hx : IsDiv k x) :
    IsDiv k (x * q) := by
  obtain ⟨a, ha⟩ := hx
  exact ⟨a * q, by rw [ha, mul_assoc]⟩

theorem isDiv_mul_left (q : ℍ[ℤ]) {k : ℤ} {x : ℍ[ℤ]} (hx : IsDiv k x) :
    IsDiv k (q * x) := by
  obtain ⟨a, ha⟩ := hx
  refine ⟨q * a, ?_⟩
  rw [ha, ← mul_assoc, ← Quaternion.coe_commutes k q, mul_assoc]

theorem isDiv_coe {k m : ℤ} (h : k ∣ m) : IsDiv k (Quaternion.coe m) := by
  obtain ⟨c, rfl⟩ := h
  exact ⟨Quaternion.coe c, by rw [Quaternion.coe_mul]⟩

theorem isDiv_re {k : ℤ} {x : ℍ[ℤ]} (h : IsDiv k x) : k ∣ x.re := by
  obtain ⟨a, ha⟩ := h
  exact ⟨a.re, by rw [ha, Quaternion.re_mul]; simp⟩

theorem isDiv_imI {k : ℤ} {x : ℍ[ℤ]} (h : IsDiv k x) : k ∣ x.imI := by
  obtain ⟨a, ha⟩ := h
  exact ⟨a.imI, by rw [ha, Quaternion.imI_mul]; simp⟩

theorem isDiv_imJ {k : ℤ} {x : ℍ[ℤ]} (h : IsDiv k x) : k ∣ x.imJ := by
  obtain ⟨a, ha⟩ := h
  exact ⟨a.imJ, by rw [ha, Quaternion.imJ_mul]; simp⟩

theorem isDiv_imK {k : ℤ} {x : ℍ[ℤ]} (h : IsDiv k x) : k ∣ x.imK := by
  obtain ⟨a, ha⟩ := h
  exact ⟨a.imK, by rw [ha, Quaternion.imK_mul]; simp⟩

/-- Multiplication by a nonzero central integer is injective on `ℍ[ℤ]`. -/
theorem coe_mul_injective {N : ℤ} (hN : N ≠ 0) {x y : ℍ[ℤ]}
    (h : Quaternion.coe N * x = Quaternion.coe N * y) : x = y := by
  ext
  · have h1 : N * x.re = N * y.re := by
      simpa [Quaternion.re_mul] using congrArg (fun q : ℍ[ℤ] => q.re) h
    exact int_mul_left_cancel hN h1
  · have h1 : N * x.imI = N * y.imI := by
      simpa [Quaternion.imI_mul] using congrArg (fun q : ℍ[ℤ] => q.imI) h
    exact int_mul_left_cancel hN h1
  · have h1 : N * x.imJ = N * y.imJ := by
      simpa [Quaternion.imJ_mul] using congrArg (fun q : ℍ[ℤ] => q.imJ) h
    exact int_mul_left_cancel hN h1
  · have h1 : N * x.imK = N * y.imK := by
      simpa [Quaternion.imK_mul] using congrArg (fun q : ℍ[ℤ] => q.imK) h
    exact int_mul_left_cancel hN h1

/-- **Integrality.**  If `α β ≡ r β (mod p)` and `N(β) = p ≠ 0`, then `p` divides every
coordinate of `conj(β) α β`; equivalently `conj(β) α β = p · α'` with `α'` integral.
This is the divisibility PT3 asserts and that a `ℚ`-level argument cannot deliver. -/
theorem transport_isDiv {p r : ℤ} {al be : ℍ[ℤ]}
    (hcong : IsDiv p (al * be - Quaternion.coe r * be))
    (hnorm : Quaternion.normSq be = p) :
    IsDiv p (star be * al * be) := by
  have h1 : IsDiv p (star be * (al * be - Quaternion.coe r * be)) :=
    isDiv_mul_left (star be) hcong
  have hcoe : star be * (Quaternion.coe r * be) = Quaternion.coe (r * p) := by
    rw [← mul_assoc, ← Quaternion.coe_commutes r (star be), mul_assoc,
      Quaternion.star_mul_self, hnorm, ← Quaternion.coe_mul]
  have hexp : star be * (al * be - Quaternion.coe r * be)
      = star be * al * be - Quaternion.coe (r * p) := by
    rw [mul_sub, hcoe, mul_assoc]
  have h2 : IsDiv p (Quaternion.coe (r * p)) := isDiv_coe (k := p) (m := r * p) ⟨r, by ring⟩
  have h3 : IsDiv p (star be * al * be - Quaternion.coe (r * p) + Quaternion.coe (r * p)) :=
    isDiv_add (by rw [← hexp]; exact h1) h2
  rwa [sub_add_cancel] at h3

/-- **Purity is preserved.** -/
theorem transport_pure {al be al' : ℍ[ℤ]} {N : ℤ} (hN : N ≠ 0)
    (h : star be * al * be = Quaternion.coe N * al') (hα : star al = -al) :
    star al' = -al' := by
  have hstep : star (star be * al * be) = star be * (star al * be) := by
    rw [star_mul, star_mul, star_star]
  have hself : star (star be * al * be) = -(star be * al * be) := by
    rw [hstep, hα]
    noncomm_ring
  have key : Quaternion.coe N * star al' = Quaternion.coe N * (-al') := by
    calc Quaternion.coe N * star al'
        = star (Quaternion.coe N * al') := by
          rw [star_mul, Quaternion.star_coe, Quaternion.coe_commutes]
      _ = star (star be * al * be) := by rw [h]
      _ = -(star be * al * be) := hself
      _ = -(Quaternion.coe N * al') := by rw [h]
      _ = Quaternion.coe N * (-al') := by rw [mul_neg]
  exact coe_mul_injective hN key

/-- **The norm becomes `d = N(α)`**, integrally, with no division. -/
theorem transport_norm {al be al' : ℍ[ℤ]} {N : ℤ} (hN : N ≠ 0)
    (h : star be * al * be = Quaternion.coe N * al') (hnorm : Quaternion.normSq be = N) :
    Quaternion.normSq al' = Quaternion.normSq al := by
  have h1 : Quaternion.normSq (Quaternion.coe N * al') =
      Quaternion.normSq (star be * al * be) := by rw [h]
  rw [Quaternion.coe_mul_eq_smul, Quaternion.normSq_smul] at h1
  have h2 : Quaternion.normSq (star be * al * be) = N ^ 2 * Quaternion.normSq al := by
    rw [map_mul, map_mul, Quaternion.normSq_star, hnorm]
    ring
  rw [h2] at h1
  exact int_mul_left_cancel (pow_ne_zero 2 hN) h1

/-- **Commutation with the original `α`**: `α β = β α'`, the identity PT4 consumes. -/
theorem transport_eq {al be al' : ℍ[ℤ]} {N : ℤ} (hN : N ≠ 0)
    (h : star be * al * be = Quaternion.coe N * al') (hnorm : Quaternion.normSq be = N) :
    al * be = be * al' := by
  have hb : Quaternion.coe N = be * star be := by
    rw [Quaternion.self_mul_star, hnorm]
  have key : Quaternion.coe N * (al * be) = Quaternion.coe N * (be * al') := by
    calc Quaternion.coe N * (al * be)
        = (be * star be) * (al * be) := by rw [hb]
      _ = be * (star be * al * be) := by noncomm_ring
      _ = be * (Quaternion.coe N * al') := by rw [h]
      _ = Quaternion.coe N * (be * al') := by
            rw [← mul_assoc, ← Quaternion.coe_commutes N be, mul_assoc]
  exact coe_mul_injective hN key

/-- **PT3 assembled**: from the mod-`p` eigenline congruence and `N(β) = p ≠ 0` there is an
*integral* `α'` with `conj(β) α β = p·α'`, `α'` pure, `N(α') = N(α)`, `α β = β α'`, and
`p` dividing each coordinate of `conj(β) α β`. -/
theorem transport {p r : ℤ} {al be : ℍ[ℤ]} (hp : p ≠ 0)
    (hcong : IsDiv p (al * be - Quaternion.coe r * be))
    (hnorm : Quaternion.normSq be = p) (hα : star al = -al) :
    ∃ al' : ℍ[ℤ], star be * al * be = Quaternion.coe p * al' ∧ star al' = -al' ∧
      Quaternion.normSq al' = Quaternion.normSq al ∧ al * be = be * al' ∧
      p ∣ (star be * al * be).re ∧ p ∣ (star be * al * be).imI ∧
      p ∣ (star be * al * be).imJ ∧ p ∣ (star be * al * be).imK := by
  obtain ⟨al', hal'⟩ := transport_isDiv hcong hnorm
  refine ⟨al', hal', transport_pure hp hal' hα, transport_norm hp hal' hnorm,
    transport_eq hp hal' hnorm, ?_, ?_, ?_, ?_⟩
  · exact isDiv_re ⟨al', hal'⟩
  · exact isDiv_imI ⟨al', hal'⟩
  · exact isDiv_imJ ⟨al', hal'⟩
  · exact isDiv_imK ⟨al', hal'⟩

end Transport

/-! ### 4. PT2.3: normalisation of a norm-`2p` eigenline representative.

`PROOF.md` PT2.3 rescales a box element `B` of norm `k·p`, `k ∈ {1,2,3}`, to norm `p` by
multiplying with a small `δ ≡ B (mod k)` of norm `k`.  Below: the general rescaling, the
coordinate count that produces `δ` for `k = 2`, and the resulting normalisation.  Nothing
uses a norm inverse, so it is legitimate over the integers (see §0). -/
section Normalize

/-- General PT2.3 step: if `k ∣ (B - δ)` coordinatewise, `N(δ) = k ≠ 0` and `N(B) = k·p`,
then `B * conj δ = k · β` with `N(β) = p`. -/
theorem normalize {k p : ℤ} (hk : k ≠ 0) {B δ : ℍ[ℤ]}
    (hmod : IsDiv k (B - δ)) (hδ : Quaternion.normSq δ = k)
    (hB : Quaternion.normSq B = k * p) :
    ∃ β : ℍ[ℤ], B * star δ = Quaternion.coe k * β ∧ Quaternion.normSq β = p := by
  have hsplit : B * star δ = (B - δ) * star δ + Quaternion.coe k := by
    rw [sub_mul, Quaternion.self_mul_star, hδ]
    abel
  have hdiv : IsDiv k (B * star δ) := by
    rw [hsplit]
    exact isDiv_add (isDiv_mul_right (star δ) hmod) (isDiv_coe (k := k) (m := k) (dvd_refl k))
  obtain ⟨β, hβ⟩ := hdiv
  refine ⟨β, hβ, ?_⟩
  have h1 : Quaternion.normSq (B * star δ) = k ^ 2 * p := by
    rw [map_mul, Quaternion.normSq_star, hδ, hB]
    ring
  have h2 : Quaternion.normSq (Quaternion.coe k * β) = k ^ 2 * Quaternion.normSq β := by
    rw [Quaternion.coe_mul_eq_smul, Quaternion.normSq_smul]
  rw [hβ, h2] at h1
  exact int_mul_left_cancel (pow_ne_zero 2 hk) h1

/-- If `N(B) = 2p` with `p` odd, exactly two coordinates of `B` are odd; this is the count
`PROOF.md` PT2.3 quotes as "exactly two coordinates of `B` are odd since `N(B) = 2 mod 4`". -/
theorem two_odd_coords (b1 b2 b3 b4 p : ℤ) (hp : p % 2 = 1)
    (h : b1 ^ 2 + b2 ^ 2 + b3 ^ 2 + b4 ^ 2 = 2 * p) :
    b1 % 2 + b2 % 2 + b3 % 2 + b4 % 2 = 2 := by
  have hb1 : b1 = 2 * (b1 / 2) + b1 % 2 := by
    have := Int.emod_add_ediv_mul b1 2
    omega
  have hb2 : b2 = 2 * (b2 / 2) + b2 % 2 := by
    have := Int.emod_add_ediv_mul b2 2
    omega
  have hb3 : b3 = 2 * (b3 / 2) + b3 % 2 := by
    have := Int.emod_add_ediv_mul b3 2
    omega
  have hb4 : b4 = 2 * (b4 / 2) + b4 % 2 := by
    have := Int.emod_add_ediv_mul b4 2
    omega
  have hs1 : b1 % 2 * (b1 % 2) = b1 % 2 := by
    rcases Int.emod_two_eq_zero_or_one b1 with h' | h' <;> rw [h'] <;> norm_num
  have hs2 : b2 % 2 * (b2 % 2) = b2 % 2 := by
    rcases Int.emod_two_eq_zero_or_one b2 with h' | h' <;> rw [h'] <;> norm_num
  have hs3 : b3 % 2 * (b3 % 2) = b3 % 2 := by
    rcases Int.emod_two_eq_zero_or_one b3 with h' | h' <;> rw [h'] <;> norm_num
  have hs4 : b4 % 2 * (b4 % 2) = b4 % 2 := by
    rcases Int.emod_two_eq_zero_or_one b4 with h' | h' <;> rw [h'] <;> norm_num
  have e1 : b1 ^ 2 = 4 * (b1 / 2) ^ 2 + 4 * ((b1 / 2) * (b1 % 2)) + b1 % 2 := by
    linear_combination (b1 + 2 * (b1 / 2) + b1 % 2) * hb1 + hs1
  have e2 : b2 ^ 2 = 4 * (b2 / 2) ^ 2 + 4 * ((b2 / 2) * (b2 % 2)) + b2 % 2 := by
    linear_combination (b2 + 2 * (b2 / 2) + b2 % 2) * hb2 + hs2
  have e3 : b3 ^ 2 = 4 * (b3 / 2) ^ 2 + 4 * ((b3 / 2) * (b3 % 2)) + b3 % 2 := by
    linear_combination (b3 + 2 * (b3 / 2) + b3 % 2) * hb3 + hs3
  have e4 : b4 ^ 2 = 4 * (b4 / 2) ^ 2 + 4 * ((b4 / 2) * (b4 % 2)) + b4 % 2 := by
    linear_combination (b4 + 2 * (b4 / 2) + b4 % 2) * hb4 + hs4
  have key : 2 * p = 4 * ((b1 / 2) ^ 2 + (b2 / 2) ^ 2 + (b3 / 2) ^ 2 + (b4 / 2) ^ 2
      + (b1 / 2) * (b1 % 2) + (b2 / 2) * (b2 % 2) + (b3 / 2) * (b3 % 2)
      + (b4 / 2) * (b4 % 2)) + (b1 % 2 + b2 % 2 + b3 % 2 + b4 % 2) := by
    linarith [h, e1, e2, e3, e4]
  rcases Int.emod_two_eq_zero_or_one b1 with f1 | f1 <;>
    rcases Int.emod_two_eq_zero_or_one b2 with f2 | f2 <;>
    rcases Int.emod_two_eq_zero_or_one b3 with f3 | f3 <;>
    rcases Int.emod_two_eq_zero_or_one b4 with f4 | f4 <;>
    rw [f1, f2, f3, f4] at key ⊢ <;>
    omega

/-- **PT2.3, `k = 2`.**  A norm-`2p` box element with `p` odd is rescaled to a norm-`p`
integral quaternion by right multiplication with `conj δ` and division by `2`.  The
rescaling is a right multiplication, so it preserves the left eigenline mod `p`. -/
theorem normalize_two {p : ℤ} (hp : p % 2 = 1) (B : ℍ[ℤ])
    (hB : Quaternion.normSq B = 2 * p) :
    ∃ δ β : ℍ[ℤ], Quaternion.normSq δ = 2 ∧ IsDiv 2 (B - δ) ∧
      B * star δ = Quaternion.coe 2 * β ∧ Quaternion.normSq β = p := by
  have hcount : B.re % 2 + B.imI % 2 + B.imJ % 2 + B.imK % 2 = 2 := by
    refine two_odd_coords B.re B.imI B.imJ B.imK p hp ?_
    rw [← Quaternion.normSq_def']
    exact hB
  have hs : ∀ b : ℤ, b % 2 * (b % 2) = b % 2 := by
    intro b
    rcases Int.emod_two_eq_zero_or_one b with h' | h' <;> rw [h'] <;> norm_num
  have hb : ∀ b : ℤ, b = 2 * (b / 2) + b % 2 := by
    intro b
    have := Int.emod_add_ediv_mul b 2
    omega
  have hnorm : Quaternion.normSq (⟨B.re % 2, B.imI % 2, B.imJ % 2, B.imK % 2⟩ : ℍ[ℤ]) = 2 := by
    rw [Quaternion.normSq_def']
    simp only [pow_two, hs]
    exact hcount
  have hdiv : IsDiv 2 (B - ⟨B.re % 2, B.imI % 2, B.imJ % 2, B.imK % 2⟩) := by
    refine ⟨⟨B.re / 2, B.imI / 2, B.imJ / 2, B.imK / 2⟩, ?_⟩
    ext <;>
      simp only [Quaternion.re_mul, Quaternion.imI_mul, Quaternion.imJ_mul, Quaternion.imK_mul,
        Quaternion.re_coe, Quaternion.imI_coe, Quaternion.imJ_coe, Quaternion.imK_coe,
        Quaternion.re_sub, Quaternion.imI_sub, Quaternion.imJ_sub, Quaternion.imK_sub] <;>
      (have h1 := hb B.re; have h2 := hb B.imI; have h3 := hb B.imJ; have h4 := hb B.imK
       omega)
  obtain ⟨β, hβ, hβn⟩ := normalize (k := 2) (by norm_num) hdiv hnorm hB
  exact ⟨_, β, hnorm, hdiv, hβ, hβn⟩

end Normalize

/-! ### 5. PT2.3, `k = 3`: the `p ≠ 3` branch.

For `N(B) = 3p` the reference proof needs `B ≢ 0 (mod 3)` (otherwise `9 ∣ 3p`), which
fails only for `p = 3`; and it needs `3` invertible mod `p`, i.e. `p ≠ 3`.  Both are kept
as explicit hypotheses.  Exactly three coordinates of `B` are nonzero mod `3`, and the
reduced residue `δ` with coordinates in `{0,1,-1}` has norm `3` and is congruent to `B`. -/
section NormalizeThree

/-- The reduced residue of `b` modulo `3`, with values in `{0, 1, -1}`. -/
def dlt (b : ℤ) : ℤ := if b % 3 = 2 then -1 else b % 3

theorem dlt_sq (b : ℤ) : dlt b * dlt b = (if b % 3 = 0 then (0 : ℤ) else 1) := by
  have h1 : 0 ≤ b % 3 := Int.emod_nonneg b (by norm_num)
  have h2 : b % 3 < 3 := Int.emod_lt_of_pos b (by norm_num)
  have hc : b % 3 = 0 ∨ b % 3 = 1 ∨ b % 3 = 2 := by omega
  rcases hc with h | h | h <;> simp [dlt, h]

/-- `δ` is congruent to `b` modulo `3`. -/
theorem three_dvd_dlt (b : ℤ) : 3 ∣ b - dlt b := by
  have h1 : 0 ≤ b % 3 := Int.emod_nonneg b (by norm_num)
  have h2 : b % 3 < 3 := Int.emod_lt_of_pos b (by norm_num)
  have hc : b % 3 = 0 ∨ b % 3 = 1 ∨ b % 3 = 2 := by omega
  rcases hc with h | h | h
  · have hd : dlt b = 0 := by simp [dlt, h]
    rw [hd]
    refine ⟨b / 3, ?_⟩
    have hb0 : b = 3 * (b / 3) + 0 := by
      have := Int.emod_add_ediv_mul b 3
      omega
    linear_combination hb0
  · have hd : dlt b = 1 := by simp [dlt, h]
    rw [hd]
    refine ⟨b / 3, ?_⟩
    have hb1 : b = 3 * (b / 3) + 1 := by
      have := Int.emod_add_ediv_mul b 3
      omega
    linear_combination hb1
  · have hd : dlt b = -1 := by simp [dlt, h]
    rw [hd]
    refine ⟨b / 3 + 1, ?_⟩
    have hb2 : b = 3 * (b / 3) + 2 := by
      have := Int.emod_add_ediv_mul b 3
      omega
    linear_combination hb2

/-- Squares modulo `3`: `b² ≡ 0` iff `3 ∣ b`, else `≡ 1`. -/
theorem three_dvd_sq_sub (b : ℤ) : 3 ∣ b ^ 2 - (if b % 3 = 0 then (0 : ℤ) else 1) := by
  have h1 : 0 ≤ b % 3 := Int.emod_nonneg b (by norm_num)
  have h2 : b % 3 < 3 := Int.emod_lt_of_pos b (by norm_num)
  have hc : b % 3 = 0 ∨ b % 3 = 1 ∨ b % 3 = 2 := by omega
  rcases hc with h | h | h
  · have hr : (if b % 3 = 0 then (0 : ℤ) else 1) = 0 := by simp [h]
    rw [hr]
    refine ⟨b / 3 * b, ?_⟩
    have hb0 : b = 3 * (b / 3) + 0 := by
      have := Int.emod_add_ediv_mul b 3
      omega
    linear_combination b * hb0
  · have hr : (if b % 3 = 0 then (0 : ℤ) else 1) = 1 := by simp [h]
    rw [hr]
    refine ⟨(b / 3) * (b + 1), ?_⟩
    have hb1 : b = 3 * (b / 3) + 1 := by
      have := Int.emod_add_ediv_mul b 3
      omega
    linear_combination (b + 1) * hb1
  · have hr : (if b % 3 = 0 then (0 : ℤ) else 1) = 1 := by simp [h]
    rw [hr]
    refine ⟨(3 * (b / 3) + 1) * (b / 3 + 1), ?_⟩
    have hb2 : b = 3 * (b / 3) + 2 := by
      have := Int.emod_add_ediv_mul b 3
      omega
    linear_combination (b + 3 * (b / 3) + 2) * hb2

/-- If `N(B) = 3p` and `B ≢ 0 (mod 3)`, exactly three coordinates of `B` are nonzero
modulo `3`.  (The hypothesis `hne` fails only when `9 ∣ 3p`, i.e. when `p = 3`.) -/
theorem three_nonzero_coords (b1 b2 b3 b4 p : ℤ)
    (h : b1 ^ 2 + b2 ^ 2 + b3 ^ 2 + b4 ^ 2 = 3 * p)
    (hne : b1 % 3 ≠ 0 ∨ b2 % 3 ≠ 0 ∨ b3 % 3 ≠ 0 ∨ b4 % 3 ≠ 0) :
    (if b1 % 3 = 0 then (0 : ℤ) else 1) + (if b2 % 3 = 0 then 0 else 1)
      + (if b3 % 3 = 0 then 0 else 1) + (if b4 % 3 = 0 then 0 else 1) = 3 := by
  have d1 := three_dvd_sq_sub b1
  have d2 := three_dvd_sq_sub b2
  have d3 := three_dvd_sq_sub b3
  have d4 := three_dvd_sq_sub b4
  have hS : 3 ∣ (b1 ^ 2 - (if b1 % 3 = 0 then (0 : ℤ) else 1))
      + (b2 ^ 2 - (if b2 % 3 = 0 then 0 else 1))
      + (b3 ^ 2 - (if b3 % 3 = 0 then 0 else 1))
      + (b4 ^ 2 - (if b4 % 3 = 0 then 0 else 1)) :=
    dvd_add (dvd_add (dvd_add d1 d2) d3) d4
  have heq : (b1 ^ 2 - (if b1 % 3 = 0 then (0 : ℤ) else 1))
      + (b2 ^ 2 - (if b2 % 3 = 0 then 0 else 1))
      + (b3 ^ 2 - (if b3 % 3 = 0 then 0 else 1))
      + (b4 ^ 2 - (if b4 % 3 = 0 then 0 else 1))
      = 3 * p - ((if b1 % 3 = 0 then (0 : ℤ) else 1)
        + (if b2 % 3 = 0 then 0 else 1) + (if b3 % 3 = 0 then 0 else 1)
        + (if b4 % 3 = 0 then 0 else 1)) := by
    rw [← h]; ring
  rw [heq] at hS
  have h3 : 3 ∣ ((if b1 % 3 = 0 then (0 : ℤ) else 1) + (if b2 % 3 = 0 then 0 else 1)
      + (if b3 % 3 = 0 then 0 else 1) + (if b4 % 3 = 0 then 0 else 1)) := by
    have hpos : 3 ∣ 3 * p := ⟨p, by ring⟩
    have := Int.dvd_sub hpos hS
    simpa using this
  have hb1 : (if b1 % 3 = 0 then (0 : ℤ) else 1) = 0 ∨ (if b1 % 3 = 0 then (0 : ℤ) else 1) = 1 := by
    split <;> simp
  have hb2 : (if b2 % 3 = 0 then (0 : ℤ) else 1) = 0 ∨ (if b2 % 3 = 0 then (0 : ℤ) else 1) = 1 := by
    split <;> simp
  have hb3 : (if b3 % 3 = 0 then (0 : ℤ) else 1) = 0 ∨ (if b3 % 3 = 0 then (0 : ℤ) else 1) = 1 := by
    split <;> simp
  have hb4 : (if b4 % 3 = 0 then (0 : ℤ) else 1) = 0 ∨ (if b4 % 3 = 0 then (0 : ℤ) else 1) = 1 := by
    split <;> simp
  have hge : 1 ≤ (if b1 % 3 = 0 then (0 : ℤ) else 1) + (if b2 % 3 = 0 then 0 else 1)
      + (if b3 % 3 = 0 then 0 else 1) + (if b4 % 3 = 0 then 0 else 1) := by
    rcases hne with h | h | h | h
    · have e : (if b1 % 3 = 0 then (0 : ℤ) else 1) = 1 := by simp [h]
      rw [e]
      rcases hb2 with f | f <;> rcases hb3 with g | g <;> rcases hb4 with j | j <;> rw [f, g, j] <;> norm_num
    · have e : (if b2 % 3 = 0 then (0 : ℤ) else 1) = 1 := by simp [h]
      rw [e]
      rcases hb1 with f | f <;> rcases hb3 with g | g <;> rcases hb4 with j | j <;> rw [f, g, j] <;> norm_num
    · have e : (if b3 % 3 = 0 then (0 : ℤ) else 1) = 1 := by simp [h]
      rw [e]
      rcases hb1 with f | f <;> rcases hb2 with g | g <;> rcases hb4 with j | j <;> rw [f, g, j] <;> norm_num
    · have e : (if b4 % 3 = 0 then (0 : ℤ) else 1) = 1 := by simp [h]
      rw [e]
      rcases hb1 with f | f <;> rcases hb2 with g | g <;> rcases hb3 with j | j <;> rw [f, g, j] <;> norm_num
  obtain ⟨k, hk⟩ := h3
  rcases hb1 with e1 | e1 <;> rcases hb2 with e2 | e2 <;>
    rcases hb3 with e3 | e3 <;> rcases hb4 with e4 | e4 <;>
    rw [e1, e2, e3, e4] at hk hge ⊢ <;> omega

/-- **PT2.3, `k = 3`.**  If `N(B) = 3p`, `p ≠ 3` and `B ≢ 0 (mod 3)`, then `B` is rescaled
to a norm-`p` integral quaternion by `conj δ` and division by `3`, and `δ ≡ B (mod 3)`
with `N(δ) = 3`. -/
theorem normalize_three {p : ℤ} (hp3 : p ≠ 3) (B : ℍ[ℤ])
    (hB : Quaternion.normSq B = 3 * p)
    (hne : B.re % 3 ≠ 0 ∨ B.imI % 3 ≠ 0 ∨ B.imJ % 3 ≠ 0 ∨ B.imK % 3 ≠ 0) :
    ∃ δ β : ℍ[ℤ], Quaternion.normSq δ = 3 ∧ IsDiv 3 (B - δ) ∧
      B * star δ = Quaternion.coe 3 * β ∧ Quaternion.normSq β = p := by
  have hcount : (if B.re % 3 = 0 then (0 : ℤ) else 1) + (if B.imI % 3 = 0 then 0 else 1)
      + (if B.imJ % 3 = 0 then 0 else 1) + (if B.imK % 3 = 0 then 0 else 1) = 3 := by
    refine three_nonzero_coords B.re B.imI B.imJ B.imK p ?_ hne
    rw [← Quaternion.normSq_def']
    exact hB
  have hnorm : Quaternion.normSq (⟨dlt B.re, dlt B.imI, dlt B.imJ, dlt B.imK⟩ : ℍ[ℤ]) = 3 := by
    rw [Quaternion.normSq_def']
    simp only [pow_two, dlt_sq]
    exact hcount
  have hdiv : IsDiv 3 (B - ⟨dlt B.re, dlt B.imI, dlt B.imJ, dlt B.imK⟩) := by
    refine ⟨⟨(B.re - dlt B.re) / 3, (B.imI - dlt B.imI) / 3,
      (B.imJ - dlt B.imJ) / 3, (B.imK - dlt B.imK) / 3⟩, ?_⟩
    ext <;>
      simp only [Quaternion.re_mul, Quaternion.imI_mul, Quaternion.imJ_mul, Quaternion.imK_mul,
        Quaternion.re_coe, Quaternion.imI_coe, Quaternion.imJ_coe, Quaternion.imK_coe,
        Quaternion.re_sub, Quaternion.imI_sub, Quaternion.imJ_sub, Quaternion.imK_sub]
    · have h1 := three_dvd_dlt B.re
      omega
    · have h2 := three_dvd_dlt B.imI
      omega
    · have h3 := three_dvd_dlt B.imJ
      omega
    · have h4 := three_dvd_dlt B.imK
      omega
  obtain ⟨β, hβ, hβn⟩ := normalize (k := 3) (by norm_num) hdiv hnorm hB
  exact ⟨_, β, hnorm, hdiv, hβ, hβn⟩

end NormalizeThree

/-- **End-to-end from the PT1 seed.**  For a seed `α = sAlpha a b` (so `α² = -d`,
`N(α) = d = 2a²+b²`, `α` pure) and an integral `β` with `N(β) = p ≠ 0` lying in the
mod-`p` eigenline of eigenvalue `r`, there is an integral pure `α'` with `N(α') = 2a²+b²`
and `α β = β α'`.  This is exactly the PT3 interface PT4/PT5 consume. -/
theorem transport_seed {a b p r : ℤ} {be : ℍ[ℤ]} (hp : p ≠ 0)
    (hcong : IsDiv p (sAlpha a b * be - Quaternion.coe r * be))
    (hnorm : Quaternion.normSq be = p) :
    ∃ al' : ℍ[ℤ], star be * sAlpha a b * be = Quaternion.coe p * al' ∧ star al' = -al' ∧
      Quaternion.normSq al' = 2 * a ^ 2 + b ^ 2 ∧ sAlpha a b * be = be * al' := by
  obtain ⟨al', h1, h2, h3, h4, -, -, -, -⟩ := transport (al := sAlpha a b) hp hcong hnorm
    (sAlpha_star a b)
  exact ⟨al', h1, h2, by rw [h3, sAlpha_normSq], h4⟩

end M6

/-! ### 6. Axiom audit. -/
#print axioms M6.mod3_zero_norm
#print axioms M6.mod3_zero_divisor
#print axioms M6.not_forall_normSq_eq_zero
#print axioms M6.star_eq_neg_iff_re_eq_zero
#print axioms M6.sAlpha_mul_self
#print axioms M6.sAlpha_normSq
#print axioms M6.sAlpha_anticomm
#print axioms M6.sAlpha_mul_star_sU
#print axioms M6.transport
#print axioms M6.transport_isDiv
#print axioms M6.transport_pure
#print axioms M6.transport_norm
#print axioms M6.transport_eq
#print axioms M6.normalize
#print axioms M6.two_odd_coords
#print axioms M6.normalize_two
#print axioms M6.three_nonzero_coords
#print axioms M6.normalize_three
#print axioms M6.transport_seed
