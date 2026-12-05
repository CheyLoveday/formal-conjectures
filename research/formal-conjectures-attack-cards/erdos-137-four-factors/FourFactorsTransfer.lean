import FormalConjecturesForMathlib.Data.Nat.Full
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Nat.Squarefree
import Mathlib.Order.Interval.Finset.Nat
import Mathlib.Tactic

/-!
# Erdős #137, four consecutive factors

UNCOMPILED candidate for Formal Conjectures at upstream
`9eff2f0c9a99a20a3509096edee655025c1c44f1`, Lean 4.33.1 and Mathlib
`0df444a360eaa60ab8c11dca51a86af692955474`.

The source declaration uses the predecessor of the first factor. This file
checks that correspondence, the consecutive powerful-pair injection, and the
fixed-squarefree-kernel lift test for the displayed integral model. A complete
integral-point list or proof of finiteness must come from a separate result.
-/

namespace Erdos137Four

open scoped BigOperators

set_option autoImplicit false

def product (a : ℕ) : ℕ := a * (a + 1) * (a + 2) * (a + 3)

def quadratic (a : ℕ) : ℕ := a * (a + 3)

def halfQuadratic (a : ℕ) : ℕ := quadratic a / 2

def trace (a : ℕ) : ℤ := 2 * (a : ℤ) + 3

def OnCurve (D x y : ℤ) : Prop := y ^ 2 = x * (x - D) * (x - 9 * D)

theorem product_eq_catalogue_block (n : ℕ) :
    (∏ x ∈ Finset.Ioc n (n + 4), x) = product (n + 1) := by
  have hblock : Finset.Ioc n (n + 4) = ({n + 1, n + 2, n + 3, n + 4} : Finset ℕ) := by
    ext x
    simp only [Finset.mem_Ioc, Finset.mem_insert, Finset.mem_singleton]
    omega
  rw [hblock]
  have h₁ : n + 1 ∉ ({n + 2, n + 3, n + 4} : Finset ℕ) := by
    simp only [Finset.mem_insert, Finset.mem_singleton]
    omega
  have h₂ : n + 2 ∉ ({n + 3, n + 4} : Finset ℕ) := by
    simp only [Finset.mem_insert, Finset.mem_singleton]
    omega
  have h₃ : n + 3 ∉ ({n + 4} : Finset ℕ) := by
    simp only [Finset.mem_singleton]
    omega
  rw [Finset.prod_insert h₁, Finset.prod_insert h₂, Finset.prod_insert h₃, Finset.prod_singleton]
  unfold product
  ring

theorem product_eq_quadratic (a : ℕ) :
    product a = quadratic a * (quadratic a + 2) := by
  unfold product quadratic
  ring

theorem quadratic_even (a : ℕ) : 2 ∣ quadratic a := by
  apply Nat.dvd_of_mod_eq_zero
  unfold quadratic
  rw [Nat.mul_mod]
  have h : a % 2 = 0 ∨ a % 2 = 1 := by omega
  rcases h with h₀ | h₁
  · simp [h₀]
  · have h₀ : (a + 3) % 2 = 0 := by omega
    simp [h₀]

theorem twice_halfQuadratic (a : ℕ) : 2 * halfQuadratic a = quadratic a :=
  Nat.mul_div_cancel' (quadratic_even a)

theorem product_eq_four_mul (a : ℕ) :
    product a = 4 * halfQuadratic a * (halfQuadratic a + 1) := by
  rw [product_eq_quadratic, ← twice_halfQuadratic]
  ring

theorem product_add_one_eq_sq (a : ℕ) :
    product a + 1 = (2 * halfQuadratic a + 1) ^ 2 := by
  rw [product_eq_four_mul]
  ring

theorem product_pos {a : ℕ} (ha : 0 < a) : 0 < product a := by
  unfold product
  positivity

