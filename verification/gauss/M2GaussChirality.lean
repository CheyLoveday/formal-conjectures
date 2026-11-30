/-
# A343099 / ATK-GAUSS-EMBEDDING-01 (worker m2):
# chirality splitting of the 24-families, and the failure of the
# halved-complementary-form correspondence to be a class bijection

Two independent, machine-checked contributions to the squarefree Gauss problem
`24 * hPrim n ≤ r3prim n` (`A343099Audit.OneSidedGauss`).

## 1. A new injection: transposition doubling

`A343099/GaussFamilies.lean` proves that the `24` sign/rotation maps act freely on
the primitive representations of `n ≡ 3 (mod 8)`, `n > 3`, i.e. `famSet v` has `24`
elements.  It never says when two families are *different*.  This file proves the
chirality criterion:

  `famSet v` and `famSet (swapv v)` are disjoint whenever `|v 0|, |v 1|, |v 2|` are
  pairwise distinct.

Reason: the absolute values of a family member are `|v (rot k i)|`; two families
that share a member would force `rot k = swp ∘ rot k'`, which is impossible because
the transposition is not a cyclic rotation.  Consequently such a `v` forces
`48 ≤ r3prim n`, hence `24 * hPrim n ≤ r3prim n` as soon as `hPrim n ≤ 2`.

## 2. The obstruction: the halved complementary form is not a class bijection

`A343099/BasisChange.lean` shows that the map `v ↦` proper class of the halved
complementary form `(nrm u / 2, dot u w, nrm w / 2)` (`cross u w = v`) is well
defined, and that at `n = 51` it is not *surjective*.  Here we prove the
complementary defect: at `n = 35` it is not *injective* — in the sharpest form,
two distinct `24`-families have *literally the same* halved form.

`v = (1,3,5)` and `v' = (3,1,5) = swapv v` are transposes, hence lie in disjoint
`24`-families (part 1).  The normalized pairs `((-9,-2,3),(-2,-1,1))` for `v` and
`((-7,6,3),(-2,1,1))` for `v'` both have halved form `(47,23,3)`.

So no "proper class ↔ 24-family" bijection can be extracted from the
orthogonal-complement construction: the Gauss selection must be genuinely
non-canonical.  Together with `BasisChange.not_surjective_at_51` this pins the
exact failure mode of the embedding map proposed in the attack card.

No `sorry`, no custom axiom, no `native_decide`.
-/
import A343099.GaussFamilies
import A343099.BasisChange

namespace M2

set_option maxRecDepth 10000

open A343099Audit
open A343099.GaussBasis (cross dot nrm)

/-! ## 0. Membership arithmetic for `primRepTriples` -/

/-- Box-free membership criterion for `primRepTriples`: the explicit finite box
carries no extra content in the convenient direction. -/
theorem mem_primRepTriples_of_arith {n : ℕ} {a b c : ℤ}
    (h1 : -((n : ℤ)) ≤ a) (h2 : a ≤ (n : ℤ))
    (h3 : -((n : ℤ)) ≤ b) (h4 : b ≤ (n : ℤ))
    (h5 : -((n : ℤ)) ≤ c) (h6 : c ≤ (n : ℤ))
    (hsum : a ^ 2 + b ^ 2 + c ^ 2 = (n : ℤ))
    (hgcd : Int.gcd a (Int.gcd b c) = 1) :
    ((a, b, c) : ℤ × ℤ × ℤ) ∈ primRepTriples n := by
  have hmem : ((a, b, c) : ℤ × ℤ × ℤ) ∈
      (Finset.Icc (-((n : ℤ))) (n : ℤ)) ×ˢ
        ((Finset.Icc (-((n : ℤ))) (n : ℤ)) ×ˢ
          (Finset.Icc (-((n : ℤ))) (n : ℤ))) := by
    simp only [Finset.mem_product, Finset.mem_Icc]
    exact ⟨⟨h1, h2⟩, ⟨h3, h4⟩, ⟨h5, h6⟩⟩
  exact Finset.mem_filter.mpr ⟨hmem, hsum, hgcd⟩

/-! ## 1. The transposition and the chirality criterion -/

/-- The transposition of the first two coordinates on indices. -/
def swp : Fin 3 → Fin 3
  | 0 => 1
  | 1 => 0
  | 2 => 2

