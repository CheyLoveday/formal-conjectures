import A343099.Structural

/-!
# The reduced-form box: a square-root bound and the pair reduction

`A343099.reducedPrimFormTriples n` is a filter of the box
`[1,n] × [-n,n] × [1,n]`, which has about `2 n^3` elements, so the counts are
not directly kernel-computable for `n` in the hundreds.  This file proves that
in a reduced primitive form of discriminant `-n` the leading coefficient
satisfies `3 a^2 ≤ n` and the last one `3 c ≤ n`; consequently, for `n ≤ 627`,
the whole set is carried by `a ≤ 14`, `|b| ≤ 14`, and `c` is determined by
`(a,b)`.  The companion lemma restricts `2 a^2 + b^2 = n` to `a ≤ 17`, `b ≤ 25`.
-/

namespace A343099
namespace ExceptionCounts

open Finset

/-! ## The square-root bounds -/

/-- In a reduced positive definite form `aX² + bXY + cY²` of discriminant `-n`
one has `3 a² ≤ n`. -/
lemma three_mul_sq_le {n : ℕ} {a b c : ℤ}
    (hd : b ^ 2 - 4 * a * c = -(n : ℤ)) (hb : |b| ≤ a) (hac : a ≤ c) (ha : 1 ≤ a) :
    3 * a ^ 2 ≤ (n : ℤ) := by
  have hle := abs_le.mp hb
  have h1 : 0 ≤ a - b := by linarith [hle.2]
  have h2 : 0 ≤ a + b := by linarith [hle.1]
  have hb2 : b ^ 2 ≤ a ^ 2 := by nlinarith [mul_nonneg h1 h2]
  have hac' : a ^ 2 ≤ a * c := by nlinarith
  have hn : (n : ℤ) = 4 * a * c - b ^ 2 := by linarith
  rw [hn]
  nlinarith [hb2, hac']

/-- In a reduced form of discriminant `-n` the last coefficient satisfies
`3 c ≤ n`. -/
lemma three_mul_le_last {n : ℕ} {a b c : ℤ}
    (hd : b ^ 2 - 4 * a * c = -(n : ℤ)) (hb : |b| ≤ a) (hac : a ≤ c) (ha : 1 ≤ a) :
    3 * c ≤ (n : ℤ) := by
  have hle := abs_le.mp hb
  have h1 : 0 ≤ a - b := by linarith [hle.2]
  have h2 : 0 ≤ a + b := by linarith [hle.1]
  have hb2 : b ^ 2 ≤ a ^ 2 := by nlinarith [mul_nonneg h1 h2]
  have hac' : a ^ 2 ≤ a * c := by nlinarith
  have hn : (n : ℤ) = 4 * a * c - b ^ 2 := by linarith
  rw [hn]
  nlinarith [hb2, hac', hac, ha]

/-- Reduced triples of discriminant `-n`, `n ≥ 1`, are exactly the triples
satisfying the abstract reduced/primitive conditions: the box appearing in
`reducedPrimFormTriples` is implied by them. -/
theorem mem_reduced_iff {n : ℕ} (a b c : ℤ) :
    (a, b, c) ∈ reducedPrimFormTriples n ↔
      b ^ 2 - 4 * a * c = -(n : ℤ) ∧ 1 ≤ a ∧ |b| ≤ a ∧ a ≤ c ∧
        (a = |b| → 0 ≤ b) ∧ (a = c → 0 ≤ b) ∧
        Int.gcd a (Int.gcd b c) = 1 := by
  rw [reducedPrimFormTriples, mem_filter]
  have hbox : ((a, b, c) ∈ (Icc (1 : ℤ) (n : ℤ) ×ˢ
      (Icc (-(n : ℤ)) (n : ℤ) ×ˢ Icc (1 : ℤ) (n : ℤ)))) ↔
      1 ≤ a ∧ a ≤ (n : ℤ) ∧ -(n : ℤ) ≤ b ∧ b ≤ (n : ℤ) ∧
        1 ≤ c ∧ c ≤ (n : ℤ) := by
    simp only [mem_product, mem_Icc, and_assoc]
  rw [hbox]
  constructor
  · rintro ⟨⟨ha1, -, -, -, -, -⟩, hd, hb, hac, hs1, hs2, hg⟩
    exact ⟨hd, ha1, hb, hac, hs1, hs2, hg⟩
  · rintro ⟨hd, ha1, hb, hac, hs1, hs2, hg⟩
    have h3c : 3 * c ≤ (n : ℤ) := three_mul_le_last hd hb hac ha1
    have hle := abs_le.mp hb
    have han : a ≤ (n : ℤ) := by nlinarith
    have hbn1 : -(n : ℤ) ≤ b := by nlinarith [hle.1]
    have hbn2 : b ≤ (n : ℤ) := by nlinarith [hle.2]
    have hcn : c ≤ (n : ℤ) := by nlinarith
    exact ⟨⟨ha1, han, hbn1, hbn2, by linarith, hcn⟩, hd, hb, hac, hs1, hs2, hg⟩

/-! ## The reduced pairs of a bounded discriminant -/

/-- `c` determined by the discriminant equation: `c = (b²+n)/(4a)`. -/
def cOf (n : ℕ) (a b : ℤ) : ℤ := (b ^ 2 + (n : ℤ)) / (4 * a)

/-- The reduced/primitive conditions, phrased on the pair `(a,b)` with `c`
computed from the discriminant equation. -/
abbrev isRedPair (n : ℕ) (a b : ℤ) : Prop :=
  b ^ 2 - 4 * a * cOf n a b = -(n : ℤ) ∧ 1 ≤ a ∧ |b| ≤ a ∧
    a ≤ cOf n a b ∧ (a = |b| → 0 ≤ b) ∧
    (a = cOf n a b → 0 ≤ b) ∧
    Int.gcd a (Int.gcd b (cOf n a b)) = 1

/-- Candidate pairs for a reduced primitive form of discriminant `-n`, `n ≤ 627`. -/
def pairBox : Finset (ℤ × ℤ) := Icc (1 : ℤ) 14 ×ˢ Icc (-14 : ℤ) 14

lemma cOf_eq_of_disc {n : ℕ} {a b c : ℤ} (ha : 1 ≤ a)
    (hd : b ^ 2 - 4 * a * c = -(n : ℤ)) : cOf n a b = c := by
  have h4 : b ^ 2 + (n : ℤ) = c * (4 * a) := by linarith
  exact Int.ediv_eq_of_eq_mul_left (by omega) h4

lemma isRedPair_of_isRed {n : ℕ} {a b c : ℤ} (ha : 1 ≤ a)
    (hd : b ^ 2 - 4 * a * c = -(n : ℤ)) (hb : |b| ≤ a) (hac : a ≤ c)
    (hs1 : a = |b| → 0 ≤ b) (hs2 : a = c → 0 ≤ b)
    (hg : Int.gcd a (Int.gcd b c) = 1) : isRedPair n a b := by
  have hc : cOf n a b = c := cOf_eq_of_disc ha hd
  simp only [isRedPair, hc]
  exact ⟨hd, ha, hb, hac, hs1, hs2, hg⟩

/-- The number of reduced primitive forms of discriminant `-n`, `n ≤ 627`, is
the number of reduced pairs in the small box. -/
theorem hPrim_eq_pair_card {n : ℕ} (_hn1 : 1 ≤ n) (hn2 : n ≤ 627) :
    hPrim n = (pairBox.filter (fun p => isRedPair n p.1 p.2)).card := by
  have key : reducedPrimFormTriples n =
      (pairBox.filter (fun p => isRedPair n p.1 p.2)).image
        (fun p => (p.1, p.2, cOf n p.1 p.2)) := by
    ext t
    obtain ⟨a, b, c⟩ := t
    constructor
    · intro ht
      obtain ⟨hd, ha1, hb, hac, hs1, hs2, hg⟩ := (mem_reduced_iff a b c).mp ht
      have h3a : 3 * a ^ 2 ≤ (n : ℤ) := three_mul_sq_le hd hb hac ha1
      have ha14 : a ≤ 14 := by
        have hn6 : (n : ℤ) ≤ (627 : ℤ) := by exact_mod_cast hn2
        have h3 : 3 * a ^ 2 ≤ (627 : ℤ) := by linarith
        have hlt : a < 15 := by nlinarith [sq_nonneg (a - 15)]
        omega
      have hb14 : b ≤ 14 ∧ -14 ≤ b := by
        have := abs_le.mp hb
        constructor <;> omega
      have hmem : (a, b) ∈ pairBox := by
        simp only [pairBox, mem_product, mem_Icc]
        exact ⟨⟨ha1, ha14⟩, ⟨hb14.2, hb14.1⟩⟩
      refine mem_image.mpr ⟨(a, b), mem_filter.mpr ⟨hmem, ?_⟩, ?_⟩
      · exact isRedPair_of_isRed ha1 hd hb hac hs1 hs2 hg
      · show (a, b, cOf n a b) = (a, b, c)
        rw [cOf_eq_of_disc ha1 hd]
    · intro ht
      obtain ⟨p, hp, hpe⟩ := mem_image.mp ht
      have hrp : isRedPair n p.1 p.2 := (mem_filter.mp hp).2
      rw [← hpe]
      exact (mem_reduced_iff p.1 p.2 (cOf n p.1 p.2)).mpr hrp
  rw [hPrim, key, card_image_of_injOn]
  intro p _ q _ hpq
  simp only [Prod.mk.injEq] at hpq
  exact Prod.ext hpq.1 hpq.2.1

/-! ## The solution pairs of `2a² + b² = n` -/

/-- Candidate solutions of `2a² + b² = n` for `n ≤ 627`. -/
def solBox : Finset (ℕ × ℕ) := Icc 1 17 ×ˢ Icc 1 25

/-- The number of positive coprime solutions of `2a² + b² = n`, `n ≤ 627`, is
the number of solutions in the small box. -/
theorem nCount_eq_sol_card {n : ℕ} (hn2 : n ≤ 627) :
    nCount n = (solBox.filter (fun p => 2 * p.1 ^ 2 + p.2 ^ 2 = n ∧
      p.1.Coprime p.2)).card := by
  have key : repeatedCoordSolutions n = solBox.filter (fun p =>
      2 * p.1 ^ 2 + p.2 ^ 2 = n ∧ p.1.Coprime p.2) := by
    ext p
    obtain ⟨a, b⟩ := p
    simp only [repeatedCoordSolutions, solBox, mem_filter, mem_product, mem_range, mem_Icc]
    constructor
    · rintro ⟨⟨h1, h2⟩, ⟨hpos1, hpos2, heq, hcop⟩⟩
      have ha17 : a ≤ 17 := by
        have h2a : 2 * a ^ 2 ≤ n := by nlinarith [Nat.zero_le b]
        have hlt : a < 18 := by nlinarith
        omega
      have hb25 : b ≤ 25 := by
        have hb2 : b ^ 2 ≤ n := by nlinarith [Nat.zero_le a]
        have hlt : b < 26 := by nlinarith
        omega
      exact ⟨⟨⟨hpos1, ha17⟩, ⟨hpos2, hb25⟩⟩, heq, hcop⟩
    · rintro ⟨⟨⟨h1, h2⟩, ⟨h3, h4⟩⟩, heq, hcop⟩
      have h2a : 2 * a ^ 2 ≤ n := by nlinarith [Nat.zero_le b]
      have hb2 : b ^ 2 ≤ n := by nlinarith [Nat.zero_le a]
      have ha_le : a ≤ n := by nlinarith
      have hb_le : b ≤ n := by nlinarith
      exact ⟨⟨by omega, by omega⟩, ⟨h1, h3, heq, hcop⟩⟩
  rw [nCount, key]

end ExceptionCounts
end A343099

namespace A343099
namespace ExceptionCounts

/-! ## The finite content: the thirteen listed integers -/

/-- Unfolding of the explicit exception list. -/
theorem mem_exceptions_iff {n : ℕ} :
    n ∈ exceptions ↔ n = 3 ∨ n = 11 ∨ n = 19 ∨ n = 27 ∨ n = 43 ∨ n = 51 ∨
      n = 67 ∨ n = 99 ∨ n = 123 ∨ n = 163 ∨ n = 187 ∨ n = 267 ∨ n = 627 := by
  simp [exceptions]

/-- **The finite content of the identity.**  For every listed integer the
reduced-form count and the coprime solution count of `2a² + b² = n` agree.
Both sides are computed by kernel reduction after the square-root reductions.
Note that no `Bad` hypothesis is needed here: `Bad` enters only through the
classification of the list, and `35` (not bad) shows that the identity itself is
false away from the list. -/
theorem hPrim_eq_nCount_of_mem_exceptions {n : ℕ} (hn : n ∈ exceptions) :
    hPrim n = nCount n := by
  rw [mem_exceptions_iff] at hn
  rcases hn with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  all_goals
    rw [hPrim_eq_pair_card (by norm_num) (by norm_num),
      nCount_eq_sol_card (by norm_num)]
    decide

end ExceptionCounts
end A343099


namespace A343099
namespace ExceptionCounts

/-- The computed reduced-form counts at the bad integers above `3`. -/
theorem hPrim_values :
    hPrim 11 = 1 ∧ hPrim 19 = 1 ∧ hPrim 27 = 1 ∧ hPrim 43 = 1 ∧ hPrim 51 = 2 ∧
      hPrim 67 = 1 ∧ hPrim 99 = 2 ∧ hPrim 123 = 2 ∧ hPrim 163 = 1 ∧ hPrim 187 = 2 ∧
      hPrim 267 = 2 ∧ hPrim 627 = 4 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  all_goals (rw [hPrim_eq_pair_card (by norm_num) (by norm_num)]; decide)

/-- The computed solution counts of `2a² + b² = n` at the bad integers above `3`. -/
theorem nCount_values :
    nCount 11 = 1 ∧ nCount 19 = 1 ∧ nCount 27 = 1 ∧ nCount 43 = 1 ∧ nCount 51 = 2 ∧
      nCount 67 = 1 ∧ nCount 99 = 2 ∧ nCount 123 = 2 ∧ nCount 163 = 1 ∧ nCount 187 = 2 ∧
      nCount 267 = 2 ∧ nCount 627 = 4 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  all_goals (rw [nCount_eq_sol_card (by norm_num)]; decide)

end ExceptionCounts
end A343099

#print axioms A343099.ExceptionCounts.hPrim_eq_nCount_of_mem_exceptions
#print axioms A343099.ExceptionCounts.hPrim_values
#print axioms A343099.ExceptionCounts.nCount_values
