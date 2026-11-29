import A343099.Orbit
import A343099.ThreeSquares
import A343099.RootPair

/-! ## The sign step: `r3prim n = 8 * #(positive ordered triples)` -/

namespace A343099.Count

open Finset

def Pos (n : ℕ) : Finset (ℕ × ℕ × ℕ) :=
  ((range (n + 1)) ×ˢ ((range (n + 1)) ×ˢ (range (n + 1)))).filter
    (fun p => 0 < p.1 ∧ 0 < p.2.1 ∧ 0 < p.2.2 ∧
      Nat.gcd p.1 (Nat.gcd p.2.1 p.2.2) = 1 ∧ p.1 ^ 2 + p.2.1 ^ 2 + p.2.2 ^ 2 = n)

lemma mem_Pos {n : ℕ} {p : ℕ × ℕ × ℕ} :
    p ∈ Pos n ↔ 0 < p.1 ∧ 0 < p.2.1 ∧ 0 < p.2.2 ∧
      Nat.gcd p.1 (Nat.gcd p.2.1 p.2.2) = 1 ∧ p.1 ^ 2 + p.2.1 ^ 2 + p.2.2 ^ 2 = n := by
  constructor
  · intro hp
    simp only [Pos, mem_filter, mem_product, mem_range] at hp
    exact ⟨hp.2.1, hp.2.2.1, hp.2.2.2.1, hp.2.2.2.2.1, hp.2.2.2.2.2⟩
  · rintro ⟨h0, h1, h2, hcop, hsum⟩
    simp only [Pos, mem_filter, mem_product, mem_range]
    exact ⟨⟨by nlinarith [h0, hsum], by nlinarith [h0, h1, hsum],
      by nlinarith [h0, h1, h2, hsum]⟩, h0, h1, h2, hcop, hsum⟩

/-- A primitive representation gives a positive ordered triple of absolute values. -/
lemma abs_mem_Pos {n : ℕ} (hn8 : n % 8 = 3) {v : ℤ × ℤ × ℤ}
    (hv : v ∈ A343099.Orbit.primRepTriples n) :
    (v.1.natAbs, v.2.1.natAbs, v.2.2.natAbs) ∈ Pos n := by
  rw [A343099.Orbit.primRepTriples_eq, mem_filter] at hv
  obtain ⟨hbox, hsum, hgcd⟩ := hv
  rw [A343099.Orbit.mem_box] at hbox
  obtain ⟨hx, hy, hz⟩ := hbox
  obtain ⟨hox, hoy, hoz⟩ :=
    A343099.odd_natAbs_of_three_mod_eight hn8 hsum
  have hsum' := A343099.three_squares_natAbs_eq v.1 v.2.1 v.2.2 hsum
  have hg : Nat.gcd v.1.natAbs (Nat.gcd v.2.1.natAbs v.2.2.natAbs) = 1 := hgcd
  refine mem_Pos.mpr ⟨?_, ?_, ?_, hg, hsum'⟩
  · exact hox.pos
  · exact hoy.pos
  · exact hoz.pos

/-- The absolute-value fibre of a positive triple has at most eight elements: it
is contained in the two sign choices per coordinate. -/
lemma fiber_card_le_eight {n : ℕ} {p : ℕ × ℕ × ℕ} (hp : p ∈ Pos n) :
    ((A343099.Orbit.primRepTriples n).filter
        (fun v => (v.1.natAbs, v.2.1.natAbs, v.2.2.natAbs) = p)).card ≤ 8 := by
  obtain ⟨h1, h2, h3, hcop, hsum⟩ := mem_Pos.mp hp
  have hle1 : p.1 ≤ n := by nlinarith [h1, hsum]
  have hle2 : p.2.1 ≤ n := by nlinarith [h1, h2, hsum]
  have hle3 : p.2.2 ≤ n := by nlinarith [h1, h2, h3, hsum]
  have hsub : (A343099.Orbit.primRepTriples n).filter
        (fun v => (v.1.natAbs, v.2.1.natAbs, v.2.2.natAbs) = p) ⊆
      A343099.Orbit.iccb n p.1 ×ˢ
        (A343099.Orbit.iccb n p.2.1 ×ˢ A343099.Orbit.iccb n p.2.2) := by
    intro v hv
    rw [mem_filter] at hv
    obtain ⟨hv1, hv2⟩ := hv
    rw [A343099.Orbit.primRepTriples_eq, mem_filter, A343099.Orbit.mem_box] at hv1
    obtain ⟨⟨ha, hb, hc⟩, -, -⟩ := hv1
    have e1 : v.1.natAbs = p.1 := congrArg Prod.fst hv2
    have e2 : v.2.1.natAbs = p.2.1 := congrArg (fun t => t.2.1) hv2
    have e3 : v.2.2.natAbs = p.2.2 := congrArg (fun t => t.2.2) hv2
    simp only [mem_product, A343099.Orbit.iccb, mem_filter]
    exact ⟨⟨ha, e1⟩, ⟨hb, e2⟩, hc, e3⟩
  refine le_trans (card_le_card hsub) ?_
  rw [card_product, card_product, A343099.Orbit.iccb_card h1 hle1,
    A343099.Orbit.iccb_card h2 hle2, A343099.Orbit.iccb_card h3 hle3]

/-- **The sign step.**  `r3prim n ≤ 8 * #(positive ordered triples)`. -/
theorem r3prim_le_eight_mul_Pos {n : ℕ} (hn8 : n % 8 = 3) :
    A343099.Orbit.r3prim n ≤ 8 * (Pos n).card := by
  have hmaps : ∀ v ∈ A343099.Orbit.primRepTriples n,
      (v.1.natAbs, v.2.1.natAbs, v.2.2.natAbs) ∈ Pos n := fun v hv => abs_mem_Pos hn8 hv
  have hmain := Finset.card_le_mul_card_image (s := A343099.Orbit.primRepTriples n)
    (f := fun v : ℤ × ℤ × ℤ => (v.1.natAbs, v.2.1.natAbs, v.2.2.natAbs)) 8 (by
      intro p hp
      obtain ⟨v, hv, rfl⟩ := mem_image.mp hp
      exact fiber_card_le_eight (hmaps v hv))
  have himg : (A343099.Orbit.primRepTriples n).image
      (fun v : ℤ × ℤ × ℤ => (v.1.natAbs, v.2.1.natAbs, v.2.2.natAbs)) ⊆ Pos n := by
    intro p hp
    obtain ⟨v, hv, rfl⟩ := mem_image.mp hp
    exact hmaps v hv
  have h2 : 8 * ((A343099.Orbit.primRepTriples n).image
      (fun v : ℤ × ℤ × ℤ => (v.1.natAbs, v.2.1.natAbs, v.2.2.natAbs))).card ≤
      8 * (Pos n).card := Nat.mul_le_mul_left 8 (card_le_card himg)
  exact le_trans hmain h2

end A343099.Count

#print axioms A343099.Count.r3prim_le_eight_mul_Pos
