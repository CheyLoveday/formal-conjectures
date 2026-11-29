/-
A343099 prime transport, PT2.1: the mod-`p` eigenline has exactly `p^2` elements.

`source/prime-transport/PROOF.md` PT2.1: for a pure quaternion `alpha` with
`alpha^2 = -d` over `F_p` and `r != 0` with `r^2 = -d`, left multiplication by
`alpha` on `F_p^4` has eigenspaces for `r` and `-r` of dimension two, hence
`T = L_alpha - r` has image of cardinality `p^2`.

Proved here over an arbitrary field with a `Fintype` instance, with no
hypothesis of primality:

* `fac_zero`, `fac_zero'` : `(alpha - r)(alpha + r) = 0`, the factorisation that
  makes `alpha` split with the two eigenvalues;
* `splitEquiv` : the two eigenspaces are a direct sum of the whole algebra;
* `exists_anticomm_unit` : a pure `alpha` of nonzero norm has an invertible pure
  `u` anticommuting with it (needed because the conjugation involution exchanges
  *left* kernels only with *right* kernels);
* `card_eigen_of_pure` : `# kernel (L_alpha - r) = #F^2`;
* `card_range_of_pure` : `# image (L_alpha - r) = #F^2`.

No `sorry`, no extra axioms, no `native_decide`.
-/
import Mathlib

namespace A343099.PT21

open Quaternion

/-! ### 0. `Quaternion R` inherits finiteness and decidable equality from `R` -/

instance instFintypeQuaternion (R : Type*) [Zero R] [One R] [Neg R] [Fintype R] :
    Fintype (Quaternion R) :=
  Fintype.ofEquiv (Fin 4 → R) (Quaternion.equivTuple R).symm

instance instDecidableEqQuaternion (R : Type*) [Zero R] [One R] [Neg R] [DecidableEq R] :
    DecidableEq (Quaternion R) :=
  (Quaternion.equivTuple R).decidableEq

theorem card_quaternion (R : Type*) [Zero R] [One R] [Neg R] [Fintype R] :
    Fintype.card (Quaternion R) = Fintype.card R ^ 4 := by
  rw [Fintype.card_congr (Quaternion.equivTuple R), Fintype.card_fun]
  simp [Fintype.card_fin]

variable {F : Type*} [Field F]

/-! ### 1. Scalars are central -/

theorem mul_coe (a : Quaternion F) (r : F) :
    a * (r : Quaternion F) = (r : Quaternion F) * a := by
  ext <;>
    simp [Quaternion.re_mul, Quaternion.imI_mul, Quaternion.imJ_mul, Quaternion.imK_mul, mul_comm]

theorem mul_coe_apply (a : Quaternion F) (r : F) (x : Quaternion F) :
    a * ((r : Quaternion F) * x) = (r : Quaternion F) * (a * x) := by
  rw [← mul_assoc, mul_coe, mul_assoc]

theorem coe_mul_coe_mul (c r : F) (z : Quaternion F) :
    (c : Quaternion F) * ((r : Quaternion F) * z) = (r : Quaternion F) * ((c : Quaternion F) * z) := by
  rw [← mul_assoc, mul_coe, mul_assoc]

theorem coe_mul_neg_coe_mul (c r : F) (z : Quaternion F) :
    (c : Quaternion F) * ((-(r : Quaternion F)) * z) =
      (-(r : Quaternion F)) * ((c : Quaternion F) * z) := by
  rw [← Quaternion.coe_neg, coe_mul_coe_mul, Quaternion.coe_neg]

theorem coe_inv_mul_coe {c : F} (hc : c ≠ 0) (x : Quaternion F) :
    ((c⁻¹ : F) : Quaternion F) * ((c : Quaternion F) * x) = x := by
  rw [← mul_assoc, ← Quaternion.coe_mul, inv_mul_cancel₀ hc, Quaternion.coe_one, one_mul]

theorem coe_two_mul (r : F) :
    ((2 * r : F) : Quaternion F) = (r : Quaternion F) + (r : Quaternion F) := by
  rw [show 2 * r = r + r by ring, Quaternion.coe_add]

/-! ### 2. The eigenline map and its two eigenspaces -/

/-- `T alpha r` is left multiplication by `alpha - r`. -/
def T (alpha : Quaternion F) (r : F) (x : Quaternion F) : Quaternion F :=
  (alpha - (r : Quaternion F)) * x

