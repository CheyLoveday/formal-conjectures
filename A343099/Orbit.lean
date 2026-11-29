/-
A343099 — direction (3): `RepeatedCoordinateCount` by orbit counting.

For `Bad n` and `3 < n` every primitive integer representation of `n` as a sum
of three squares has exactly two equal absolute coordinates, and the primitive
representations are exactly the `3 * 2^3 = 24` signed ordered images of the
positive coprime solutions of `2a^2 + b^2 = n`.  Hence
`r3prim n = 24 * nCount n`.

The four counting functions below are textually the definitions of
`A343099.primRepTriples`, `A343099.r3prim`, `A343099.repeatedCoordSolutions`
and `A343099.nCount` in the structural interface
(`.ultramath/smx1bfw0y/m1/Structural.lean`); they are restated here in
namespace `A343099.Orbit` so that this module is isolated.
-/
import Mathlib
import A343099.Defs

namespace A343099.Orbit

open Finset

/-! ## The counting functions (copies of the structural interface) -/

/-- Primitive integer triples representing `n` as a sum of three squares. -/
def primRepTriples (n : ℕ) : Finset (ℤ × ℤ × ℤ) :=
  ((Icc (-(n : ℤ)) (n : ℤ)) ×ˢ ((Icc (-(n : ℤ)) (n : ℤ)) ×ˢ
      (Icc (-(n : ℤ)) (n : ℤ)))).filter
    fun t => t.1 ^ 2 + t.2.1 ^ 2 + t.2.2 ^ 2 = (n : ℤ) ∧
      Int.gcd t.1 (Int.gcd t.2.1 t.2.2) = 1

/-- Number of primitive representations of `n` as a sum of three squares. -/
def r3prim (n : ℕ) : ℕ := (primRepTriples n).card

/-- Positive coprime solutions of `2a² + b² = n`. -/
def repeatedCoordSolutions (n : ℕ) : Finset (ℕ × ℕ) :=
  ((range (n + 1)) ×ˢ (range (n + 1))).filter
    fun p => 0 < p.1 ∧ 0 < p.2 ∧ 2 * p.1 ^ 2 + p.2 ^ 2 = n ∧ p.1.Coprime p.2

/-- Number of positive coprime solutions of `2a² + b² = n`. -/
def nCount (n : ℕ) : ℕ := (repeatedCoordSolutions n).card

/-! ## The coordinate box and the pieces of an orbit -/

/-- The coordinate box used by `primRepTriples`. -/
def box (n : ℕ) : Finset (ℤ × ℤ × ℤ) :=
  (Icc (-(n : ℤ)) (n : ℤ)) ×ˢ
    ((Icc (-(n : ℤ)) (n : ℤ)) ×ˢ (Icc (-(n : ℤ)) (n : ℤ)))

lemma primRepTriples_eq (n : ℕ) :
    primRepTriples n = (box n).filter
      (fun t => t.1 ^ 2 + t.2.1 ^ 2 + t.2.2 ^ 2 = (n : ℤ) ∧
        Int.gcd t.1 (Int.gcd t.2.1 t.2.2) = 1) := rfl

/-- Integers in the box whose absolute value is `m`. -/
def iccb (n m : ℕ) : Finset ℤ := (Icc (-(n : ℤ)) (n : ℤ)).filter (fun x => x.natAbs = m)

/-- The eight triples whose first coordinate is `±b` and other coordinates `±a`. -/
def piece0 (n a b : ℕ) : Finset (ℤ × ℤ × ℤ) := iccb n b ×ˢ (iccb n a ×ˢ iccb n a)

/-- The eight triples whose second coordinate is `±b` and other coordinates `±a`. -/
def piece1 (n a b : ℕ) : Finset (ℤ × ℤ × ℤ) := iccb n a ×ˢ (iccb n b ×ˢ iccb n a)

/-- The eight triples whose third coordinate is `±b` and other coordinates `±a`. -/
def piece2 (n a b : ℕ) : Finset (ℤ × ℤ × ℤ) := iccb n a ×ˢ (iccb n a ×ˢ iccb n b)

