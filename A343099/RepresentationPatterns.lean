import A343099.RepresentationSigns

set_option maxHeartbeats 4000000

namespace A343099.Count

open Finset

/-- Strictly increasing positive triples: the distinct absolute value data. -/
def Dset (n : ℕ) : Finset (ℕ × ℕ × ℕ) :=
  ((range (n + 1)) ×ˢ ((range (n + 1)) ×ˢ (range (n + 1)))).filter
    (fun p => 0 < p.1 ∧ p.1 < p.2.1 ∧ p.2.1 < p.2.2 ∧
      Nat.gcd p.1 (Nat.gcd p.2.1 p.2.2) = 1 ∧ p.1 ^ 2 + p.2.1 ^ 2 + p.2.2 ^ 2 = n)

lemma mem_Dset {n : ℕ} {p : ℕ × ℕ × ℕ} :
    p ∈ Dset n ↔ 0 < p.1 ∧ p.1 < p.2.1 ∧ p.2.1 < p.2.2 ∧
      Nat.gcd p.1 (Nat.gcd p.2.1 p.2.2) = 1 ∧ p.1 ^ 2 + p.2.1 ^ 2 + p.2.2 ^ 2 = n := by
  constructor
  · intro hp
    simp only [Dset, mem_filter, mem_product, mem_range] at hp
    exact ⟨hp.2.1, hp.2.2.1, hp.2.2.2.1, hp.2.2.2.2.1, hp.2.2.2.2.2⟩
  · rintro ⟨h0, h1, h2, hcop, hsum⟩
    simp only [Dset, mem_filter, mem_product, mem_range]
    exact ⟨⟨by nlinarith [h0, h1, hsum], by nlinarith [h0, h1, h2, hsum],
      by nlinarith [h0, h1, h2, hsum]⟩, h0, h1, h2, hcop, hsum⟩

