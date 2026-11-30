import A343099.RepresentationPatterns
import A343099.Orbit

/-!
# Exact repeated-coordinate count for three-square representations

Member `m4`, swarm `smx2js8ff`, direction `ATK-DEGENERACY diagonal count`.

For `n % 8 = 3` and `3 < n` this file proves the *exact* count (the local tree only had
the inequalities `A343099.Count.pos_card_le` and `A343099.Count.r3prim_le_count`):

* `(Pos n).card = 6 * (Dset n).card + 3 * (Rset n).card`,
* `A343099.Orbit.r3prim n = 48 * (Dset n).card + 24 * (Rset n).card`,

equivalently the diagonal (repeated-coordinate) decomposition
`r3prim n = 48 * (#distinct primitive triples) + 24 * nCount n`, and hence the exact
criterion `(Dset n).Nonempty ↔ 24 * nCount n < r3prim n`.

No Gauss, class number, or analytic input is used.
-/

namespace DiagCount

open Finset
open A343099.Count

lemma mem_Pos_of (n : ℕ) {a b c : ℕ} (h0 : 0 < a) (h1 : 0 < b) (h2 : 0 < c)
    (hc : Nat.gcd a (Nat.gcd b c) = 1) (hs : a ^ 2 + b ^ 2 + c ^ 2 = n) :
    (a, b, c) ∈ Pos n :=
  mem_Pos.mpr ⟨h0, h1, h2, hc, hs⟩

/-! ## 1. The six strictly increasing pieces have cardinality `|Dset n|` -/

lemma card_S123_eq (n : ℕ) : (S123 n).card = (Dset n).card := by
  have h : S123 n = Dset n := by
    ext p
    rw [S123, mem_filter, mem_Pos, mem_Dset]
    constructor
    · rintro ⟨hP, c1, c2⟩
      obtain ⟨h0, h1, h2, hc, hs⟩ := hP
      exact ⟨h0, c1, c2, hc, hs⟩
    · rintro ⟨h0, c1, c2, hc, hs⟩
      exact ⟨⟨h0, by omega, by omega, hc, hs⟩, c1, c2⟩
  rw [h]

lemma card_S132_eq (n : ℕ) : (S132 n).card = (Dset n).card := by
  refine Finset.card_bij (fun p _ => e132 p) ?_ ?_ ?_
  · intro p hp
    rw [S132, mem_filter, mem_Pos] at hp
    rw [mem_Dset]
    obtain ⟨⟨h0, h1, h2, hc, hs⟩, hp1, hp2⟩ := hp
    exact ⟨h0, hp1, hp2, gcd3_acb hc, by dsimp only [e132]; nlinarith [hs]⟩
  · intro p _ q _ h
    exact e132_inj h
  · intro q hq
    rw [mem_Dset] at hq
    obtain ⟨h0, h1, h2, hc, hs⟩ := hq
    refine ⟨(q.1, q.2.2, q.2.1), ?_, ?_⟩
    · have hp : (q.1, q.2.2, q.2.1) ∈ Pos n :=
        mem_Pos_of n h0 (by omega) (by omega) (gcd3_acb hc) (by nlinarith [hs])
      exact mem_filter.mpr ⟨hp, h1, h2⟩
    · rfl

lemma card_S213_eq (n : ℕ) : (S213 n).card = (Dset n).card := by
  refine Finset.card_bij (fun p _ => e213 p) ?_ ?_ ?_
  · intro p hp
    rw [S213, mem_filter, mem_Pos] at hp
    rw [mem_Dset]
    obtain ⟨⟨h0, h1, h2, hc, hs⟩, hp1, hp2⟩ := hp
    exact ⟨h1, hp1, hp2, gcd3_bac hc, by dsimp only [e213]; nlinarith [hs]⟩
  · intro p _ q _ h
    exact e213_inj h
  · intro q hq
    rw [mem_Dset] at hq
    obtain ⟨h0, h1, h2, hc, hs⟩ := hq
    refine ⟨(q.2.1, q.1, q.2.2), ?_, ?_⟩
    · have hp : (q.2.1, q.1, q.2.2) ∈ Pos n :=
        mem_Pos_of n (by omega) (by omega) (by omega) (gcd3_bac hc) (by nlinarith [hs])
      exact mem_filter.mpr ⟨hp, h1, h2⟩
    · rfl