/-- The `24` signed ordered images of the pair `(a, b)`. -/
def orbitSet (n a b : ℕ) : Finset (ℤ × ℤ × ℤ) :=
  piece0 n a b ∪ piece1 n a b ∪ piece2 n a b

/-! ## Cardinality of one piece -/

lemma iccb_eq_pair {n m : ℕ} (hmn : m ≤ n) : iccb n m = {(m : ℤ), -(m : ℤ)} := by
  ext x
  simp only [iccb, mem_filter, mem_Icc, mem_insert, mem_singleton]
  constructor
  · rintro ⟨-, hx⟩
    rcases Int.natAbs_eq x with h | h
    · left; rw [h, hx]
    · right; rw [h, hx]
  · rintro (rfl | rfl)
    · exact ⟨⟨by omega, by omega⟩, Int.natAbs_natCast m⟩
    · refine ⟨⟨by omega, by omega⟩, ?_⟩
      rw [Int.natAbs_neg, Int.natAbs_natCast]

lemma iccb_card {n m : ℕ} (hm : 0 < m) (hmn : m ≤ n) : (iccb n m).card = 2 := by
  rw [iccb_eq_pair hmn, card_pair (by omega : (m : ℤ) ≠ -(m : ℤ))]

lemma piece0_card {n a b : ℕ} (ha : 0 < a) (hb : 0 < b) (han : a ≤ n) (hbn : b ≤ n) :
    (piece0 n a b).card = 8 := by
  rw [piece0, card_product, card_product, iccb_card ha han, iccb_card hb hbn]

lemma piece1_card {n a b : ℕ} (ha : 0 < a) (hb : 0 < b) (han : a ≤ n) (hbn : b ≤ n) :
    (piece1 n a b).card = 8 := by
  rw [piece1, card_product, card_product, iccb_card ha han, iccb_card hb hbn]

lemma piece2_card {n a b : ℕ} (ha : 0 < a) (hb : 0 < b) (han : a ≤ n) (hbn : b ≤ n) :
    (piece2 n a b).card = 8 := by
  rw [piece2, card_product, card_product, iccb_card ha han, iccb_card hb hbn]

/-! ## Membership characterisations -/

lemma mem_box {n : ℕ} {t : ℤ × ℤ × ℤ} :
    t ∈ box n ↔ t.1 ∈ Icc (-(n : ℤ)) (n : ℤ) ∧
      t.2.1 ∈ Icc (-(n : ℤ)) (n : ℤ) ∧ t.2.2 ∈ Icc (-(n : ℤ)) (n : ℤ) := by
  simp [box, mem_product]

lemma mem_piece0_iff {n a b : ℕ} {t : ℤ × ℤ × ℤ} (hbox : t ∈ box n) :
    t ∈ piece0 n a b ↔ t.1.natAbs = b ∧ t.2.1.natAbs = a ∧ t.2.2.natAbs = a := by
  have h := mem_box.mp hbox
  simp only [piece0, mem_product, iccb, mem_filter, h.1, h.2.1, h.2.2, true_and]

lemma mem_piece1_iff {n a b : ℕ} {t : ℤ × ℤ × ℤ} (hbox : t ∈ box n) :
    t ∈ piece1 n a b ↔ t.1.natAbs = a ∧ t.2.1.natAbs = b ∧ t.2.2.natAbs = a := by
  have h := mem_box.mp hbox
  simp only [piece1, mem_product, iccb, mem_filter, h.1, h.2.1, h.2.2, true_and]

lemma mem_piece2_iff {n a b : ℕ} {t : ℤ × ℤ × ℤ} (hbox : t ∈ box n) :
    t ∈ piece2 n a b ↔ t.1.natAbs = a ∧ t.2.1.natAbs = a ∧ t.2.2.natAbs = b := by
  have h := mem_box.mp hbox
  simp only [piece2, mem_product, iccb, mem_filter, h.1, h.2.1, h.2.2, true_and]

/-! ## Disjointness of the three pieces -/