theorem T_def (alpha : Quaternion F) (r : F) (x : Quaternion F) :
    T alpha r x = (alpha - (r : Quaternion F)) * x := rfl

theorem fac_zero {alpha : Quaternion F} {d r : F} (halpha : alpha * alpha = -(d : Quaternion F))
    (hr : r * r = -d) : (alpha - (r : Quaternion F)) * (alpha + (r : Quaternion F)) = 0 := by
  rw [sub_mul, mul_add, mul_add, mul_coe, ← Quaternion.coe_mul, hr, Quaternion.coe_neg, halpha]
  abel

theorem fac_zero' {alpha : Quaternion F} {d r : F} (halpha : alpha * alpha = -(d : Quaternion F))
    (hr : r * r = -d) : (alpha + (r : Quaternion F)) * (alpha - (r : Quaternion F)) = 0 := by
  rw [mul_sub, add_mul, add_mul, mul_coe, ← Quaternion.coe_mul, hr, Quaternion.coe_neg, halpha]
  abel

theorem T_plus {alpha : Quaternion F} {d r : F} (halpha : alpha * alpha = -(d : Quaternion F))
    (hr : r * r = -d) (x : Quaternion F) :
    alpha * (alpha * x + (r : Quaternion F) * x) =
      (r : Quaternion F) * (alpha * x + (r : Quaternion F) * x) := by
  have h1 : alpha * (alpha * x + (r : Quaternion F) * x) -
      (r : Quaternion F) * (alpha * x + (r : Quaternion F) * x) = 0 := by
    rw [← sub_mul, ← add_mul, ← mul_assoc, fac_zero halpha hr, zero_mul]
  exact sub_eq_zero.mp h1