theorem product_strictMono : StrictMono product := by
  intro a b hab
  have h₂ : a * (a + 1) < b * (b + 1) := calc
    a * (a + 1) < b * (a + 1) := Nat.mul_lt_mul_of_pos_right hab (by omega)
    _ ≤ b * (b + 1) := Nat.mul_le_mul_left b (by omega)
  have h₃ : a * (a + 1) * (a + 2) < b * (b + 1) * (b + 2) := calc
    a * (a + 1) * (a + 2) < b * (b + 1) * (a + 2) :=
      Nat.mul_lt_mul_of_pos_right h₂ (by omega)
    _ ≤ b * (b + 1) * (b + 2) := Nat.mul_le_mul_left _ (by omega)
  unfold product
  calc
    a * (a + 1) * (a + 2) * (a + 3) < b * (b + 1) * (b + 2) * (a + 3) :=
      Nat.mul_lt_mul_of_pos_right h₃ (by omega)
    _ ≤ b * (b + 1) * (b + 2) * (b + 3) := Nat.mul_le_mul_left _ (by omega)

theorem square_powerful (w : ℕ) : (w ^ 2).Powerful := by
  intro p hp
  obtain ⟨hp, hd, _⟩ := Nat.mem_primeFactors.mp hp
  exact pow_dvd_pow_of_dvd (hp.dvd_of_dvd_pow hd) 2

/-- The positive left-endpoint predicate in the count for Erdos365. -/
theorem powerful_pair_of_product {a : ℕ} (ha : 0 < a) (hp : (product a).Powerful) :
    0 < product a ∧ (product a).Powerful ∧ (product a + 1).Powerful := by
  refine ⟨product_pos ha, hp, ?_⟩
  rw [product_add_one_eq_sq]
  exact square_powerful _