lemma piece0_abs {n a b : ℕ} {t : ℤ × ℤ × ℤ} (ht : t ∈ piece0 n a b) :
    t.1.natAbs = b ∧ t.2.1.natAbs = a ∧ t.2.2.natAbs = a := by
  simp only [piece0, mem_product, iccb, mem_filter] at ht
  exact ⟨ht.1.2, ht.2.1.2, ht.2.2.2⟩

lemma piece1_abs {n a b : ℕ} {t : ℤ × ℤ × ℤ} (ht : t ∈ piece1 n a b) :
    t.1.natAbs = a ∧ t.2.1.natAbs = b ∧ t.2.2.natAbs = a := by
  simp only [piece1, mem_product, iccb, mem_filter] at ht
  exact ⟨ht.1.2, ht.2.1.2, ht.2.2.2⟩

lemma piece2_abs {n a b : ℕ} {t : ℤ × ℤ × ℤ} (ht : t ∈ piece2 n a b) :
    t.1.natAbs = a ∧ t.2.1.natAbs = a ∧ t.2.2.natAbs = b := by
  simp only [piece2, mem_product, iccb, mem_filter] at ht
  exact ⟨ht.1.2, ht.2.1.2, ht.2.2.2⟩

lemma disjoint_piece01 {n a b : ℕ} (hab : a ≠ b) : Disjoint (piece0 n a b) (piece1 n a b) := by
  rw [Finset.disjoint_left]
  intro t h0 h1
  exact hab ((piece0_abs h0).2.1.symm.trans (piece1_abs h1).2.1)

lemma disjoint_piece02 {n a b : ℕ} (hab : a ≠ b) : Disjoint (piece0 n a b) (piece2 n a b) := by
  rw [Finset.disjoint_left]
  intro t h0 h2
  exact hab ((piece0_abs h0).2.2.symm.trans (piece2_abs h2).2.2)

lemma disjoint_piece12 {n a b : ℕ} (hab : a ≠ b) : Disjoint (piece1 n a b) (piece2 n a b) := by
  rw [Finset.disjoint_left]
  intro t h1 h2
  exact hab ((piece1_abs h1).2.2.symm.trans (piece2_abs h2).2.2)

lemma orbitSet_card {n a b : ℕ} (ha : 0 < a) (hb : 0 < b) (han : a ≤ n) (hbn : b ≤ n)
    (hab : a ≠ b) : (orbitSet n a b).card = 24 := by
  have d01 := disjoint_piece01 (n := n) hab
  have d02 := disjoint_piece02 (n := n) hab
  have d12 := disjoint_piece12 (n := n) hab
  have hunion : Disjoint (piece0 n a b ∪ piece1 n a b) (piece2 n a b) := by
    rw [Finset.disjoint_left] at d02 d12 ⊢
    intro t ht h2
    rcases Finset.mem_union.mp ht with h | h
    · exact d02 h h2
    · exact d12 h h2
  rw [orbitSet, card_union_of_disjoint hunion, card_union_of_disjoint d01,
    piece0_card ha hb han hbn, piece1_card ha hb han hbn, piece2_card ha hb han hbn]

end A343099.Orbit

namespace A343099.Orbit

open Finset

/-! ## Squares and gcd from absolute values -/

lemma natAbs_sq_eq {x : ℤ} {m : ℕ} (h : x.natAbs = m) : x ^ 2 = ((m : ℤ)) ^ 2 := by
  rw [← Int.natAbs_sq, h]

/-- The absolute-value pattern of a point of the orbit, as a disjunction. -/
lemma orbit_abs_perm {n a b : ℕ} {t : ℤ × ℤ × ℤ} (ht : t ∈ orbitSet n a b) :
    (t.1.natAbs = b ∧ t.2.1.natAbs = a ∧ t.2.2.natAbs = a) ∨
      (t.1.natAbs = a ∧ t.2.1.natAbs = b ∧ t.2.2.natAbs = a) ∨
        (t.1.natAbs = a ∧ t.2.1.natAbs = a ∧ t.2.2.natAbs = b) := by
  rcases mem_union.mp ht with h | h
  · rcases mem_union.mp h with h | h
    · exact Or.inl (piece0_abs h)
    · exact Or.inr (Or.inl (piece1_abs h))
  · exact Or.inr (Or.inr (piece2_abs h))