/-- Transposition of the first two coordinates of a vector. -/
def swapv (v : Fin 3 → ℤ) : Fin 3 → ℤ := fun i => v (swp i)

@[simp] lemma swapv_zero (v : Fin 3 → ℤ) : swapv v 0 = v 1 := rfl
@[simp] lemma swapv_one (v : Fin 3 → ℤ) : swapv v 1 = v 0 := rfl
@[simp] lemma swapv_two (v : Fin 3 → ℤ) : swapv v 2 = v 2 := rfl

/-- Membership in a family, unwound. -/
lemma mem_famSet_iff {v : Fin 3 → ℤ} {x : ℤ × ℤ × ℤ} :
    x ∈ famSet v ↔ ∃ (k : Fin 3) (b : Fin 3 → Bool), tripleOf (fam v k b) = x := by
  simp only [famSet, Finset.mem_image, Finset.mem_univ, true_and]
  constructor
  · rintro ⟨⟨k, b⟩, h⟩; exact ⟨k, b, h⟩
  · rintro ⟨k, b, h⟩; exact ⟨⟨k, b⟩, h⟩

/-- If the three absolute values of `v` are pairwise distinct, they separate the
coordinates. -/
lemma abs_inj_of_distinct {v : Fin 3 → ℤ}
    (h : |v 0| ≠ |v 1| ∧ |v 0| ≠ |v 2| ∧ |v 1| ≠ |v 2|) :
    ∀ i j : Fin 3, |v i| = |v j| → i = j := by
  intro i j hij
  fin_cases i <;> fin_cases j <;> simp_all

/-- No cyclic rotation equals the transposition composed with a cyclic rotation. -/
lemma no_perm (k k' : Fin 3) : ¬ ∀ i : Fin 3, rot k i = swp (rot k' i) := by
  intro h
  fin_cases k <;> fin_cases k' <;>
    (have h0 := h 0; have h1 := h 1; simp [rot, swp] at h0 h1)