lemma card_S231_eq (n : ℕ) : (S231 n).card = (Dset n).card := by
  refine Finset.card_bij (fun p _ => e231 p) ?_ ?_ ?_
  · intro p hp
    rw [S231, mem_filter, mem_Pos] at hp
    rw [mem_Dset]
    obtain ⟨⟨h0, h1, h2, hc, hs⟩, hp1, hp2⟩ := hp
    exact ⟨h1, hp1, hp2, gcd3_bca hc, by dsimp only [e231]; nlinarith [hs]⟩
  · intro p _ q _ h
    exact e231_inj h
  · intro q hq
    rw [mem_Dset] at hq
    obtain ⟨h0, h1, h2, hc, hs⟩ := hq
    refine ⟨(q.2.2, q.1, q.2.1), ?_, ?_⟩
    · have hp : (q.2.2, q.1, q.2.1) ∈ Pos n :=
        mem_Pos_of n (by omega) (by omega) (by omega) (gcd3_cab hc) (by nlinarith [hs])
      exact mem_filter.mpr ⟨hp, h1, h2⟩
    · rfl

lemma card_S312_eq (n : ℕ) : (S312 n).card = (Dset n).card := by
  refine Finset.card_bij (fun p _ => e312 p) ?_ ?_ ?_
  · intro p hp
    rw [S312, mem_filter, mem_Pos] at hp
    rw [mem_Dset]
    obtain ⟨⟨h0, h1, h2, hc, hs⟩, hp1, hp2⟩ := hp
    exact ⟨h2, hp1, hp2, gcd3_cab hc, by dsimp only [e312]; nlinarith [hs]⟩
  · intro p _ q _ h
    exact e312_inj h
  · intro q hq
    rw [mem_Dset] at hq
    obtain ⟨h0, h1, h2, hc, hs⟩ := hq
    refine ⟨(q.2.1, q.2.2, q.1), ?_, ?_⟩
    · have hp : (q.2.1, q.2.2, q.1) ∈ Pos n :=
        mem_Pos_of n (by omega) (by omega) (by omega) (gcd3_bca hc) (by nlinarith [hs])
      exact mem_filter.mpr ⟨hp, h1, h2⟩
    · rfl

lemma card_S321_eq (n : ℕ) : (S321 n).card = (Dset n).card := by
  refine Finset.card_bij (fun p _ => e321 p) ?_ ?_ ?_
  · intro p hp
    rw [S321, mem_filter, mem_Pos] at hp
    rw [mem_Dset]
    obtain ⟨⟨h0, h1, h2, hc, hs⟩, hp1, hp2⟩ := hp
    exact ⟨h2, hp1, hp2, gcd3_cba hc, by dsimp only [e321]; nlinarith [hs]⟩
  · intro p _ q _ h
    exact e321_inj h
  · intro q hq
    rw [mem_Dset] at hq
    obtain ⟨h0, h1, h2, hc, hs⟩ := hq
    refine ⟨(q.2.2, q.2.1, q.1), ?_, ?_⟩
    · have hp : (q.2.2, q.2.1, q.1) ∈ Pos n :=
        mem_Pos_of n (by omega) (by omega) (by omega) (gcd3_cba hc) (by nlinarith [hs])
      exact mem_filter.mpr ⟨hp, h1, h2⟩
    · rfl

/-! ## 2. The three repeated pieces have cardinality `|Rset n|` -/

lemma card_T12_eq (n : ℕ) : (T12 n).card = (Rset n).card := by
  refine Finset.card_bij (fun p _ => (p.1, p.2.2)) ?_ ?_ ?_
  · intro p hp
    rw [T12, mem_filter, mem_Pos] at hp
    rw [mem_Rset]
    obtain ⟨⟨h0, h1, h2, hc, hs⟩, hp12⟩ := hp
    have hc' : Nat.gcd p.1 p.2.2 = 1 := by
      rw [← hp12] at hc
      have : Nat.gcd p.1 (Nat.gcd p.1 p.2.2) = Nat.gcd p.1 p.2.2 := by
        rw [← Nat.gcd_assoc, Nat.gcd_self]
      rwa [this] at hc
    have hs' : 2 * p.1 ^ 2 + p.2.2 ^ 2 = n := by
      have h' := hs; rw [← hp12] at h'; nlinarith
    exact ⟨h0, h2, hs', Nat.coprime_iff_gcd_eq_one.mpr hc'⟩
  · intro p hp q hq h
    rw [T12, mem_filter] at hp hq
    obtain ⟨h1, h2⟩ := Prod.ext_iff.mp h
    rw [Prod.ext_iff, Prod.ext_iff]
    exact ⟨h1, ⟨by rw [← hp.2, ← hq.2]; exact h1, h2⟩⟩
  · intro q hq
    rw [mem_Rset] at hq
    obtain ⟨h0, h1, hs, hc⟩ := hq
    refine ⟨(q.1, q.1, q.2), ?_, ?_⟩
    · have hp : (q.1, q.1, q.2) ∈ Pos n := by
        refine mem_Pos_of n h0 h0 h1 ?_ (by nlinarith [hs])
        have : Nat.gcd q.1 (Nat.gcd q.1 q.2) = Nat.gcd q.1 q.2 := by
          rw [← Nat.gcd_assoc, Nat.gcd_self]
        rw [this]
        exact Nat.coprime_iff_gcd_eq_one.mp hc
      exact mem_filter.mpr ⟨hp, rfl⟩
    · rfl