lemma gcd_abs_perm {x y z : ℤ} {a b : ℕ}
    (h : (x.natAbs = b ∧ y.natAbs = a ∧ z.natAbs = a) ∨
      (x.natAbs = a ∧ y.natAbs = b ∧ z.natAbs = a) ∨
        (x.natAbs = a ∧ y.natAbs = a ∧ z.natAbs = b)) :
    Int.gcd x (Int.gcd y z) = a.gcd b := by
  rcases h with ⟨hx, hy, hz⟩ | ⟨hx, hy, hz⟩ | ⟨hx, hy, hz⟩
  · rw [Int.gcd_def, Int.gcd_def, Int.natAbs_natCast, hx, hy, hz, Nat.gcd_self]
    exact Nat.gcd_comm b a
  · rw [Int.gcd_def, Int.gcd_def, Int.natAbs_natCast, hx, hy, hz, Nat.gcd_comm b a,
      ← Nat.gcd_assoc, Nat.gcd_self]
  · rw [Int.gcd_def, Int.gcd_def, Int.natAbs_natCast, hx, hy, hz, ← Nat.gcd_assoc,
      Nat.gcd_self]

lemma coprime_iff_gcd_abs {x y z : ℤ} {a b : ℕ}
    (h : (x.natAbs = b ∧ y.natAbs = a ∧ z.natAbs = a) ∨
      (x.natAbs = a ∧ y.natAbs = b ∧ z.natAbs = a) ∨
        (x.natAbs = a ∧ y.natAbs = a ∧ z.natAbs = b)) :
    a.Coprime b ↔ Int.gcd x (Int.gcd y z) = 1 := by
  rw [gcd_abs_perm h, Nat.Coprime]

lemma sq_sum_abs {x y z : ℤ} {a b : ℕ}
    (h : (x.natAbs = b ∧ y.natAbs = a ∧ z.natAbs = a) ∨
      (x.natAbs = a ∧ y.natAbs = b ∧ z.natAbs = a) ∨
        (x.natAbs = a ∧ y.natAbs = a ∧ z.natAbs = b)) :
    x ^ 2 + y ^ 2 + z ^ 2 = ((2 * a ^ 2 + b ^ 2 : ℕ) : ℤ) := by
  rcases h with ⟨hx, hy, hz⟩ | ⟨hx, hy, hz⟩ | ⟨hx, hy, hz⟩ <;>
    rw [natAbs_sq_eq hx, natAbs_sq_eq hy, natAbs_sq_eq hz] <;> push_cast <;> ring

/-! ## The box -/

lemma piece0_subset_box (n a b : ℕ) : piece0 n a b ⊆ box n := by
  intro t ht
  simp only [piece0, mem_product, iccb, mem_filter] at ht
  rw [mem_box]
  exact ⟨ht.1.1, ht.2.1.1, ht.2.2.1⟩

lemma piece1_subset_box (n a b : ℕ) : piece1 n a b ⊆ box n := by
  intro t ht
  simp only [piece1, mem_product, iccb, mem_filter] at ht
  rw [mem_box]
  exact ⟨ht.1.1, ht.2.1.1, ht.2.2.1⟩

lemma piece2_subset_box (n a b : ℕ) : piece2 n a b ⊆ box n := by
  intro t ht
  simp only [piece2, mem_product, iccb, mem_filter] at ht
  rw [mem_box]
  exact ⟨ht.1.1, ht.2.1.1, ht.2.2.1⟩

lemma orbitSet_subset_box (n a b : ℕ) : orbitSet n a b ⊆ box n := by
  intro t ht
  rcases mem_union.mp ht with h | h
  · rcases mem_union.mp h with h | h
    · exact piece0_subset_box n a b h
    · exact piece1_subset_box n a b h
  · exact piece2_subset_box n a b h

