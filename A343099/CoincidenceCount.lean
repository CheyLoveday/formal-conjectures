import Mathlib

/-!
# The signed-root pair count for three-square representations

`reps3 n` counts integer triples `(x,y,z)` with `x² + y² + z² = n`; `pairForm n`
counts signed pairs `(x,z)` with `2x² + z² = n`.

If **no** representation of `n` has three pairwise distinct squares, then every
representation has a coincident pair of squares, so `reps3 n` is covered by the
three coincidence sets `x² = y²`, `x² = z²`, `y² = z²`.  Each of those is
covered by at most `2` copies of `pairForm n`: once a coincident pair is fixed,
the triple is `(x, ±x, z)` (resp. `(x, z, ±x)`, `(y, x, ±y)`).  Hence

  `r₃(n) ≤ 6 · #{2x² + z² = n}`.

This is the combinatorial half of the structural route: combined with one-sided
Gauss `24·h ≤ r₃` it converts "`n` is not a sum of three distinct odd squares"
into the *upper* bound `h(-n) ≤ r₃(n)/24 ≤ #{2x²+z²=n}/4`.
-/

namespace A343099S

open Finset

/-- Box containing every coordinate of a representation of `n`. -/
def Ibox (n : ℕ) : Finset ℤ := Finset.Icc (-(n : ℤ)) (n : ℤ)

def box3 (n : ℕ) : Finset (ℤ × ℤ × ℤ) := (Ibox n) ×ˢ ((Ibox n) ×ˢ (Ibox n))

/-- Integer triples with `x² + y² + z² = n`. -/
def reps3 (n : ℕ) : Finset (ℤ × ℤ × ℤ) :=
  (box3 n).filter (fun p => p.1 ^ 2 + p.2.1 ^ 2 + p.2.2 ^ 2 = (n : ℤ))

/-- Signed pairs `(x, z)` with `2x² + z² = n`. -/
def pairForm (n : ℕ) : Finset (ℤ × ℤ) :=
  ((Ibox n) ×ˢ (Ibox n)).filter (fun q => 2 * q.1 ^ 2 + q.2 ^ 2 = (n : ℤ))

def E12 (n : ℕ) : Finset (ℤ × ℤ × ℤ) := (reps3 n).filter (fun p => p.1 ^ 2 = p.2.1 ^ 2)
def E13 (n : ℕ) : Finset (ℤ × ℤ × ℤ) := (reps3 n).filter (fun p => p.1 ^ 2 = p.2.2 ^ 2)
def E23 (n : ℕ) : Finset (ℤ × ℤ × ℤ) := (reps3 n).filter (fun p => p.2.1 ^ 2 = p.2.2 ^ 2)

lemma mem_reps3_parts {n : ℕ} {p : ℤ × ℤ × ℤ} (hp : p ∈ reps3 n) :
    p.1 ∈ Ibox n ∧ p.2.1 ∈ Ibox n ∧ p.2.2 ∈ Ibox n ∧
      p.1 ^ 2 + p.2.1 ^ 2 + p.2.2 ^ 2 = (n : ℤ) := by
  rw [reps3, Finset.mem_filter, box3, Finset.mem_product, Finset.mem_product] at hp
  exact ⟨hp.1.1, hp.1.2.1, hp.1.2.2, hp.2⟩

/-- `x² = y²` costs at most two copies of the pair form. -/
lemma card_E12_le (n : ℕ) : (E12 n).card ≤ 2 * (pairForm n).card := by
  have hsub : E12 n ⊆ (pairForm n).image (fun q : ℤ × ℤ => (q.1, q.1, q.2))
      ∪ (pairForm n).image (fun q : ℤ × ℤ => (q.1, -q.1, q.2)) := by
    rintro ⟨x, y, z⟩ hp
    rw [E12, Finset.mem_filter] at hp
    obtain ⟨hprep, heq⟩ := hp
    obtain ⟨hx, hy, hz, hsum⟩ := mem_reps3_parts hprep
    have hpair : (x, z) ∈ pairForm n := by
      rw [pairForm, Finset.mem_filter, Finset.mem_product]
      exact ⟨⟨hx, hz⟩, by rw [← hsum, ← heq]; ring⟩
    rcases sq_eq_sq_iff_eq_or_eq_neg.mp heq with h | h
    · exact Finset.mem_union.mpr (Or.inl (Finset.mem_image.mpr
        ⟨(x, z), hpair, by have h' : x = y := h; simp [h']⟩))
    · exact Finset.mem_union.mpr (Or.inr (Finset.mem_image.mpr
        ⟨(x, z), hpair, by have h' : x = -y := h; simp [h']⟩))
  have h1 : ((pairForm n).image (fun q : ℤ × ℤ => (q.1, q.1, q.2))).card ≤ (pairForm n).card :=
    Finset.card_image_le
  have h2 : ((pairForm n).image (fun q : ℤ × ℤ => (q.1, -q.1, q.2))).card ≤ (pairForm n).card :=
    Finset.card_image_le
  calc (E12 n).card ≤ _ := Finset.card_le_card hsub
    _ ≤ _ + _ := Finset.card_union_le _ _
    _ ≤ (pairForm n).card + (pairForm n).card := by omega
    _ = 2 * (pairForm n).card := by ring