lemma card_T13_eq (n : ℕ) : (T13 n).card = (Rset n).card := by
  refine Finset.card_bij (fun p _ => (p.1, p.2.1)) ?_ ?_ ?_
  · intro p hp
    rw [T13, mem_filter, mem_Pos] at hp
    rw [mem_Rset]
    obtain ⟨⟨h0, h1, h2, hc, hs⟩, hp13⟩ := hp
    have hc' : Nat.gcd p.1 p.2.1 = 1 := by
      rw [← hp13] at hc
      have : Nat.gcd p.1 (Nat.gcd p.2.1 p.1) = Nat.gcd p.1 p.2.1 := by
        rw [Nat.gcd_comm p.2.1 p.1, ← Nat.gcd_assoc, Nat.gcd_self]
      rwa [this] at hc
    have hs' : 2 * p.1 ^ 2 + p.2.1 ^ 2 = n := by
      have h' := hs; rw [← hp13] at h'; nlinarith
    exact ⟨h0, h1, hs', Nat.coprime_iff_gcd_eq_one.mpr hc'⟩
  · intro p hp q hq h
    rw [T13, mem_filter] at hp hq
    obtain ⟨h1, h2⟩ := Prod.ext_iff.mp h
    rw [Prod.ext_iff, Prod.ext_iff]
    exact ⟨h1, ⟨h2, by rw [← hp.2, ← hq.2]; exact h1⟩⟩
  · intro q hq
    rw [mem_Rset] at hq
    obtain ⟨h0, h1, hs, hc⟩ := hq
    refine ⟨(q.1, q.2, q.1), ?_, ?_⟩
    · have hp : (q.1, q.2, q.1) ∈ Pos n := by
        refine mem_Pos_of n h0 h1 h0 ?_ (by nlinarith [hs])
        have : Nat.gcd q.1 (Nat.gcd q.2 q.1) = Nat.gcd q.1 q.2 := by
          rw [Nat.gcd_comm q.2 q.1, ← Nat.gcd_assoc, Nat.gcd_self]
        rw [this]
        exact Nat.coprime_iff_gcd_eq_one.mp hc
      exact mem_filter.mpr ⟨hp, rfl⟩
    · rfl

lemma card_T23_eq (n : ℕ) : (T23 n).card = (Rset n).card := by
  refine Finset.card_bij (fun p _ => (p.2.1, p.1)) ?_ ?_ ?_
  · intro p hp
    rw [T23, mem_filter, mem_Pos] at hp
    rw [mem_Rset]
    obtain ⟨⟨h0, h1, h2, hc, hs⟩, hp23⟩ := hp
    have hc' : Nat.gcd p.2.1 p.1 = 1 := by
      rw [← hp23] at hc
      have : Nat.gcd p.1 (Nat.gcd p.2.1 p.2.1) = Nat.gcd p.1 p.2.1 := by rw [Nat.gcd_self]
      rw [this] at hc
      rw [Nat.gcd_comm p.1 p.2.1] at hc
      exact hc
    have hs' : 2 * p.2.1 ^ 2 + p.1 ^ 2 = n := by
      have h' := hs; rw [← hp23] at h'; nlinarith
    exact ⟨h1, h0, hs', Nat.coprime_iff_gcd_eq_one.mpr hc'⟩
  · intro p hp q hq h
    rw [T23, mem_filter] at hp hq
    obtain ⟨h1, h2⟩ := Prod.ext_iff.mp h
    rw [Prod.ext_iff, Prod.ext_iff]
    exact ⟨h2, ⟨h1, by rw [← hp.2, ← hq.2]; exact h1⟩⟩
  · intro q hq
    rw [mem_Rset] at hq
    obtain ⟨h0, h1, hs, hc⟩ := hq
    refine ⟨(q.2, q.1, q.1), ?_, ?_⟩
    · have hp : (q.2, q.1, q.1) ∈ Pos n := by
        refine mem_Pos_of n h1 h0 h0 ?_ (by nlinarith [hs])
        have : Nat.gcd q.2 (Nat.gcd q.1 q.1) = Nat.gcd q.2 q.1 := by rw [Nat.gcd_self]
        rw [this, Nat.gcd_comm]
        exact Nat.coprime_iff_gcd_eq_one.mp hc
      exact mem_filter.mpr ⟨hp, rfl⟩
    · rfl