/-- A squarefree coefficient of a positive weighted square must divide its root
exactly when the weighted square is powerful. The forward prime argument
follows Erdos364/Related/Erdos137/Source.lean at LAB d1815fc. -/
theorem powerful_mul_sq_iff_dvd {D v : ℕ} (hD : 0 < D) (hv : 0 < v)
    (hsf : Squarefree D) : (D * v ^ 2).Powerful ↔ D ∣ v := by
  constructor
  · intro h
    have hpos : 0 < D * v ^ 2 := by positivity
    have hprime (p : ℕ) (hp : p.Prime) (hpD : p ∣ D) : p ∣ v := by
      by_contra hnv
      have hc := ((hp.coprime_iff_not_dvd.mpr hnv).pow_left 2).pow_right 2
      have hpd : p ∣ D * v ^ 2 := dvd_mul_of_dvd_left hpD _
      have hd := h p (Nat.mem_primeFactors.mpr ⟨hp, hpd, hpos.ne'⟩)
      have hb : p ^ 2 ∣ D := hc.dvd_mul_right.mp hd
      exact (Nat.squarefree_iff_prime_squarefree.mp hsf p hp) (by simpa [pow_two] using hb)
    rw [← Nat.prod_primeFactors_of_squarefree hsf]
    apply (Nat.prod_primeFactors_dvd_iff (n := D) hv.ne').2
    intro p hp
    obtain ⟨hpp, hpD, _⟩ := Nat.mem_primeFactors.mp hp
    exact Nat.mem_primeFactors.mpr ⟨hpp, hprime p hpp hpD, hv.ne'⟩
  · rintro ⟨b, rfl⟩
    have he : D * (D * b) ^ 2 = b ^ 2 * D ^ 3 := by ring
    rw [he]
    intro p hp
    obtain ⟨hp, hd, _⟩ := Nat.mem_primeFactors.mp hp
    rcases hp.dvd_mul.mp hd with hb | hD'
    · exact dvd_mul_of_dvd_left (pow_dvd_pow_of_dvd (hp.dvd_of_dvd_pow hb) 2) _
    · exact dvd_mul_of_dvd_right
        (pow_dvd_pow_of_dvd_of_le (hp.dvd_of_dvd_pow hD') (by decide : 2 ≤ 3)) _

theorem trace_iff (u : ℤ) : (∃ a : ℕ, 0 < a ∧ trace a = u) ↔ 5 ≤ u ∧ Odd u := by
  constructor
  · rintro ⟨a, ha, rfl⟩
    constructor
    · unfold trace
      omega
    · refine ⟨(a : ℤ) + 1, ?_⟩
      unfold trace
      ring
  · rintro ⟨hu, k, hk⟩
    refine ⟨(k - 1).toNat, by omega, ?_⟩
    unfold trace
    omega

theorem onCurve_neg_iff (D x y : ℤ) : OnCurve D x (-y) ↔ OnCurve D x y := by
  simp only [OnCurve, neg_sq]

theorem product_eq_weighted_sq_iff_onCurve (a D v : ℕ) (hD : 0 < D) :
    product a = D * v ^ 2 ↔
      OnCurve D ((D : ℤ) * trace a ^ 2) (4 * (D : ℤ) ^ 2 * trace a * (v : ℤ)) := by
  have hD' : 0 < (D : ℤ) := by exact_mod_cast hD
  have hu : 0 < trace a := by unfold trace; positivity
  have hf : 16 * (D : ℤ) ^ 3 * trace a ^ 2 ≠ 0 := ne_of_gt (by positivity)
  let x : ℤ := (D : ℤ) * trace a ^ 2
  let y : ℤ := 4 * (D : ℤ) ^ 2 * trace a * (v : ℤ)
  change product a = D * v ^ 2 ↔ OnCurve D x y
  have he : y ^ 2 - x * (x - D) * (x - 9 * D) =
      (16 * (D : ℤ) ^ 3 * trace a ^ 2) * ((D : ℤ) * (v : ℤ) ^ 2 - (product a : ℤ)) := by
    unfold x y trace product
    push_cast
    ring
  constructor
  · intro h
    have h' : (product a : ℤ) = (D : ℤ) * (v : ℤ) ^ 2 := by exact_mod_cast h
    unfold OnCurve
    apply sub_eq_zero.mp
    rw [he, h', sub_self, mul_zero]
  · intro h
    unfold OnCurve at h
    have hz := sub_eq_zero.mpr h
    rw [he] at hz
    have h' : (D : ℤ) * (v : ℤ) ^ 2 = (product a : ℤ) :=
      sub_eq_zero.mp ((mul_eq_zero.mp hz).resolve_left hf)
    exact_mod_cast h'.symm

theorem powerful_product_iff_saturated_curve_point (a D v : ℕ) (hD : 0 < D)
    (hv : 0 < v) (hsf : Squarefree D) :
    (product a = D * v ^ 2 ∧ (product a).Powerful) ↔
      OnCurve D ((D : ℤ) * trace a ^ 2) (4 * (D : ℤ) ^ 2 * trace a * (v : ℤ)) ∧ D ∣ v := by
  constructor
  · rintro ⟨he, hp⟩
    refine ⟨(product_eq_weighted_sq_iff_onCurve a D v hD).mp he, ?_⟩
    apply (powerful_mul_sq_iff_dvd hD hv hsf).mp
    simpa only [he] using hp
  · rintro ⟨hc, hd⟩
    have he := (product_eq_weighted_sq_iff_onCurve a D v hD).mpr hc
    refine ⟨he, ?_⟩
    rw [he]
    exact (powerful_mul_sq_iff_dvd hD hv hsf).mpr hd

/-- Every positive powerful start supplies a point on at least one of the
squarefree twists, and its root satisfies the saturation condition. -/
theorem powerful_start_iff_exists_saturated_curve_point {a : ℕ} (ha : 0 < a) :
    (product a).Powerful ↔ ∃ D v : ℕ, 0 < D ∧ 0 < v ∧ Squarefree D ∧ D ∣ v ∧
      OnCurve D ((D : ℤ) * trace a ^ 2) (4 * (D : ℤ) ^ 2 * trace a * (v : ℤ)) := by
  constructor
  · intro hp
    obtain ⟨D, v, hD, hv, he, hsf⟩ := Nat.sq_mul_squarefree_of_pos (product_pos ha)
    have hprod : product a = D * v ^ 2 := by
      simpa only [Nat.mul_comm] using he.symm
    obtain ⟨hc, hd⟩ := (powerful_product_iff_saturated_curve_point a D v hD hv hsf).mp ⟨hprod, hp⟩
    exact ⟨D, v, hD, hv, hsf, hd, hc⟩
  · rintro ⟨D, v, hD, hv, hsf, hd, hc⟩
    exact ((powerful_product_iff_saturated_curve_point a D v hD hv hsf).mpr ⟨hc, hd⟩).2

/-- Check the odd trace, the displayed coordinate identities and saturation on
an integral point. Either sign of the ordinate gives the same start. -/
theorem exists_powerful_start_of_lift {D v : ℕ} {x y u : ℤ}
    (hD : 0 < D) (hv : 0 < v) (hsf : Squarefree D)
    (hc : OnCurve D x y) (hu : 5 ≤ u ∧ Odd u) (hx : x = (D : ℤ) * u ^ 2)
    (hy : y = 4 * (D : ℤ) ^ 2 * u * (v : ℤ) ∨
      y = -(4 * (D : ℤ) ^ 2 * u * (v : ℤ))) (hd : D ∣ v) :
    ∃ a : ℕ, 0 < a ∧ trace a = u ∧ product a = D * v ^ 2 ∧ (product a).Powerful := by
  obtain ⟨a, ha, ht⟩ := (trace_iff u).mpr hu
  have hc' : OnCurve D ((D : ℤ) * trace a ^ 2) (4 * (D : ℤ) ^ 2 * trace a * (v : ℤ)) := by
    rw [ht, ← hx]
    rcases hy with hy | hy
    · simpa only [hy] using hc
    · have hneg := (onCurve_neg_iff (D : ℤ) x y).mpr hc
      simpa only [hy, neg_neg] using hneg
  obtain ⟨he, hp⟩ := (powerful_product_iff_saturated_curve_point a D v hD hv hsf).mpr ⟨hc', hd⟩
  exact ⟨a, ha, ht, he, hp⟩

theorem exists_catalogue_length_four_of_start {a : ℕ} (ha : 0 < a)
    (hp : (product a).Powerful) :
    ∃ n : ℕ, (∏ x ∈ Finset.Ioc n (n + 4), x).Powerful := by
  refine ⟨a - 1, ?_⟩
  rw [product_eq_catalogue_block, show a - 1 + 1 = a by omega]
  exact hp

theorem catalogue_length_four_iff :
    (∃ n : ℕ, (∏ x ∈ Finset.Ioc n (n + 4), x).Powerful) ↔
      ∃ a : ℕ, 0 < a ∧ (product a).Powerful := by
  constructor
  · rintro ⟨n, hp⟩
    exact ⟨n + 1, by omega, by simpa only [product_eq_catalogue_block] using hp⟩
  · rintro ⟨a, ha, hp⟩
    exact exists_catalogue_length_four_of_start ha hp

example : OnCurve 6 150 1440 ∧ ¬ (6 : ℕ) ∣ 2 := by
  constructor
  · norm_num [OnCurve]
  · decide

#print axioms product_eq_catalogue_block
#print axioms powerful_pair_of_product
#print axioms product_strictMono
#print axioms powerful_product_iff_saturated_curve_point
#print axioms powerful_start_iff_exists_saturated_curve_point
#print axioms exists_powerful_start_of_lift
#print axioms catalogue_length_four_iff

end Erdos137Four