/-- `x² = z²` costs at most two copies of the pair form. -/
lemma card_E13_le (n : ℕ) : (E13 n).card ≤ 2 * (pairForm n).card := by
  have hsub : E13 n ⊆ (pairForm n).image (fun q : ℤ × ℤ => (q.1, q.2, q.1))
      ∪ (pairForm n).image (fun q : ℤ × ℤ => (q.1, q.2, -q.1)) := by
    rintro ⟨x, y, z⟩ hp
    rw [E13, Finset.mem_filter] at hp
    obtain ⟨hprep, heq⟩ := hp
    obtain ⟨hx, hy, hz, hsum⟩ := mem_reps3_parts hprep
    have hpair : (x, y) ∈ pairForm n := by
      rw [pairForm, Finset.mem_filter, Finset.mem_product]
      exact ⟨⟨hx, hy⟩, by rw [← hsum, ← heq]; ring⟩
    rcases sq_eq_sq_iff_eq_or_eq_neg.mp heq with h | h
    · exact Finset.mem_union.mpr (Or.inl (Finset.mem_image.mpr
        ⟨(x, y), hpair, by have h' : x = z := h; simp [h']⟩))
    · exact Finset.mem_union.mpr (Or.inr (Finset.mem_image.mpr
        ⟨(x, y), hpair, by have h' : x = -z := h; simp [h']⟩))
  have h1 : ((pairForm n).image (fun q : ℤ × ℤ => (q.1, q.2, q.1))).card ≤ (pairForm n).card :=
    Finset.card_image_le
  have h2 : ((pairForm n).image (fun q : ℤ × ℤ => (q.1, q.2, -q.1))).card ≤ (pairForm n).card :=
    Finset.card_image_le
  calc (E13 n).card ≤ _ := Finset.card_le_card hsub
    _ ≤ _ + _ := Finset.card_union_le _ _
    _ ≤ (pairForm n).card + (pairForm n).card := by omega
    _ = 2 * (pairForm n).card := by ring

/-- `y² = z²` costs at most two copies of the pair form. -/
lemma card_E23_le (n : ℕ) : (E23 n).card ≤ 2 * (pairForm n).card := by
  have hsub : E23 n ⊆ (pairForm n).image (fun q : ℤ × ℤ => (q.2, q.1, q.1))
      ∪ (pairForm n).image (fun q : ℤ × ℤ => (q.2, q.1, -q.1)) := by
    rintro ⟨x, y, z⟩ hp
    rw [E23, Finset.mem_filter] at hp
    obtain ⟨hprep, heq⟩ := hp
    obtain ⟨hx, hy, hz, hsum⟩ := mem_reps3_parts hprep
    have hpair : (y, x) ∈ pairForm n := by
      rw [pairForm, Finset.mem_filter, Finset.mem_product]
      exact ⟨⟨hy, hx⟩, by rw [← hsum, ← heq]; ring⟩
    rcases sq_eq_sq_iff_eq_or_eq_neg.mp heq with h | h
    · exact Finset.mem_union.mpr (Or.inl (Finset.mem_image.mpr
        ⟨(y, x), hpair, by have h' : y = z := h; simp [h']⟩))
    · exact Finset.mem_union.mpr (Or.inr (Finset.mem_image.mpr
        ⟨(y, x), hpair, by have h' : y = -z := h; simp [h']⟩))
  have h1 : ((pairForm n).image (fun q : ℤ × ℤ => (q.2, q.1, q.1))).card ≤ (pairForm n).card :=
    Finset.card_image_le
  have h2 : ((pairForm n).image (fun q : ℤ × ℤ => (q.2, q.1, -q.1))).card ≤ (pairForm n).card :=
    Finset.card_image_le
  calc (E23 n).card ≤ _ := Finset.card_le_card hsub
    _ ≤ _ + _ := Finset.card_union_le _ _
    _ ≤ (pairForm n).card + (pairForm n).card := by omega
    _ = 2 * (pairForm n).card := by ring