/-! ## Uniqueness of the pair attached to a point of the orbit -/

lemma orbit_unique {n a b a' b' : ℕ} (hab : a ≠ b) (hab' : a' ≠ b') {t : ℤ × ℤ × ℤ}
    (h1 : t ∈ orbitSet n a b) (h2 : t ∈ orbitSet n a' b') : a = a' ∧ b = b' := by
  rcases orbit_abs_perm h1 with ⟨e1, e2, e3⟩ | ⟨e1, e2, e3⟩ | ⟨e1, e2, e3⟩ <;>
    rcases orbit_abs_perm h2 with ⟨f1, f2, f3⟩ | ⟨f1, f2, f3⟩ | ⟨f1, f2, f3⟩ <;>
    refine ⟨?_, ?_⟩ <;> omega

/-! ## Parity: in a representation of `n ≡ 3 mod 8` all coordinates are odd -/

lemma zmod8_three_sq' : ∀ a b c : ZMod 8, a ^ 2 + b ^ 2 + c ^ 2 = 3 →
    a ^ 2 = 1 ∧ b ^ 2 = 1 ∧ c ^ 2 = 1 := by decide

lemma zmod8_three_sq (a b c : ZMod 8) (h : a ^ 2 + b ^ 2 + c ^ 2 = 3) :
    a ^ 2 = 1 ∧ b ^ 2 = 1 ∧ c ^ 2 = 1 := zmod8_three_sq' a b c h

lemma zmod2_sq_one' : ∀ x : ZMod 2, x ^ 2 = 1 → x = 1 := by decide

lemma zmod2_sq_one (x : ZMod 2) (h : x ^ 2 = 1) : x = 1 := zmod2_sq_one' x h

lemma natCast_zmod_mod (n m : ℕ) : ((n : ℕ) : ZMod m) = ((n % m : ℕ) : ZMod m) := by
  rw [ZMod.natCast_eq_natCast_iff]
  exact (Nat.mod_modEq n m).symm

lemma zmod_of_mod_eq {n m r : ℕ} (h : n % m = r) : ((n : ℕ) : ZMod m) = (r : ZMod m) := by
  rw [natCast_zmod_mod n m, h]

lemma all_odd_of_sum_sq {u v w n : ℕ} (h : u ^ 2 + v ^ 2 + w ^ 2 = n) (hn : n % 8 = 3) :
    u % 2 = 1 ∧ v % 2 = 1 ∧ w % 2 = 1 := by
  have hcast : ((u : ZMod 8)) ^ 2 + ((v : ZMod 8)) ^ 2 + ((w : ZMod 8)) ^ 2 = 3 := by
    have h' := congrArg (fun k : ℕ => (k : ZMod 8)) h
    push_cast at h'
    rwa [zmod_of_mod_eq hn] at h'
  obtain ⟨hu, hv, hw⟩ := zmod8_three_sq _ _ _ hcast
  have key : ∀ x : ℕ, ((x : ZMod 8)) ^ 2 = 1 → x % 2 = 1 := by
    intro x hx
    have hx2 : ((x : ZMod 2)) ^ 2 = 1 := by
      have := congrArg (ZMod.castHom (by norm_num : 2 ∣ 8) (ZMod 2)) hx
      simpa using this
    have hx1 : ((x : ZMod 2)) = 1 := zmod2_sq_one _ hx2
    have h := (ZMod.natCast_eq_natCast_iff x 1 2).mp hx1
    rw [Nat.ModEq] at h
    simpa using h
  exact ⟨key u hu, key v hv, key w hw⟩

lemma repr_of_lt_odd {u v w : ℕ} (hu : u % 2 = 1) (hv : v % 2 = 1) (hw : w % 2 = 1)
    (huv : u < v) (hvw : v < w) : A343099.Representable (u ^ 2 + v ^ 2 + w ^ 2) := by
  have h1 : u = 2 * (u / 2) + 1 := by
    have := Nat.div_add_mod u 2; omega
  have h2 : v = 2 * (v / 2) + 1 := by
    have := Nat.div_add_mod v 2; omega
  have h3 : w = 2 * (w / 2) + 1 := by
    have := Nat.div_add_mod w 2; omega
  refine ⟨u / 2, v / 2, w / 2, by omega, by omega, ?_⟩
  rw [← h1, ← h2, ← h3]

/-! ## Membership in the solution set -/

lemma mem_sol {n : ℕ} {p : ℕ × ℕ} (hp : p ∈ repeatedCoordSolutions n) :
    0 < p.1 ∧ 0 < p.2 ∧ 2 * p.1 ^ 2 + p.2 ^ 2 = n ∧ p.1.Coprime p.2 := by
  simp only [repeatedCoordSolutions, mem_filter, mem_product, mem_range] at hp
  exact ⟨hp.2.1, hp.2.2.1, hp.2.2.2.1, hp.2.2.2.2⟩

lemma le_of_two_sq_add_sq {a b n : ℕ} (h : 2 * a ^ 2 + b ^ 2 = n) : a ≤ n := by
  rcases Nat.eq_zero_or_pos a with h0 | ha
  · subst h0; exact Nat.zero_le n
  have haa : a ≤ a ^ 2 := by
    calc a = a * 1 := (Nat.mul_one a).symm
      _ ≤ a * a := Nat.mul_le_mul_left a ha
      _ = a ^ 2 := by ring
  have h0 : a ^ 2 ≤ 2 * a ^ 2 + b ^ 2 := by
    calc a ^ 2 ≤ 2 * a ^ 2 := by
          calc a ^ 2 = a ^ 2 * 1 := (Nat.mul_one _).symm
            _ ≤ a ^ 2 * 2 := Nat.mul_le_mul_left _ (by norm_num)
            _ = 2 * a ^ 2 := by ring
      _ ≤ 2 * a ^ 2 + b ^ 2 := Nat.le_add_right _ _
  rw [h] at h0
  exact le_trans haa h0

lemma le_of_sq_add_two_sq {a b n : ℕ} (h : 2 * a ^ 2 + b ^ 2 = n) : b ≤ n := by
  rcases Nat.eq_zero_or_pos b with h0 | hb
  · subst h0; exact Nat.zero_le n
  have hbb : b ≤ b ^ 2 := by
    calc b = b * 1 := (Nat.mul_one b).symm
      _ ≤ b * b := Nat.mul_le_mul_left b hb
      _ = b ^ 2 := by ring
  have h0 : b ^ 2 ≤ 2 * a ^ 2 + b ^ 2 := Nat.le_add_left _ _
  rw [h] at h0
  exact le_trans hbb h0

/-! ## The orbit of a solution lies in the primitive representations -/

lemma orbitSet_subset {n : ℕ} {p : ℕ × ℕ} (hp : p ∈ repeatedCoordSolutions n) :
    orbitSet n p.1 p.2 ⊆ primRepTriples n := by
  obtain ⟨ha, hb, heq, hcop⟩ := mem_sol hp
  intro t ht
  have hperm := orbit_abs_perm ht
  rw [primRepTriples_eq, mem_filter]
  refine ⟨orbitSet_subset_box n p.1 p.2 ht, ?_, ?_⟩
  · have := sq_sum_abs hperm
    rw [this, heq]
  · exact (coprime_iff_gcd_abs hperm).mp hcop

end A343099.Orbit

namespace A343099.Orbit

open Finset

/-! ## Sorting three distinct odd numbers -/

lemma repr_of_distinct_odd {u v w : ℕ} (hu : u % 2 = 1) (hv : v % 2 = 1) (hw : w % 2 = 1)
    (huv : u ≠ v) (huw : u ≠ w) (hvw : v ≠ w) :
    A343099.Representable (u ^ 2 + v ^ 2 + w ^ 2) := by
  rcases lt_or_gt_of_ne huv with h1 | h1 <;> rcases lt_or_gt_of_ne hvw with h2 | h2 <;>
    rcases lt_or_gt_of_ne huw with h3 | h3
  · exact repr_of_lt_odd hu hv hw h1 h2
  · omega
  · simpa [add_comm, add_left_comm, add_assoc] using repr_of_lt_odd hu hw hv h3 h2
  · simpa [add_comm, add_left_comm, add_assoc] using repr_of_lt_odd hw hu hv h3 h1
  · simpa [add_comm, add_left_comm, add_assoc] using repr_of_lt_odd hv hu hw h1 h3
  · simpa [add_comm, add_left_comm, add_assoc] using repr_of_lt_odd hv hw hu h2 h3
  · omega
  · simpa [add_comm, add_left_comm, add_assoc] using repr_of_lt_odd hw hv hu h2 h1

/-! ## Covering: every bad primitive representation is an image of a solution -/

lemma cover {n : ℕ} (hbad : A343099.Bad n) (hn : 3 < n) {t : ℤ × ℤ × ℤ}
    (ht : t ∈ primRepTriples n) :
    ∃ a b : ℕ, 0 < a ∧ 0 < b ∧ 2 * a ^ 2 + b ^ 2 = n ∧ a.Coprime b ∧
      t ∈ orbitSet n a b := by
  rw [primRepTriples_eq, mem_filter] at ht
  obtain ⟨hbox, hsum, hgcd⟩ := ht
  have hnat : t.1.natAbs ^ 2 + t.2.1.natAbs ^ 2 + t.2.2.natAbs ^ 2 = n := by
    have hcast :
        ((t.1.natAbs ^ 2 + t.2.1.natAbs ^ 2 + t.2.2.natAbs ^ 2 : ℕ) : ℤ) = (n : ℤ) := by
      push_cast
      rw [sq_abs, sq_abs, sq_abs]
      exact hsum
    exact_mod_cast hcast
  obtain ⟨hodd1, hodd2, hodd3⟩ := all_odd_of_sum_sq hnat hbad.1
  have hp1 : 0 < t.1.natAbs := by omega
  have hp2 : 0 < t.2.1.natAbs := by omega
  have hp3 : 0 < t.2.2.natAbs := by omega
  have hnd : t.1.natAbs = t.2.1.natAbs ∨ t.1.natAbs = t.2.2.natAbs ∨
      t.2.1.natAbs = t.2.2.natAbs := by
    by_contra h
    push_neg at h
    exact hbad.2 (by
      rw [← hnat]
      exact repr_of_distinct_odd hodd1 hodd2 hodd3 h.1 h.2.1 h.2.2)
  rcases hnd with huv | huw | hvw
  · -- coordinates 1,2 have equal absolute value; the third is the distinguished one
    refine ⟨t.1.natAbs, t.2.2.natAbs, hp1, hp3, ?_, ?_, ?_⟩
    · rw [← hnat, ← huv]; ring
    · refine (coprime_iff_gcd_abs (a := t.1.natAbs) (b := t.2.2.natAbs) ?_).mpr hgcd
      exact Or.inr (Or.inr ⟨rfl, huv.symm, rfl⟩)
    · rw [orbitSet, mem_union]
      refine Or.inr ?_
      rw [mem_piece2_iff hbox]
      exact ⟨rfl, huv.symm, rfl⟩
  · -- coordinates 1,3 have equal absolute value
    refine ⟨t.1.natAbs, t.2.1.natAbs, hp1, hp2, ?_, ?_, ?_⟩
    · rw [← hnat, ← huw]; ring
    · refine (coprime_iff_gcd_abs (a := t.1.natAbs) (b := t.2.1.natAbs) ?_).mpr hgcd
      exact Or.inr (Or.inl ⟨rfl, rfl, huw.symm⟩)
    · rw [orbitSet, mem_union]
      refine Or.inl ?_
      rw [mem_union]
      refine Or.inr ?_
      rw [mem_piece1_iff hbox]
      exact ⟨rfl, rfl, huw.symm⟩
  · -- coordinates 2,3 have equal absolute value
    refine ⟨t.2.1.natAbs, t.1.natAbs, hp2, hp1, ?_, ?_, ?_⟩
    · rw [← hnat, ← hvw]; ring
    · refine (coprime_iff_gcd_abs (a := t.2.1.natAbs) (b := t.1.natAbs) ?_).mpr hgcd
      exact Or.inl ⟨rfl, rfl, hvw.symm⟩
    · rw [orbitSet, mem_union]
      refine Or.inl ?_
      rw [mem_union]
      refine Or.inl ?_
      rw [mem_piece0_iff hbox]
      exact ⟨rfl, rfl, hvw.symm⟩

/-! ## The main count -/

theorem r3prim_eq_24_mul_nCount {n : ℕ} (hbad : A343099.Bad n) (hn : 3 < n) :
    r3prim n = 24 * nCount n := by
  have hpab : ∀ p ∈ repeatedCoordSolutions n, p.1 ≠ p.2 := by
    intro p hp h
    obtain ⟨ha, hb, heq, hcop⟩ := mem_sol hp
    have hcop11 : p.1.Coprime p.1 := h ▸ hcop
    rw [Nat.Coprime, Nat.gcd_self] at hcop11
    have h2 : p.2 = 1 := by rw [← h, hcop11]
    rw [hcop11, h2] at heq
    norm_num at heq
    omega
  have hcover : primRepTriples n = (repeatedCoordSolutions n).biUnion
      (fun p => orbitSet n p.1 p.2) := by
    ext t
    rw [mem_biUnion]
    constructor
    · intro ht
      obtain ⟨a, b, ha, hb, heq, hcop, hmem⟩ := cover hbad hn ht
      refine ⟨(a, b), ?_, hmem⟩
      simp only [repeatedCoordSolutions, mem_filter, mem_product, mem_range]
      refine ⟨⟨?_, ?_⟩, ha, hb, heq, hcop⟩
      · have := le_of_two_sq_add_sq heq; omega
      · have := le_of_sq_add_two_sq heq; omega
    · rintro ⟨p, hp, htp⟩
      exact orbitSet_subset hp htp
  have hdisj : Set.PairwiseDisjoint ((repeatedCoordSolutions n : Finset (ℕ × ℕ)) : Set (ℕ × ℕ))
      (fun p => orbitSet n p.1 p.2) := by
    intro p hp q hq hpq
    simp only [Function.onFun]
    rw [Finset.disjoint_left]
    intro t htp htq
    have h := orbit_unique (hpab p hp) (hpab q hq) htp htq
    exact hpq (Prod.ext h.1 h.2)
  have h24 : ∀ p ∈ repeatedCoordSolutions n, (orbitSet n p.1 p.2).card = 24 := by
    intro p hp
    obtain ⟨ha, hb, heq, hcop⟩ := mem_sol hp
    exact orbitSet_card ha hb (le_of_two_sq_add_sq heq) (le_of_sq_add_two_sq heq) (hpab p hp)
  rw [r3prim, hcover, card_biUnion hdisj]
  rw [sum_congr rfl h24, sum_const, nsmul_eq_mul]
  simp [nCount, Nat.mul_comm]

/-- **`RepeatedCoordinateCount`** for the counting functions of the structural
interface: for bad `n > 3` the primitive three-square representations are
exactly the `24` signed ordered images of the positive coprime solutions of
`2a² + b² = n`. -/
theorem repeatedCoordinateCount : ∀ n : ℕ, A343099.Bad n → 3 < n →
    r3prim n = 24 * nCount n :=
  fun _ hb hn => r3prim_eq_24_mul_nCount hb hn

/-- The inequality form used in the sandwich: `r3prim n ≤ 24 * nCount n`. -/
theorem r3prim_le_24_mul_nCount {n : ℕ} (hbad : A343099.Bad n) (hn : 3 < n) :
    r3prim n ≤ 24 * nCount n :=
  le_of_eq (r3prim_eq_24_mul_nCount hbad hn)

end A343099.Orbit

#print axioms A343099.Orbit.r3prim_eq_24_mul_nCount
#print axioms A343099.Orbit.repeatedCoordinateCount