theorem T_minus {alpha : Quaternion F} {d r : F} (halpha : alpha * alpha = -(d : Quaternion F))
    (hr : r * r = -d) (x : Quaternion F) :
    alpha * (alpha * x - (r : Quaternion F) * x) =
      (-(r : Quaternion F)) * (alpha * x - (r : Quaternion F) * x) := by
  have h1 : (alpha + (r : Quaternion F)) * (alpha * x - (r : Quaternion F) * x) = 0 := by
    rw [← sub_mul, ← mul_assoc, fac_zero' halpha hr, zero_mul]
  rw [add_mul] at h1
  have h2 : alpha * (alpha * x - (r : Quaternion F) * x) =
      -((r : Quaternion F) * (alpha * x - (r : Quaternion F) * x)) :=
    eq_neg_of_add_eq_zero_left h1
  rw [h2, neg_mul]

theorem T_minus' {alpha : Quaternion F} {d r : F} (halpha : alpha * alpha = -(d : Quaternion F))
    (hr : r * r = -d) (x : Quaternion F) :
    alpha * ((r : Quaternion F) * x - alpha * x) =
      (-(r : Quaternion F)) * ((r : Quaternion F) * x - alpha * x) := by
  have h := T_minus halpha hr x
  have hz : ((r : Quaternion F) * x - alpha * x) =
      -(alpha * x - (r : Quaternion F) * x) := by abel
  rw [hz, mul_neg, mul_neg, h]

theorem T_smul (alpha : Quaternion F) (r c : F) (x : Quaternion F) :
    T alpha r (c • x) = c • T alpha r x := by
  rw [T, T, mul_smul_comm]

/-! ### 3. The two eigenspaces are complementary -/

/-- The projection onto the `r`-eigenspace. -/
noncomputable def P (alpha : Quaternion F) (r : F) (x : Quaternion F) : Quaternion F :=
  (((2 * r)⁻¹ : F) : Quaternion F) * (alpha * x + (r : Quaternion F) * x)

/-- The projection onto the `(-r)`-eigenspace. -/
noncomputable def N (alpha : Quaternion F) (r : F) (x : Quaternion F) : Quaternion F :=
  (((2 * r)⁻¹ : F) : Quaternion F) * ((r : Quaternion F) * x - alpha * x)

theorem P_spec {alpha : Quaternion F} {d r : F} (halpha : alpha * alpha = -(d : Quaternion F))
    (hr : r * r = -d) (x : Quaternion F) :
    alpha * P alpha r x = (r : Quaternion F) * P alpha r x := by
  have h := T_plus (d := d) halpha hr x
  rw [P, mul_coe_apply, h, coe_mul_coe_mul]

theorem N_spec {alpha : Quaternion F} {d r : F} (halpha : alpha * alpha = -(d : Quaternion F))
    (hr : r * r = -d) (x : Quaternion F) :
    alpha * N alpha r x = (-(r : Quaternion F)) * N alpha r x := by
  have h := T_minus' (d := d) halpha hr x
  rw [N, mul_coe_apply, h, coe_mul_neg_coe_mul]

theorem P_add_N {alpha : Quaternion F} {r : F} (h2r : 2 * r ≠ 0) (x : Quaternion F) :
    P alpha r x + N alpha r x = x := by
  rw [P, N, ← mul_add]
  have hbracket : alpha * x + (r : Quaternion F) * x + ((r : Quaternion F) * x - alpha * x) =
      ((2 * r : F) : Quaternion F) * x := by
    rw [coe_two_mul, add_mul]
    abel
  rw [hbracket, coe_inv_mul_coe h2r]

theorem P_add_of_mem {alpha : Quaternion F} {r : F} (h2r : 2 * r ≠ 0) {p q : Quaternion F}
    (hp : alpha * p = (r : Quaternion F) * p) (hq : alpha * q = (-(r : Quaternion F)) * q) :
    P alpha r (p + q) = p := by
  rw [P]
  have hkey : alpha * (p + q) + (r : Quaternion F) * (p + q) =
      ((2 * r : F) : Quaternion F) * p := by
    rw [mul_add, hp, hq, mul_add, neg_mul, coe_two_mul, add_mul]
    abel
  rw [hkey, coe_inv_mul_coe h2r]

theorem N_add_of_mem {alpha : Quaternion F} {r : F} (h2r : 2 * r ≠ 0) {p q : Quaternion F}
    (hp : alpha * p = (r : Quaternion F) * p) (hq : alpha * q = (-(r : Quaternion F)) * q) :
    N alpha r (p + q) = q := by
  rw [N]
  have hkey : (r : Quaternion F) * (p + q) - alpha * (p + q) =
      ((2 * r : F) : Quaternion F) * q := by
    rw [mul_add alpha p q, mul_add ((r : F) : Quaternion F) p q, hp, hq, neg_mul, coe_two_mul,
      add_mul]
    abel
  rw [hkey, coe_inv_mul_coe h2r]

/-- **PT2.1, the direct sum.**  The `r`-eigenspace and the `(-r)`-eigenspace of left
multiplication by `alpha` decompose the whole quaternion algebra. -/
noncomputable def splitEquiv {alpha : Quaternion F} {d r : F}
    (halpha : alpha * alpha = -(d : Quaternion F)) (hr : r * r = -d) (h2r : 2 * r ≠ 0) :
    {x : Quaternion F // alpha * x = (r : Quaternion F) * x} ×
        {x : Quaternion F // alpha * x = (-(r : Quaternion F)) * x} ≃ Quaternion F where
  toFun p := p.1.1 + p.2.1
  invFun x := (⟨P alpha r x, P_spec halpha hr x⟩, ⟨N alpha r x, N_spec halpha hr x⟩)
  left_inv p := by
    obtain ⟨⟨p, hp⟩, ⟨q, hq⟩⟩ := p
    have h1 : P alpha r (p + q) = p := P_add_of_mem h2r hp hq
    have h2 : N alpha r (p + q) = q := N_add_of_mem h2r hp hq
    simp only [Prod.mk.injEq, Subtype.mk.injEq]
    exact ⟨h1, h2⟩
  right_inv x := by
    simp only
    exact P_add_N h2r x

theorem card_split {alpha : Quaternion F} {d r : F} (halpha : alpha * alpha = -(d : Quaternion F))
    (hr : r * r = -d) (h2r : 2 * r ≠ 0) [Fintype F] [DecidableEq F] :
    Fintype.card {x : Quaternion F // alpha * x = (r : Quaternion F) * x} *
        Fintype.card {x : Quaternion F // alpha * x = (-(r : Quaternion F)) * x} =
      Fintype.card F ^ 4 := by
  rw [← Fintype.card_prod, Fintype.card_congr (splitEquiv halpha hr h2r), card_quaternion]

/-! ### 4. An invertible pure element anticommuting with a pure element -/

theorem exists_anticomm_unit {alpha : Quaternion F} (h2 : (2 : F) ≠ 0) (hpure : alpha.re = 0)
    (hN : Quaternion.normSq alpha ≠ 0) :
    ∃ u : Quaternion F, u.re = 0 ∧ Quaternion.normSq u ≠ 0 ∧ u * alpha + alpha * u = 0 := by
  rcases alpha with ⟨z, a, b, c⟩
  simp only at hpure
  subst hpure
  have hd : a ^ 2 + b ^ 2 + c ^ 2 ≠ 0 := by
    intro h
    apply hN
    rw [Quaternion.normSq_def']
    simpa using h
  by_cases h1 : b ^ 2 + c ^ 2 ≠ 0
  · refine ⟨⟨0, 0, c, -b⟩, rfl, ?_, ?_⟩
    · have hval : Quaternion.normSq (⟨0, 0, c, -b⟩ : Quaternion F) = b ^ 2 + c ^ 2 := by
        rw [Quaternion.normSq_def']
        ring
      rw [hval]
      exact h1
    · ext <;> simp <;> ring
  · push_neg at h1
    by_cases h2' : c ^ 2 + a ^ 2 ≠ 0
    · refine ⟨⟨0, -c, 0, a⟩, rfl, ?_, ?_⟩
      · have hval : Quaternion.normSq (⟨0, -c, 0, a⟩ : Quaternion F) = c ^ 2 + a ^ 2 := by
          rw [Quaternion.normSq_def']
          ring
        rw [hval]
        exact h2'
      · ext <;> simp <;> ring
    · push_neg at h2'
      have ha : a ≠ 0 := by
        rintro rfl
        have hc : c = 0 := by
          have hh : c ^ 2 = 0 := by simpa using h2'
          rw [pow_two] at hh
          exact mul_self_eq_zero.mp hh
        have hb : b = 0 := by
          have hh : b ^ 2 = 0 := by
            rw [hc] at h1
            simpa using h1
          rw [pow_two] at hh
          exact mul_self_eq_zero.mp hh
        exact hd (by rw [hb, hc]; ring)
      refine ⟨⟨0, b, -a, 0⟩, rfl, ?_, ?_⟩
      · have hval : Quaternion.normSq (⟨0, b, -a, 0⟩ : Quaternion F) = a ^ 2 + b ^ 2 := by
          rw [Quaternion.normSq_def']
          ring
        rw [hval]
        have hba : b ^ 2 = a ^ 2 := by linear_combination h1 - h2'
        have hsum : a ^ 2 + b ^ 2 = 2 * a ^ 2 := by rw [hba]; ring
        rw [hsum]
        exact mul_ne_zero h2 (pow_ne_zero 2 ha)
      · ext <;> simp <;> ring

/-! ### 5. Equal cardinalities of the two eigenspaces -/

theorem card_eq_anticomm {alpha : Quaternion F} {r : F} {u : Quaternion F}
    (hu : u * alpha + alpha * u = 0) (huN : Quaternion.normSq u ≠ 0) [Fintype F]
    [DecidableEq F] :
    Fintype.card {x : Quaternion F // alpha * x = (r : Quaternion F) * x} =
      Fintype.card {x : Quaternion F // alpha * x = (-(r : Quaternion F)) * x} := by
  have hcomm : alpha * u = -(u * alpha) := by
    rw [eq_neg_iff_add_eq_zero, add_comm]
    exact hu
  have hinj : ∀ x y : Quaternion F, u * x = u * y → x = y := by
    intro x y hxy
    have h1 : u * (x - y) = 0 := by rw [mul_sub, hxy, sub_self]
    have h2 : Quaternion.normSq u • (x - y) = 0 := by
      have hh := congrArg (fun z => star u * z) h1
      simpa [← mul_assoc, Quaternion.star_mul_self, Quaternion.coe_mul_eq_smul] using hh
    rcases smul_eq_zero.mp h2 with h | h
    · exact absurd h huN
    · exact sub_eq_zero.mp h
  apply Nat.le_antisymm
  · refine Fintype.card_le_of_injective
      (fun x : {x : Quaternion F // alpha * x = (r : Quaternion F) * x} =>
        (⟨u * x.1, ?_⟩ : {y : Quaternion F // alpha * y = (-(r : Quaternion F)) * y})) ?_
    · rw [← mul_assoc, hcomm, neg_mul, mul_assoc, x.2, mul_coe_apply, neg_mul]
    · intro x y hxy
      exact Subtype.ext (hinj x.1 y.1 (congrArg Subtype.val hxy))
  · refine Fintype.card_le_of_injective
      (fun x : {x : Quaternion F // alpha * x = (-(r : Quaternion F)) * x} =>
        (⟨u * x.1, ?_⟩ : {y : Quaternion F // alpha * y = (r : Quaternion F) * y})) ?_
    · rw [← mul_assoc, hcomm, neg_mul, mul_assoc, x.2, neg_mul, mul_neg, mul_coe_apply, neg_neg]
    · intro x y hxy
      exact Subtype.ext (hinj x.1 y.1 (congrArg Subtype.val hxy))

/-! ### 6. PT2.1: the kernel of `L_alpha - r` has `#F^2` elements -/

theorem normSq_of_pure {alpha : Quaternion F} {d : F} (halpha : alpha * alpha = -(d : Quaternion F))
    (hpure : alpha.re = 0) : Quaternion.normSq alpha = d := by
  have hstar : star alpha = -alpha := by
    ext <;>
      simp [Quaternion.re_star, Quaternion.imI_star, Quaternion.imJ_star, Quaternion.imK_star,
        hpure]
  rw [Quaternion.normSq_def, hstar, mul_neg, halpha, neg_neg, Quaternion.re_coe]

theorem card_eigen_of_pure {alpha : Quaternion F} {d r : F}
    (halpha : alpha * alpha = -(d : Quaternion F)) (hr : r * r = -d) (hd : d ≠ 0)
    (hr0 : r ≠ 0) (h2 : (2 : F) ≠ 0) (hpure : alpha.re = 0) [Fintype F] [DecidableEq F] :
    Fintype.card {x : Quaternion F // alpha * x = (r : Quaternion F) * x} =
      Fintype.card F ^ 2 := by
  have h2r : 2 * r ≠ 0 := mul_ne_zero h2 hr0
  have hnorm : Quaternion.normSq alpha ≠ 0 := by rw [normSq_of_pure halpha hpure]; exact hd
  obtain ⟨u, -, huN, hu⟩ := exists_anticomm_unit (alpha := alpha) h2 hpure hnorm
  have heq := card_eq_anticomm (alpha := alpha) (r := r) hu huN (F := F)
  have hsplit := card_split (alpha := alpha) (d := d) (r := r) halpha hr h2r (F := F)
  rw [← heq] at hsplit
  have key : Fintype.card {x : Quaternion F // alpha * x = (r : Quaternion F) * x} ^ 2 =
      (Fintype.card F ^ 2) ^ 2 := by
    rw [pow_two, pow_two, hsplit]
    ring
  have hmono : ∀ a b : ℕ, a < b → a ^ 2 < b ^ 2 := by
    intro a b hab
    rw [pow_two, pow_two]
    exact mul_self_lt_mul_self (Nat.zero_le a) hab
  rcases lt_trichotomy (Fintype.card {x : Quaternion F // alpha * x = (r : Quaternion F) * x})
      (Fintype.card F ^ 2) with hlt | heq2 | hgt
  · have h2 : (Fintype.card {x : Quaternion F // alpha * x = (r : Quaternion F) * x}) ^ 2 <
        (Fintype.card F ^ 2) ^ 2 := hmono _ _ hlt
    rw [key] at h2
    exact absurd h2 (lt_irrefl _)
  · exact heq2
  · have h2 : (Fintype.card F ^ 2) ^ 2 <
        (Fintype.card {x : Quaternion F // alpha * x = (r : Quaternion F) * x}) ^ 2 :=
      hmono _ _ hgt
    rw [key] at h2
    exact absurd h2 (lt_irrefl _)

theorem card_neg_eigen_of_pure {alpha : Quaternion F} {d r : F}
    (halpha : alpha * alpha = -(d : Quaternion F)) (hr : r * r = -d) (hd : d ≠ 0)
    (hr0 : r ≠ 0) (h2 : (2 : F) ≠ 0) (hpure : alpha.re = 0) [Fintype F] [DecidableEq F] :
    Fintype.card {x : Quaternion F // alpha * x = (-(r : Quaternion F)) * x} =
      Fintype.card F ^ 2 := by
  have hr' : (-r) * (-r) = -d := by rw [neg_mul_neg]; exact hr
  have hr0' : (-r) ≠ 0 := neg_ne_zero.mpr hr0
  have h := card_eigen_of_pure (alpha := alpha) (d := d) (r := -r) halpha hr' hd hr0' h2 hpure
  rwa [Quaternion.coe_neg] at h

/-! ### 7. PT2.1, image form: the eigenline map has image of cardinality `#F^2` -/

theorem range_T_eq {alpha : Quaternion F} {d r : F} (halpha : alpha * alpha = -(d : Quaternion F))
    (hr : r * r = -d) (h2r : 2 * r ≠ 0) :
    Set.range (fun x : Quaternion F => T alpha r x) =
      {y | alpha * y = (-(r : Quaternion F)) * y} := by
  ext y
  constructor
  · rintro ⟨x, rfl⟩
    simpa [T, sub_mul] using T_minus halpha hr x
  · intro hy
    refine ⟨((2 * r)⁻¹ : F) • (-y), ?_⟩
    change T alpha r (((2 * r)⁻¹ : F) • (-y)) = y
    have hTy : T alpha r (-y) = ((2 * r : F) : Quaternion F) * y := by
      have h1 : T alpha r (-y) = alpha * (-y) - (r : Quaternion F) * (-y) := by
        rw [T, sub_mul]
      rw [h1, mul_neg, mul_neg, hy, neg_mul, neg_neg, coe_two_mul, add_mul]
      abel
    rw [T_smul, hTy, ← Quaternion.coe_mul_eq_smul, ← mul_assoc, ← Quaternion.coe_mul,
      inv_mul_cancel₀ h2r, Quaternion.coe_one, one_mul]

theorem card_range_of_pure {alpha : Quaternion F} {d r : F}
    (halpha : alpha * alpha = -(d : Quaternion F)) (hr : r * r = -d) (hd : d ≠ 0)
    (hr0 : r ≠ 0) (h2 : (2 : F) ≠ 0) (hpure : alpha.re = 0) [Fintype F] [DecidableEq F] :
    Fintype.card (Set.range (fun x : Quaternion F => T alpha r x)) = Fintype.card F ^ 2 := by
  have h2r : 2 * r ≠ 0 := mul_ne_zero h2 hr0
  have hnorm : Quaternion.normSq alpha ≠ 0 := by rw [normSq_of_pure halpha hpure]; exact hd
  obtain ⟨u, -, huN, hu⟩ := exists_anticomm_unit (alpha := alpha) h2 hpure hnorm
  have heq := card_eq_anticomm (alpha := alpha) (r := r) hu huN (F := F)
  have hker := card_eigen_of_pure (F := F) halpha hr hd hr0 h2 hpure
  have hrange := range_T_eq (d := d) halpha hr h2r
  have hmem : ∀ z : Quaternion F,
      (alpha * z = (-(r : Quaternion F)) * z) ↔ z ∈ Set.range (fun x : Quaternion F => T alpha r x) := by
    intro z
    simp only [Set.mem_setOf_eq, hrange]
  have h1 : Fintype.card (Set.range (fun x : Quaternion F => T alpha r x)) =
      Fintype.card {y : Quaternion F // alpha * y = (-(r : Quaternion F)) * y} := by
    refine Fintype.card_congr
      ⟨fun y => ⟨y.1, ?_⟩, fun y => ⟨y.1, ?_⟩, fun y => rfl, fun y => rfl⟩
    · exact (hmem y.1).mpr y.2
    · exact (hmem y.1).mp y.2
  rw [h1, ← heq]
  exact hker

end A343099.PT21

/-! ### 8. Axiom audit -/

#print axioms A343099.PT21.card_quaternion
#print axioms A343099.PT21.fac_zero
#print axioms A343099.PT21.fac_zero'
#print axioms A343099.PT21.T_plus
#print axioms A343099.PT21.T_minus
#print axioms A343099.PT21.splitEquiv
#print axioms A343099.PT21.card_split
#print axioms A343099.PT21.exists_anticomm_unit
#print axioms A343099.PT21.card_eq_anticomm
#print axioms A343099.PT21.normSq_of_pure
#print axioms A343099.PT21.card_eigen_of_pure
#print axioms A343099.PT21.range_T_eq
#print axioms A343099.PT21.card_neg_eigen_of_pure
#print axioms A343099.PT21.card_range_of_pure