/-- **Signed-root pair count.**  If no representation of `n` by three squares
has three pairwise distinct squares, then `r₃(n) ≤ 6 · #{2x² + z² = n}`. -/
theorem card_reps3_le_six_mul_pairForm (n : ℕ)
    (hsep : ∀ p ∈ reps3 n,
      ¬ (p.1 ^ 2 ≠ p.2.1 ^ 2 ∧ p.2.1 ^ 2 ≠ p.2.2 ^ 2 ∧ p.1 ^ 2 ≠ p.2.2 ^ 2)) :
    (reps3 n).card ≤ 6 * (pairForm n).card := by
  have hsub : reps3 n ⊆ E12 n ∪ E13 n ∪ E23 n := by
    intro p hp
    by_cases h1 : p.1 ^ 2 = p.2.1 ^ 2
    · exact Finset.mem_union.mpr (Or.inl (Finset.mem_union.mpr
        (Or.inl (Finset.mem_filter.mpr ⟨hp, h1⟩))))
    · by_cases h2 : p.1 ^ 2 = p.2.2 ^ 2
      · exact Finset.mem_union.mpr (Or.inl (Finset.mem_union.mpr
          (Or.inr (Finset.mem_filter.mpr ⟨hp, h2⟩))))
      · have h3 : p.2.1 ^ 2 = p.2.2 ^ 2 := by
          by_contra h3
          exact hsep p hp ⟨h1, h3, h2⟩
        exact Finset.mem_union.mpr (Or.inr (Finset.mem_filter.mpr ⟨hp, h3⟩))
  have ha := card_E12_le n
  have hb := card_E13_le n
  have hc := card_E23_le n
  calc (reps3 n).card ≤ (E12 n ∪ E13 n ∪ E23 n).card := Finset.card_le_card hsub
    _ ≤ (E12 n ∪ E13 n).card + (E23 n).card := Finset.card_union_le _ _
    _ ≤ ((E12 n).card + (E13 n).card) + (E23 n).card := by
        have h := Finset.card_union_le (E12 n) (E13 n); omega
    _ ≤ (2 * (pairForm n).card + 2 * (pairForm n).card) + 2 * (pairForm n).card := by omega
    _ = 6 * (pairForm n).card := by ring

/-- Arithmetic core of the one-sided Gauss interface: `24h ≤ r₃ ≤ 6U` and
`U ≤ 2^(ω+1)` force `2h ≤ 2^ω`, i.e. `h ≤ 2^(ω(n)-1)`. -/
theorem two_mul_le_of_counts (n : ℕ) (h : ℝ)
    (hsep : ∀ p ∈ reps3 n,
      ¬ (p.1 ^ 2 ≠ p.2.1 ^ 2 ∧ p.2.1 ^ 2 ≠ p.2.2 ^ 2 ∧ p.1 ^ 2 ≠ p.2.2 ^ 2))
    (hr : 24 * h ≤ ((reps3 n).card : ℝ))
    (hU : ((pairForm n).card : ℝ) ≤ 2 ^ (n.primeFactors.card + 1)) :
    2 * h ≤ 2 ^ (n.primeFactors.card) := by
  have hcount : ((reps3 n).card : ℝ) ≤ 6 * ((pairForm n).card : ℝ) := by
    exact_mod_cast card_reps3_le_six_mul_pairForm n hsep
  have hpow : (0 : ℝ) < 2 ^ n.primeFactors.card := pow_pos (by norm_num) _
  have hU' : ((pairForm n).card : ℝ) ≤ 2 * 2 ^ n.primeFactors.card := by
    rw [pow_succ'] at hU
    linarith
  nlinarith

end A343099S