/-- **Chirality splitting.**  For a primitive representation of `n ≡ 3 (mod 8)`,
`n > 3`, whose three absolute values are pairwise distinct, the `24`-family of `v`
and the `24`-family of its transposition are disjoint. -/
theorem famSet_swapv_disjoint {n : ℕ} (_hn8 : n % 8 = 3) (_hn3 : 3 < n)
    {v : Fin 3 → ℤ}
    (h : |v 0| ≠ |v 1| ∧ |v 0| ≠ |v 2| ∧ |v 1| ≠ |v 2|) :
    Disjoint (famSet v) (famSet (swapv v)) := by
  classical
  rw [Finset.disjoint_iff_inter_eq_empty, ← Finset.not_nonempty_iff_eq_empty]
  rintro ⟨y, hy⟩
  rw [Finset.mem_inter] at hy
  obtain ⟨k, b, hkb⟩ := mem_famSet_iff.mp hy.1
  obtain ⟨k', b', hkb'⟩ := mem_famSet_iff.mp hy.2
  have h1 : fam v k b = vecOf y := by rw [← hkb]; simp
  have h2 : fam (swapv v) k' b' = vecOf y := by rw [← hkb']; simp
  have hinj := abs_inj_of_distinct h
  refine no_perm k k' ?_
  intro i
  apply hinj
  have e1 : |v (rot k i)| = |vecOf y i| := by
    rw [← abs_fam v k b i, h1]
  have e2 : |v (swp (rot k' i))| = |vecOf y i| := by
    have hh := abs_fam (swapv v) k' b' i
    rw [h2] at hh
    exact hh.symm
  rw [e1, e2]

/-- The transposition of a primitive representation is again one. -/
theorem swapv_mem {n : ℕ} {v : Fin 3 → ℤ} (hv : tripleOf v ∈ primRepTriples n) :
    tripleOf (swapv v) ∈ primRepTriples n := by
  have hs := prim_sum_sq hv
  have hg := prim_gcd hv
  have hs' : v 0 ^ 2 + v 1 ^ 2 + v 2 ^ 2 = (n : ℤ) := by simpa [tripleOf] using hs
  have hg' : Int.gcd (v 0) (Int.gcd (v 1) (v 2)) = 1 := by simpa [tripleOf] using hg
  have hb := prim_abs_le hv
  obtain ⟨hb1, hb2, hb3⟩ := hb
  simp only [tripleOf] at hb1 hb2 hb3
  have hgcd' : Int.gcd (v 1) (Int.gcd (v 0) (v 2)) = 1 := by
    rw [← Int.gcd_assoc (v 1) (v 0) (v 2), Int.gcd_comm (v 1) (v 0),
      Int.gcd_assoc (v 0) (v 1) (v 2)]
    exact hg'
  refine mem_primRepTriples_of_arith (a := v 1) (b := v 0) (c := v 2) ?_ ?_ ?_ ?_ ?_ ?_
    ?_ hgcd'
  · exact (abs_le.mp hb2).1
  · exact (abs_le.mp hb2).2
  · exact (abs_le.mp hb1).1
  · exact (abs_le.mp hb1).2
  · exact (abs_le.mp hb3).1
  · exact (abs_le.mp hb3).2
  · rw [show (v 1) ^ 2 + (v 0) ^ 2 + (v 2) ^ 2 = v 0 ^ 2 + v 1 ^ 2 + v 2 ^ 2 by ring]
    exact hs'


/-- The sign pattern that turns `v` into its transposition, used when
`|v 0| = |v 1|`. -/
def bof (v : Fin 3 → ℤ) : Fin 3 → Bool
  | 0 => decide (v 1 = v 0)
  | 1 => decide (v 0 = v 1)
  | 2 => true

/-- **The transposition stabiliser.**  If the first two absolute values agree, the
transposition of `v` already lies in the `24`-family of `v`; then the two families
coincide and there is no doubling.  This is the exact complement of
`famSet_swapv_disjoint` at the `(0,1)` pair. -/
theorem swapv_mem_famSet_of_abs_eq {v : Fin 3 → ℤ} (h : |v 0| = |v 1|) :
    tripleOf (swapv v) ∈ famSet v := by
  have hdisj : v 0 = v 1 ∨ v 0 = -v 1 := abs_eq_abs.mp h
  have key : fam v 0 (bof v) = swapv v := by
    funext i
    fin_cases i
    · show signOf (bof v 0) * v (rot 0 0) = v (swp 0)
      simp only [bof, rot_zero, swp]
      by_cases hv : v 1 = v 0
      · simp [signOf, hv]
      · have hv' : v 0 = -v 1 := by
          rcases hdisj with h1 | h1
          · exact absurd h1.symm hv
          · exact h1
        have hb : decide (v 1 = v 0) = false := by simp [hv]
        rw [hb]
        norm_num [signOf]
        omega
    · show signOf (bof v 1) * v (rot 0 1) = v (swp 1)
      simp only [bof, rot_zero, swp]
      by_cases hv : v 0 = v 1
      · simp [signOf, hv]
      · have hv' : v 0 = -v 1 := by
          rcases hdisj with h1 | h1
          · exact absurd h1 hv
          · exact h1
        have hb : decide (v 0 = v 1) = false := by simp [hv]
        rw [hb]
        norm_num [signOf]
        omega
    · show signOf (bof v 2) * v (rot 0 2) = v (swp 2)
      simp [bof, rot_zero, swp, signOf]
  rw [← key]
  exact mem_famSet_iff.mpr ⟨0, bof v, rfl⟩

/-- Consequently, equal first two absolute values make the transposition trivial
on families: there is no chirality splitting. -/
theorem not_disjoint_famSet_swapv {n : ℕ} {v : Fin 3 → ℤ}
    (hv : tripleOf v ∈ primRepTriples n) (h : |v 0| = |v 1|) :
    ¬ Disjoint (famSet v) (famSet (swapv v)) := by
  intro hd
  have hw : tripleOf (swapv v) ∈ primRepTriples n := swapv_mem hv
  have h1 : tripleOf (swapv v) ∈ famSet (swapv v) := by
    refine mem_famSet_iff.mpr ⟨0, (fun _ => true), ?_⟩
    have : fam (swapv v) 0 (fun _ => true) = swapv v := by
      funext i
      simp [fam, signOf, rot_zero]
    rw [this]
  have h2 : tripleOf (swapv v) ∈ famSet v := swapv_mem_famSet_of_abs_eq h
  exact (Finset.disjoint_left.mp hd) h2 h1

/-- **Transposition doubling.**  A single primitive representation with pairwise
distinct absolute values already forces `48 ≤ r3prim n`. -/
theorem fortyeight_le_r3prim {n : ℕ} (hn8 : n % 8 = 3) (hn3 : 3 < n) {v : Fin 3 → ℤ}
    (hv : tripleOf v ∈ primRepTriples n)
    (h : |v 0| ≠ |v 1| ∧ |v 0| ≠ |v 2| ∧ |v 1| ≠ |v 2|) :
    48 ≤ r3prim n := by
  classical
  have hw : tripleOf (swapv v) ∈ primRepTriples n := swapv_mem hv
  have hdisj := famSet_swapv_disjoint hn8 hn3 h
  have hsub1 : famSet v ⊆ primRepTriples n := by
    intro x hx
    obtain ⟨k, b, hkb⟩ := mem_famSet_iff.mp hx
    rw [← hkb]
    simpa using fam_prim hv k b
  have hsub2 : famSet (swapv v) ⊆ primRepTriples n := by
    intro x hx
    obtain ⟨k, b, hkb⟩ := mem_famSet_iff.mp hx
    rw [← hkb]
    simpa using fam_prim hw k b
  have hc1 : (famSet v).card = 24 := famSet_card hn8 hn3 hv
  have hc2 : (famSet (swapv v)).card = 24 := famSet_card hn8 hn3 hw
  have hunion : famSet v ∪ famSet (swapv v) ⊆ primRepTriples n :=
    Finset.union_subset hsub1 hsub2
  have hcard : (famSet v ∪ famSet (swapv v)).card = 48 := by
    rw [Finset.card_union_of_disjoint hdisj, hc1, hc2]
  calc (48 : ℕ) = (famSet v ∪ famSet (swapv v)).card := hcard.symm
    _ ≤ (primRepTriples n).card := Finset.card_le_card hunion
    _ = r3prim n := rfl

/-- **One-sided Gauss at `n` from `hPrim n ≤ 2` plus one chirality-splitting
representation.**  The `24`-families of `v` and of its transposition already
exhaust the budget of two reduced classes. -/
theorem oneSidedGauss_at_of_hPrim_le_two {n : ℕ} (hn8 : n % 8 = 3) (hn3 : 3 < n)
    {v : Fin 3 → ℤ} (hv : tripleOf v ∈ primRepTriples n)
    (h : |v 0| ≠ |v 1| ∧ |v 0| ≠ |v 2| ∧ |v 1| ≠ |v 2|)
    (h2 : hPrim n ≤ 2) :
    24 * hPrim n ≤ r3prim n := by
  have h48 := fortyeight_le_r3prim hn8 hn3 hv h
  calc 24 * hPrim n ≤ 24 * 2 := Nat.mul_le_mul_left 24 h2
    _ = 48 := by norm_num
    _ ≤ r3prim n := h48

/-! ## 2. The collision at `n = 35`: the halved form is not injective on families -/

/-- The primitive representation `(1,3,5)` of `35`. -/
def v135 : Fin 3 → ℤ := ![1, 3, 5]

lemma tripleOf_v135 : tripleOf v135 = ((1, 3, 5) : ℤ × ℤ × ℤ) := rfl

lemma prim_135 : tripleOf v135 ∈ primRepTriples 35 := by
  rw [tripleOf_v135]
  refine mem_primRepTriples_of_arith (a := 1) (b := 3) (c := 5) ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_
  · norm_num
  · norm_num
  · norm_num
  · norm_num
  · norm_num
  · norm_num
  · norm_num
  · decide

lemma prim_swap_135 : tripleOf (swapv v135) ∈ primRepTriples 35 := swapv_mem prim_135

lemma abs_distinct_135 : |v135 0| ≠ |v135 1| ∧ |v135 0| ≠ |v135 2| ∧
    |v135 1| ≠ |v135 2| := by
  refine ⟨?_, ?_, ?_⟩ <;> norm_num [v135]

/-- The two representations `(1,3,5)` and its transpose `(3,1,5)` of `35` lie in
disjoint `24`-families: two distinct sign/rotation orbits. -/
theorem famSet_135_disjoint : Disjoint (famSet v135) (famSet (swapv v135)) :=
  famSet_swapv_disjoint (n := 35) (by norm_num) (by norm_num) abs_distinct_135

lemma cross_135 : cross ((-9, -2, 3) : ℤ × ℤ × ℤ) ((-2, -1, 1) : ℤ × ℤ × ℤ) =
    ((1, 3, 5) : ℤ × ℤ × ℤ) := by
  simp [cross]

lemma cross_swap_135 : cross ((-7, 6, 3) : ℤ × ℤ × ℤ) ((-2, 1, 1) : ℤ × ℤ × ℤ) =
    ((3, 1, 5) : ℤ × ℤ × ℤ) := by
  simp [cross]

lemma halved_135 : (nrm ((-9, -2, 3) : ℤ × ℤ × ℤ) / 2,
    dot ((-9, -2, 3) : ℤ × ℤ × ℤ) ((-2, -1, 1) : ℤ × ℤ × ℤ),
    nrm ((-2, -1, 1) : ℤ × ℤ × ℤ) / 2) = ((47, 23, 3) : ℤ × ℤ × ℤ) := by
  simp [nrm, dot]

lemma halved_swap_135 : (nrm ((-7, 6, 3) : ℤ × ℤ × ℤ) / 2,
    dot ((-7, 6, 3) : ℤ × ℤ × ℤ) ((-2, 1, 1) : ℤ × ℤ × ℤ),
    nrm ((-2, 1, 1) : ℤ × ℤ × ℤ) / 2) = ((47, 23, 3) : ℤ × ℤ × ℤ) := by
  simp [nrm, dot]

/-- The common halved form `(47,23,3)` is properly equivalent to the reduced form
`(3,1,3)` of discriminant `-35` (explicit unimodular matrix). -/
theorem halved_form_class_313 :
    A343099Red.act (⟨0, 1, -1, -4⟩ : A343099Red.Mat) ((47, 23, 3) : ℤ × ℤ × ℤ)
      = ((3, 1, 3) : ℤ × ℤ × ℤ) ∧
    (⟨0, 1, -1, -4⟩ : A343099Red.Mat).det = 1 := by
  refine ⟨?_, ?_⟩ <;> simp [A343099Red.act, A343099Red.Mat.det]

/-- **The halved-form map is not injective on `24`-families.**  Two primitive
representations of `35` in disjoint `24`-families admit normalized complementary
pairs whose halved forms are *equal*.  Hence `v ↦` proper class of the halved
complementary form does not descend to an injective map on the sign/rotation
orbits, and — since the class `(3,1,3)` is hit while the principal class `(1,1,9)`
of discriminant `-35` is not (see `BasisChange`'s coverage discussion) — no
class-counting argument can be read off this construction. -/
theorem halved_class_collision_at_35 :
    ∃ (v v' : Fin 3 → ℤ) (u w u' w' : ℤ × ℤ × ℤ),
      tripleOf v ∈ primRepTriples 35 ∧ tripleOf v' ∈ primRepTriples 35 ∧
      Disjoint (famSet v) (famSet v') ∧
      cross u w = tripleOf v ∧ cross u' w' = tripleOf v' ∧
      (nrm u / 2, dot u w, nrm w / 2) = (nrm u' / 2, dot u' w', nrm w' / 2) := by
  refine ⟨v135, swapv v135, (-9, -2, 3), (-2, -1, 1), (-7, 6, 3), (-2, 1, 1),
    prim_135, prim_swap_135, famSet_135_disjoint, ?_, ?_, ?_⟩
  · rw [tripleOf_v135]; exact cross_135
  · exact cross_swap_135
  · rw [halved_135, halved_swap_135]

#print axioms M2.mem_primRepTriples_of_arith
#print axioms M2.swapv_mem_famSet_of_abs_eq
#print axioms M2.not_disjoint_famSet_swapv
#print axioms M2.famSet_swapv_disjoint
#print axioms M2.swapv_mem
#print axioms M2.fortyeight_le_r3prim
#print axioms M2.oneSidedGauss_at_of_hPrim_le_two
#print axioms M2.famSet_135_disjoint
#print axioms M2.halved_form_class_313
#print axioms M2.halved_class_collision_at_35

end M2