/-- The repeated-coordinate index set (the project's `repeatedCoordSolutions`). -/
def Rset (n : ℕ) : Finset (ℕ × ℕ) :=
  ((range (n + 1)) ×ˢ (range (n + 1))).filter
    (fun p => 0 < p.1 ∧ 0 < p.2 ∧ 2 * p.1 ^ 2 + p.2 ^ 2 = n ∧ p.1.Coprime p.2)

lemma mem_Rset {n : ℕ} {p : ℕ × ℕ} :
    p ∈ Rset n ↔ 0 < p.1 ∧ 0 < p.2 ∧ 2 * p.1 ^ 2 + p.2 ^ 2 = n ∧ p.1.Coprime p.2 := by
  constructor
  · intro hp
    simp only [Rset, mem_filter, mem_product, mem_range] at hp
    exact ⟨hp.2.1, hp.2.2.1, hp.2.2.2.1, hp.2.2.2.2⟩
  · rintro ⟨h0, h1, hsum, hcop⟩
    simp only [Rset, mem_filter, mem_product, mem_range]
    exact ⟨⟨by nlinarith [h0, hsum], by nlinarith [h0, h1, hsum]⟩, h0, h1, hsum, hcop⟩

/-! ## The nine pattern classes -/

def S123 (n : ℕ) : Finset (ℕ × ℕ × ℕ) :=
  (Pos n).filter (fun p => p.1 < p.2.1 ∧ p.2.1 < p.2.2)
def S132 (n : ℕ) : Finset (ℕ × ℕ × ℕ) :=
  (Pos n).filter (fun p => p.1 < p.2.2 ∧ p.2.2 < p.2.1)
def S213 (n : ℕ) : Finset (ℕ × ℕ × ℕ) :=
  (Pos n).filter (fun p => p.2.1 < p.1 ∧ p.1 < p.2.2)
def S231 (n : ℕ) : Finset (ℕ × ℕ × ℕ) :=
  (Pos n).filter (fun p => p.2.1 < p.2.2 ∧ p.2.2 < p.1)
def S312 (n : ℕ) : Finset (ℕ × ℕ × ℕ) :=
  (Pos n).filter (fun p => p.2.2 < p.1 ∧ p.1 < p.2.1)
def S321 (n : ℕ) : Finset (ℕ × ℕ × ℕ) :=
  (Pos n).filter (fun p => p.2.2 < p.2.1 ∧ p.2.1 < p.1)
def T12 (n : ℕ) : Finset (ℕ × ℕ × ℕ) := (Pos n).filter (fun p => p.1 = p.2.1)
def T13 (n : ℕ) : Finset (ℕ × ℕ × ℕ) := (Pos n).filter (fun p => p.1 = p.2.2)
def T23 (n : ℕ) : Finset (ℕ × ℕ × ℕ) := (Pos n).filter (fun p => p.2.1 = p.2.2)

/-! ## Coordinate permutations -/

def e132 (p : ℕ × ℕ × ℕ) : ℕ × ℕ × ℕ := (p.1, p.2.2, p.2.1)
def e213 (p : ℕ × ℕ × ℕ) : ℕ × ℕ × ℕ := (p.2.1, p.1, p.2.2)
def e231 (p : ℕ × ℕ × ℕ) : ℕ × ℕ × ℕ := (p.2.1, p.2.2, p.1)
def e312 (p : ℕ × ℕ × ℕ) : ℕ × ℕ × ℕ := (p.2.2, p.1, p.2.1)
def e321 (p : ℕ × ℕ × ℕ) : ℕ × ℕ × ℕ := (p.2.2, p.2.1, p.1)

lemma e132_inj : Function.Injective e132 := by
  intro p q h
  simp only [e132] at h
  obtain ⟨h1, hh⟩ := Prod.ext_iff.mp h
  obtain ⟨h2, h3⟩ := Prod.ext_iff.mp hh
  exact Prod.ext h1 (Prod.ext h3 h2)
lemma e213_inj : Function.Injective e213 := by
  intro p q h
  simp only [e213] at h
  obtain ⟨h1, hh⟩ := Prod.ext_iff.mp h
  obtain ⟨h2, h3⟩ := Prod.ext_iff.mp hh
  exact Prod.ext h2 (Prod.ext h1 h3)
lemma e231_inj : Function.Injective e231 := by
  intro p q h
  simp only [e231] at h
  obtain ⟨h1, hh⟩ := Prod.ext_iff.mp h
  obtain ⟨h2, h3⟩ := Prod.ext_iff.mp hh
  exact Prod.ext h3 (Prod.ext h1 h2)
lemma e312_inj : Function.Injective e312 := by
  intro p q h
  simp only [e312] at h
  obtain ⟨h1, hh⟩ := Prod.ext_iff.mp h
  obtain ⟨h2, h3⟩ := Prod.ext_iff.mp hh
  exact Prod.ext h2 (Prod.ext h3 h1)
lemma e321_inj : Function.Injective e321 := by
  intro p q h
  simp only [e321] at h
  obtain ⟨h1, hh⟩ := Prod.ext_iff.mp h
  obtain ⟨h2, h3⟩ := Prod.ext_iff.mp hh
  exact Prod.ext h3 (Prod.ext h2 h1)

/-! ## gcd permutation lemmas -/

lemma gcd3_bac {a b c : ℕ} (h : Nat.gcd a (Nat.gcd b c) = 1) :
    Nat.gcd b (Nat.gcd a c) = 1 := by
  have hd : Nat.gcd b (Nat.gcd a c) ∣ Nat.gcd a (Nat.gcd b c) := by
    refine Nat.dvd_gcd ?_ (Nat.dvd_gcd ?_ ?_)
    · exact Nat.dvd_trans (Nat.gcd_dvd_right b (Nat.gcd a c)) (Nat.gcd_dvd_left a c)
    · exact Nat.gcd_dvd_left b (Nat.gcd a c)
    · exact Nat.dvd_trans (Nat.gcd_dvd_right b (Nat.gcd a c)) (Nat.gcd_dvd_right a c)
  rw [h] at hd; exact Nat.dvd_one.mp hd

lemma gcd3_acb {a b c : ℕ} (h : Nat.gcd a (Nat.gcd b c) = 1) :
    Nat.gcd a (Nat.gcd c b) = 1 := by
  rw [Nat.gcd_comm c b]; exact h

lemma gcd3_bca {a b c : ℕ} (h : Nat.gcd a (Nat.gcd b c) = 1) :
    Nat.gcd b (Nat.gcd c a) = 1 := by
  have hd : Nat.gcd b (Nat.gcd c a) ∣ Nat.gcd a (Nat.gcd b c) := by
    refine Nat.dvd_gcd ?_ (Nat.dvd_gcd ?_ ?_)
    · exact Nat.dvd_trans (Nat.gcd_dvd_right b (Nat.gcd c a)) (Nat.gcd_dvd_right c a)
    · exact Nat.gcd_dvd_left b (Nat.gcd c a)
    · exact Nat.dvd_trans (Nat.gcd_dvd_right b (Nat.gcd c a)) (Nat.gcd_dvd_left c a)
  rw [h] at hd; exact Nat.dvd_one.mp hd

lemma gcd3_cab {a b c : ℕ} (h : Nat.gcd a (Nat.gcd b c) = 1) :
    Nat.gcd c (Nat.gcd a b) = 1 := by
  have hd : Nat.gcd c (Nat.gcd a b) ∣ Nat.gcd a (Nat.gcd b c) := by
    refine Nat.dvd_gcd ?_ (Nat.dvd_gcd ?_ ?_)
    · exact Nat.dvd_trans (Nat.gcd_dvd_right c (Nat.gcd a b)) (Nat.gcd_dvd_left a b)
    · exact Nat.dvd_trans (Nat.gcd_dvd_right c (Nat.gcd a b)) (Nat.gcd_dvd_right a b)
    · exact Nat.gcd_dvd_left c (Nat.gcd a b)
  rw [h] at hd; exact Nat.dvd_one.mp hd

lemma gcd3_cba {a b c : ℕ} (h : Nat.gcd a (Nat.gcd b c) = 1) :
    Nat.gcd c (Nat.gcd b a) = 1 := by
  have hd : Nat.gcd c (Nat.gcd b a) ∣ Nat.gcd a (Nat.gcd b c) := by
    refine Nat.dvd_gcd ?_ (Nat.dvd_gcd ?_ ?_)
    · exact Nat.dvd_trans (Nat.gcd_dvd_right c (Nat.gcd b a)) (Nat.gcd_dvd_right b a)
    · exact Nat.dvd_trans (Nat.gcd_dvd_right c (Nat.gcd b a)) (Nat.gcd_dvd_left b a)
    · exact Nat.gcd_dvd_left c (Nat.gcd b a)
  rw [h] at hd; exact Nat.dvd_one.mp hd

/-! ## The six strictly increasing patterns have at most `|Dset|` elements -/

lemma card_S123 (n : ℕ) : (S123 n).card ≤ (Dset n).card := by
  refine Finset.card_le_card ?_
  intro p hp
  simp only [S123, mem_filter, mem_Pos, mem_Dset] at hp ⊢
  obtain ⟨⟨h0, h1, h2, hc, hs⟩, hp1, hp2⟩ := hp
  exact ⟨h0, hp1, hp2, hc, hs⟩

lemma card_S132 (n : ℕ) : (S132 n).card ≤ (Dset n).card := by
  refine Finset.card_le_card_of_injOn e132 ?_ (fun p _ q _ h => e132_inj h)
  intro p hp
  simp only [S132, mem_coe, mem_filter, mem_Pos, mem_Dset] at hp ⊢
  obtain ⟨⟨h0, h1, h2, hc, hs⟩, hp1, hp2⟩ := hp
  exact ⟨h0, hp1, hp2, gcd3_acb hc, by dsimp only [e132]; nlinarith [hs]⟩

lemma card_S213 (n : ℕ) : (S213 n).card ≤ (Dset n).card := by
  refine Finset.card_le_card_of_injOn e213 ?_ (fun p _ q _ h => e213_inj h)
  intro p hp
  simp only [S213, mem_coe, mem_filter, mem_Pos, mem_Dset] at hp ⊢
  obtain ⟨⟨h0, h1, h2, hc, hs⟩, hp1, hp2⟩ := hp
  exact ⟨h1, hp1, hp2, gcd3_bac hc, by dsimp only [e213]; nlinarith [hs]⟩

lemma card_S231 (n : ℕ) : (S231 n).card ≤ (Dset n).card := by
  refine Finset.card_le_card_of_injOn e231 ?_ (fun p _ q _ h => e231_inj h)
  intro p hp
  simp only [S231, mem_coe, mem_filter, mem_Pos, mem_Dset] at hp ⊢
  obtain ⟨⟨h0, h1, h2, hc, hs⟩, hp1, hp2⟩ := hp
  exact ⟨h1, hp1, hp2, gcd3_bca hc, by dsimp only [e231]; nlinarith [hs]⟩

lemma card_S312 (n : ℕ) : (S312 n).card ≤ (Dset n).card := by
  refine Finset.card_le_card_of_injOn e312 ?_ (fun p _ q _ h => e312_inj h)
  intro p hp
  simp only [S312, mem_coe, mem_filter, mem_Pos, mem_Dset] at hp ⊢
  obtain ⟨⟨h0, h1, h2, hc, hs⟩, hp1, hp2⟩ := hp
  exact ⟨h2, hp1, hp2, gcd3_cab hc, by dsimp only [e312]; nlinarith [hs]⟩

lemma card_S321 (n : ℕ) : (S321 n).card ≤ (Dset n).card := by
  refine Finset.card_le_card_of_injOn e321 ?_ (fun p _ q _ h => e321_inj h)
  intro p hp
  simp only [S321, mem_coe, mem_filter, mem_Pos, mem_Dset] at hp ⊢
  obtain ⟨⟨h0, h1, h2, hc, hs⟩, hp1, hp2⟩ := hp
  exact ⟨h2, hp1, hp2, gcd3_cba hc, by dsimp only [e321]; nlinarith [hs]⟩

/-! ## The three repeated patterns have at most `|Rset|` elements -/

lemma card_T12 (n : ℕ) : (T12 n).card ≤ (Rset n).card := by
  have hinj : Set.InjOn (fun p : ℕ × ℕ × ℕ => (p.1, p.2.2)) ↑(T12 n) := by
    intro p hp q hq h
    simp only [T12, mem_coe, mem_filter] at hp hq
    simp only at h
    obtain ⟨h1, h2⟩ := Prod.ext_iff.mp h
    rw [Prod.ext_iff, Prod.ext_iff]
    exact ⟨h1, ⟨by rw [← hp.2, ← hq.2]; exact h1, h2⟩⟩
  refine Finset.card_le_card_of_injOn (fun p : ℕ × ℕ × ℕ => (p.1, p.2.2)) ?_ hinj
  intro p hp
  simp only [T12, mem_coe, mem_filter, mem_Pos, mem_Rset] at hp ⊢
  obtain ⟨⟨h0, h1, h2, hc, hs⟩, hp12⟩ := hp
  have hc' : Nat.gcd p.1 p.2.2 = 1 := by
    rw [← hp12] at hc
    have : Nat.gcd p.1 (Nat.gcd p.1 p.2.2) = Nat.gcd p.1 p.2.2 := by
      rw [← Nat.gcd_assoc, Nat.gcd_self]
    rwa [this] at hc
  have hs' : 2 * p.1 ^ 2 + p.2.2 ^ 2 = n := by
    have h' := hs
    rw [← hp12] at h'
    nlinarith
  exact ⟨h0, h2, hs', Nat.coprime_iff_gcd_eq_one.mpr hc'⟩

lemma card_T13 (n : ℕ) : (T13 n).card ≤ (Rset n).card := by
  have hinj : Set.InjOn (fun p : ℕ × ℕ × ℕ => (p.1, p.2.1)) ↑(T13 n) := by
    intro p hp q hq h
    simp only [T13, mem_coe, mem_filter] at hp hq
    simp only at h
    obtain ⟨h1, h2⟩ := Prod.ext_iff.mp h
    rw [Prod.ext_iff, Prod.ext_iff]
    exact ⟨h1, ⟨h2, by rw [← hp.2, ← hq.2]; exact h1⟩⟩
  refine Finset.card_le_card_of_injOn (fun p : ℕ × ℕ × ℕ => (p.1, p.2.1)) ?_ hinj
  intro p hp
  simp only [T13, mem_coe, mem_filter, mem_Pos, mem_Rset] at hp ⊢
  obtain ⟨⟨h0, h1, h2, hc, hs⟩, hp13⟩ := hp
  have hc' : Nat.gcd p.1 p.2.1 = 1 := by
    rw [← hp13] at hc
    have : Nat.gcd p.1 (Nat.gcd p.2.1 p.1) = Nat.gcd p.1 p.2.1 := by
      rw [Nat.gcd_comm p.2.1 p.1, ← Nat.gcd_assoc, Nat.gcd_self]
    rwa [this] at hc
  have hs' : 2 * p.1 ^ 2 + p.2.1 ^ 2 = n := by
    have h' := hs
    rw [← hp13] at h'
    nlinarith
  exact ⟨h0, h1, hs', Nat.coprime_iff_gcd_eq_one.mpr hc'⟩

lemma card_T23 (n : ℕ) : (T23 n).card ≤ (Rset n).card := by
  have hinj : Set.InjOn (fun p : ℕ × ℕ × ℕ => (p.2.1, p.1)) ↑(T23 n) := by
    intro p hp q hq h
    simp only [T23, mem_coe, mem_filter] at hp hq
    simp only at h
    obtain ⟨h1, h2⟩ := Prod.ext_iff.mp h
    rw [Prod.ext_iff, Prod.ext_iff]
    exact ⟨h2, ⟨h1, by rw [← hp.2, ← hq.2]; exact h1⟩⟩
  refine Finset.card_le_card_of_injOn (fun p : ℕ × ℕ × ℕ => (p.2.1, p.1)) ?_ hinj
  intro p hp
  simp only [T23, mem_coe, mem_filter, mem_Pos, mem_Rset] at hp ⊢
  obtain ⟨⟨h0, h1, h2, hc, hs⟩, hp23⟩ := hp
  have hc' : Nat.gcd p.2.1 p.1 = 1 := by
    rw [← hp23] at hc
    have : Nat.gcd p.1 (Nat.gcd p.2.1 p.2.1) = Nat.gcd p.1 p.2.1 := by rw [Nat.gcd_self]
    rw [this] at hc
    rw [Nat.gcd_comm p.1 p.2.1] at hc
    exact hc
  have hs' : 2 * p.2.1 ^ 2 + p.1 ^ 2 = n := by
    have h' := hs
    rw [← hp23] at h'
    nlinarith
  exact ⟨h1, h0, hs', Nat.coprime_iff_gcd_eq_one.mpr hc'⟩

/-! ## Cover and assembly -/

set_option maxHeartbeats 1000000 in
lemma shape_trich (a b c : ℕ) :
    (a < b ∧ b < c) ∨ (a < c ∧ c < b) ∨ (b < a ∧ a < c) ∨ (b < c ∧ c < a) ∨
      (c < a ∧ a < b) ∨ (c < b ∧ b < a) ∨ a = b ∨ a = c ∨ b = c := by
  omega

lemma Pos_subset_union (n : ℕ) :
    Pos n ⊆ (((((((S123 n ∪ S132 n) ∪ S213 n) ∪ S231 n) ∪ S312 n) ∪ S321 n)
      ∪ T12 n) ∪ T13 n) ∪ T23 n := by
  intro p hp
  have htrich := shape_trich p.1 p.2.1 p.2.2
  simp only [S123, S132, S213, S231, S312, S321, T12, T13, T23, mem_filter,
    mem_union]
  tauto

/-- **The sharp count bound on positive triples.** -/
theorem pos_card_le (n : ℕ) :
    (Pos n).card ≤ 6 * (Dset n).card + 3 * (Rset n).card := by
  refine le_trans (card_le_card (Pos_subset_union n)) ?_
  have b1 := card_S123 n
  have b2 := card_S132 n
  have b3 := card_S213 n
  have b4 := card_S231 n
  have b5 := card_S312 n
  have b6 := card_S321 n
  have b7 := card_T12 n
  have b8 := card_T13 n
  have b9 := card_T23 n
  have c1 := card_union_le (S123 n) (S132 n)
  have c2 := card_union_le (S123 n ∪ S132 n) (S213 n)
  have c3 := card_union_le ((S123 n ∪ S132 n) ∪ S213 n) (S231 n)
  have c4 := card_union_le (((S123 n ∪ S132 n) ∪ S213 n) ∪ S231 n) (S312 n)
  have c5 := card_union_le ((((S123 n ∪ S132 n) ∪ S213 n) ∪ S231 n) ∪ S312 n) (S321 n)
  have c6 := card_union_le (((((S123 n ∪ S132 n) ∪ S213 n) ∪ S231 n) ∪ S312 n)
    ∪ S321 n) (T12 n)
  have c7 := card_union_le ((((((S123 n ∪ S132 n) ∪ S213 n) ∪ S231 n) ∪ S312 n)
    ∪ S321 n) ∪ T12 n) (T13 n)
  have c8 := card_union_le (((((((S123 n ∪ S132 n) ∪ S213 n) ∪ S231 n) ∪ S312 n)
    ∪ S321 n) ∪ T12 n) ∪ T13 n) (T23 n)
  generalize hd : (Dset n).card = d at b1 b2 b3 b4 b5 b6 ⊢
  generalize hq : (Rset n).card = q at b7 b8 b9 ⊢
  generalize h1 : (S123 n).card = s1 at c1 c2 c3 c4 c5 c6 c7 c8 ⊢
  omega

/-- **The count bound in the form needed by the interior route.** -/
theorem r3prim_le_count {n : ℕ} (hn8 : n % 8 = 3) :
    A343099.Orbit.r3prim n ≤ 48 * (Dset n).card + 24 * (Rset n).card := by
  have h1 := r3prim_le_eight_mul_Pos hn8
  have h2 := pos_card_le n
  nlinarith

end A343099.Count