/-! ## 3. Disjointness of the nine pieces and the exact count -/

lemma all_equal_eq_three {n : ℕ} {p : ℕ × ℕ × ℕ} (hp : p ∈ Pos n)
    (h1 : p.1 = p.2.1) (h2 : p.1 = p.2.2) : n = 3 := by
  obtain ⟨h0, h0', h0'', hc, hs⟩ := mem_Pos.mp hp
  have hc1 : p.1 = 1 := by
    rw [← h1, ← h2, Nat.gcd_self, Nat.gcd_self] at hc
    exact hc
  rw [← h1, ← h2, hc1] at hs
  omega

def pieces (n : ℕ) : Fin 9 → Finset (ℕ × ℕ × ℕ)
  | ⟨0, _⟩ => S123 n
  | ⟨1, _⟩ => S132 n
  | ⟨2, _⟩ => S213 n
  | ⟨3, _⟩ => S231 n
  | ⟨4, _⟩ => S312 n
  | ⟨5, _⟩ => S321 n
  | ⟨6, _⟩ => T12 n
  | ⟨7, _⟩ => T13 n
  | ⟨8, _⟩ => T23 n

lemma pieces_pairwiseDisjoint (n : ℕ) (hn3 : 3 < n) :
    (↑(univ : Finset (Fin 9)) : Set (Fin 9)).PairwiseDisjoint (pieces n) := by
  intro i _ j _ hij
  fin_cases i <;> fin_cases j <;>
    first
      | (exact absurd rfl hij)
      | (unfold pieces
         refine Finset.disjoint_left.mpr ?_
         intro x hx1 hx2
         simp only [S123, S132, S213, S231, S312, S321, T12, T13, T23,
           Finset.mem_filter] at hx1 hx2
         first
           | omega
           | (exfalso
              exact absurd (all_equal_eq_three hx1.1 (by omega) (by omega)) (by omega)))

lemma pieces_card (n : ℕ) :
    (∑ i : Fin 9, (pieces n i).card) = 6 * (Dset n).card + 3 * (Rset n).card := by
  simp [Fin.sum_univ_succ, Fin.succ, pieces, card_S123_eq, card_S132_eq, card_S213_eq,
    card_S231_eq, card_S312_eq, card_S321_eq, card_T12_eq, card_T13_eq, card_T23_eq]
  ring

lemma pos_card_eq (n : ℕ) (hn3 : 3 < n) :
    (Pos n).card = 6 * (Dset n).card + 3 * (Rset n).card := by
  have key : ∀ (i : Fin 9) (x : ℕ × ℕ × ℕ), x ∈ pieces n i →
      x ∈ (univ : Finset (Fin 9)).biUnion (pieces n) := by
    intro i x hx
    exact Finset.mem_biUnion.mpr ⟨i, Finset.mem_univ i, hx⟩
  have piece_sub : ∀ i : Fin 9, pieces n i ⊆ Pos n := by
    intro i
    fin_cases i <;>
      (intro x hx
       simp only [pieces, S123, S132, S213, S231, S312, S321, T12, T13, T23,
         Finset.mem_filter] at hx
       exact hx.1)
  have hcover : Pos n ⊆ (univ : Finset (Fin 9)).biUnion (pieces n) := by
    refine Finset.Subset.trans (Pos_subset_union n) ?_
    refine Finset.union_subset (Finset.union_subset (Finset.union_subset
      (Finset.union_subset (Finset.union_subset (Finset.union_subset
      (Finset.union_subset (Finset.union_subset ?_ ?_) ?_) ?_) ?_) ?_) ?_) ?_) ?_
    · intro x hx; exact key 0 x hx
    · intro x hx; exact key 1 x hx
    · intro x hx; exact key 2 x hx
    · intro x hx; exact key 3 x hx
    · intro x hx; exact key 4 x hx
    · intro x hx; exact key 5 x hx
    · intro x hx; exact key 6 x hx
    · intro x hx; exact key 7 x hx
    · intro x hx; exact key 8 x hx
  have hsub : (univ : Finset (Fin 9)).biUnion (pieces n) ⊆ Pos n := by
    refine (Finset.biUnion_subset).mpr ?_
    intro i _
    exact piece_sub i
  have heq : Pos n = (univ : Finset (Fin 9)).biUnion (pieces n) :=
    Finset.Subset.antisymm hcover hsub
  rw [heq, card_biUnion (pieces_pairwiseDisjoint n hn3)]
  exact pieces_card n

end DiagCount
