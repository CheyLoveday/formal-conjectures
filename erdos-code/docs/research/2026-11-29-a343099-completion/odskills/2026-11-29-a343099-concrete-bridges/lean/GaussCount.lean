import SquarefreeBoundary
import SignedRepresentation
import Mathlib.Tactic.FinCases

namespace A343099.GaussCount

abbrev Triple := ℤ × ℤ × ℤ
abbrev Positions := Fin 3 × Bool × Bool × Bool

private def signedTriples (d : ℕ) : Finset Triple :=
  let B := Finset.Icc (-(d : ℤ)) (d : ℤ)
  (B ×ˢ (B ×ˢ B)).filter fun v => v.1.natAbs^2 + v.2.1.natAbs^2 + v.2.2.natAbs^2 = d

/-- All signed ordered integer representations, with no symmetry quotient. -/
def r3 (d : ℕ) : ℕ := (signedTriples d).card

def repeatedPairs (d : ℕ) : Finset (ℕ × ℕ) :=
  (Finset.Icc 1 d ×ˢ Finset.Icc 1 d).filter (fun ab => 2*ab.1^2 + ab.2^2 = d)

private def signed (s : Bool) (a : ℕ) : ℤ := if s then -(a : ℤ) else a

private theorem abs_signed (s : Bool) (a : ℕ) : (signed s a).natAbs = a := by
  cases s <;> simp [signed]

private theorem sign_recovers (s : Bool) {a : ℕ} (ha : 0 < a) :
    (decide (signed s a < 0)) = s := by cases s <;> simp [signed, ha]

private theorem signed_bounds (s : Bool) {a d : ℕ} (ha : a ≤ d) :
    -(d : ℤ) ≤ signed s a ∧ signed s a ≤ (d : ℤ) := by
  have h : (a : ℤ) ≤ d := by exact_mod_cast ha
  have hn : (0 : ℤ) ≤ a := by positivity
  cases s <;> simp only [signed, Bool.false_eq_true, ite_false, ite_true] <;> omega

private theorem recover_signed (z : ℤ) : signed (decide (z < 0)) z.natAbs = z := by
  unfold signed
  by_cases hz : z < 0
  · simp only [hz, decide_true, ite_true]
    omega
  · simp only [hz, decide_false, Bool.false_eq_true, ite_false]
    omega

private def place (ab : ℕ × ℕ) (i : Fin 3) : ℕ × ℕ × ℕ :=
  if i = 0 then (ab.2,ab.1,ab.1) else if i = 1 then (ab.1,ab.2,ab.1) else (ab.1,ab.1,ab.2)

private def encode (t : (ℕ × ℕ) × Positions) : Triple :=
  let abc := place t.1 t.2.1
  (signed t.2.2.1 abc.1, signed t.2.2.2.1 abc.2.1, signed t.2.2.2.2 abc.2.2)

private def absTriple (t : Triple) : ℕ × ℕ × ℕ := (t.1.natAbs,t.2.1.natAbs,t.2.2.natAbs)

private theorem abs_encode (t : (ℕ × ℕ) × Positions) :
    absTriple (encode t) = place t.1 t.2.1 := by simp [encode, absTriple, abs_signed]

private theorem pair_mem {d : ℕ} {ab : ℕ × ℕ} (h : ab ∈ repeatedPairs d) :
    (1 ≤ ab.1 ∧ ab.1 ≤ d) ∧ (1 ≤ ab.2 ∧ ab.2 ≤ d) ∧ 2*ab.1^2+ab.2^2=d := by
  simpa only [repeatedPairs, Finset.mem_filter, Finset.mem_product, Finset.mem_Icc,
    and_assoc] using h

private theorem unequal {d : ℕ} (hsf : Squarefree d) (hd : 3 < d)
    {a b : ℕ} (h : 2*a^2+b^2=d) : a ≠ b := by
  intro he
  subst b
  have hdiv : a*a ∣ d := ⟨3, by nlinarith only [h]⟩
  have ha := Nat.isUnit_iff.mp (hsf a hdiv)
  norm_num [ha] at h
  omega

private theorem encode_injOn {d : ℕ} (hsf : Squarefree d) (hd : 3 < d) :
    Set.InjOn encode (↑(repeatedPairs d ×ˢ (Finset.univ : Finset Positions))) := by
  rintro ⟨ab, i, s, t, u⟩ hx ⟨xy, j, s', t', u'⟩ hy he
  have hab := pair_mem (ab := ab) (Finset.mem_product.mp hx).1
  have hxy := pair_mem (ab := xy) (Finset.mem_product.mp hy).1
  have hne := unequal hsf hd hab.2.2
  have hne' := unequal hsf hd hxy.2.2
  have hplace := congrArg absTriple he
  simp only [abs_encode] at hplace
  change place ab i = place xy j at hplace
  have hr : ab = xy ∧ i = j := by
    have cases3 (k : Fin 3) : k = 0 ∨ k = 1 ∨ k = 2 := by omega
    rcases cases3 i with rfl | rfl | rfl <;> rcases cases3 j with rfl | rfl | rfl <;>
      norm_num [place, Prod.mk.injEq] at hplace ⊢ <;>
      first | exact Prod.ext (by omega) (by omega) | (rcases hplace with ⟨h1,h2,h3⟩; omega) | exact hplace.2
  obtain ⟨rfl,rfl⟩ := hr
  let abc := place ab i
  have hpos : 0 < abc.1 ∧ 0 < abc.2.1 ∧ 0 < abc.2.2 := by
    dsimp only [abc, place]
    split_ifs <;> dsimp <;> omega
  have h1 := congrArg (fun z : Triple => decide (z.1 < 0)) he
  have h2 := congrArg (fun z : Triple => decide (z.2.1 < 0)) he
  have h3 := congrArg (fun z : Triple => decide (z.2.2 < 0)) he
  change decide (signed s abc.1 < 0) = decide (signed s' abc.1 < 0) at h1
  change decide (signed t abc.2.1 < 0) = decide (signed t' abc.2.1 < 0) at h2
  change decide (signed u abc.2.2 < 0) = decide (signed u' abc.2.2 < 0) at h3
  rw [sign_recovers _ hpos.1,sign_recovers _ hpos.1] at h1
  rw [sign_recovers _ hpos.2.1,sign_recovers _ hpos.2.1] at h2
  rw [sign_recovers _ hpos.2.2,sign_recovers _ hpos.2.2] at h3
  subst s' t' u'
  rfl

private theorem encode_mem {d : ℕ} {t : (ℕ × ℕ) × Positions}
    (ht : t ∈ repeatedPairs d ×ˢ (Finset.univ : Finset Positions)) :
    encode t ∈ signedTriples d := by
  have hab := pair_mem (Finset.mem_product.mp ht).1
  let abc := place t.1 t.2.1
  have hbds : abc.1 ≤ d ∧ abc.2.1 ≤ d ∧ abc.2.2 ≤ d := by
    dsimp only [abc, place]
    split_ifs <;> dsimp <;> omega
  have hn : abc.1^2 + abc.2.1^2 + abc.2.2^2 = d := by
    dsimp only [abc, place]
    split_ifs <;> nlinarith only [hab.2.2]
  simp only [encode, signedTriples, Finset.mem_filter, Finset.mem_product, Finset.mem_Icc,
    abs_signed]
  exact ⟨⟨signed_bounds _ hbds.1, signed_bounds _ hbds.2.1, signed_bounds _ hbds.2.2⟩, hn⟩

private theorem all_coordinates_odd {a b c d : ℕ}
    (hn : a^2+b^2+c^2=d) (hd : d % 8 = 3) :
    a % 2 = 1 ∧ b % 2 = 1 ∧ c % 2 = 1 := by
  have h := hd
  rw [← hn, Nat.add_mod _ (_^2) 8, Nat.add_mod (a^2) (b^2) 8,
    Nat.pow_mod, Nat.pow_mod b, Nat.pow_mod c] at h
  have checked : ∀ i j k : Fin 8,
      (((i.val^2 % 8+j.val^2 % 8) % 8)+k.val^2 % 8) % 8 = 3 →
      i.val % 2 = 1 ∧ j.val % 2 = 1 ∧ k.val % 2 = 1 := by decide +kernel
  have hc := checked ⟨a%8,by omega⟩ ⟨b%8,by omega⟩ ⟨c%8,by omega⟩ h
  simpa only [Nat.mod_mod_of_dvd _ (by decide : 2 ∣ 8)] using hc

private theorem repeated_of_bad {d : ℕ} (hbad : A343099.Bad d) {z : Triple}
    (hz : z ∈ signedTriples d) :
    ∃ t ∈ repeatedPairs d ×ˢ (Finset.univ : Finset Positions), encode t = z := by
  have hsum := (Finset.mem_filter.mp hz).2
  let a := z.1.natAbs
  let b := z.2.1.natAbs
  let c := z.2.2.natAbs
  change a^2+b^2+c^2=d at hsum
  obtain ⟨ha,hb,hc⟩ := all_coordinates_odd hsum hbad.1
  have square_cast (x : ℤ) : ((x.natAbs^2 : ℕ) : ℤ) = x^2 := by simp [sq_abs]
  have hsumZ : (d : ℤ) = z.1^2+z.2.1^2+z.2.2^2 := by
    rw [← square_cast z.1, ← square_cast z.2.1, ← square_cast z.2.2]
    exact_mod_cast hsum.symm
  have hrepeat : a = b ∨ a = c ∨ b = c := by
    by_contra! h
    have neSq (x y : ℤ) (hxy : x.natAbs ≠ y.natAbs) : x^2 ≠ y^2 := by
      rw [← square_cast x, ← square_cast y]
      exact_mod_cast (fun e : x.natAbs^2 = y.natAbs^2 => hxy
        ((Nat.pow_left_inj (by decide : (2 : ℕ) ≠ 0)).mp e))
    exact hbad.2 (A343099.Consolidated.representation_of_signed_squares hbad.1 hsumZ
      (neSq _ _ h.1) (neSq _ _ h.2.1) (neSq _ _ h.2.2))
  have make_pair {u v : ℕ} (hu : 0 < u) (hv : 0 < v) (h : 2*u^2+v^2=d) :
      (u,v) ∈ repeatedPairs d := by
    have h1 : u ≤ u^2 := by simpa [pow_two] using Nat.le_mul_self u
    have h2 : v ≤ v^2 := by simpa [pow_two] using Nat.le_mul_self v
    refine Finset.mem_filter.mpr ⟨Finset.mem_product.mpr
      ⟨Finset.mem_Icc.mpr ⟨hu, ?_⟩, Finset.mem_Icc.mpr ⟨hv, ?_⟩⟩, h⟩
    · omega
    · omega
  have make_encoding (uv : ℕ × ℕ) (i : Fin 3) (huv : uv ∈ repeatedPairs d)
      (h : place uv i = (a,b,c)) :
      ∃ t ∈ repeatedPairs d ×ˢ (Finset.univ : Finset Positions), encode t = z := by
    refine ⟨(uv,i,decide (z.1 < 0),decide (z.2.1 < 0),decide (z.2.2 < 0)),
      Finset.mem_product.mpr ⟨huv,Finset.mem_univ _⟩,?_⟩
    dsimp only [encode]
    rw [h]
    exact Prod.ext (recover_signed _) (Prod.ext (recover_signed _) (recover_signed _))
  rcases hrepeat with hab | hac | hbc
  · apply make_encoding (a,c) 2 (make_pair (by omega) (by omega) (by rw [← hab] at hsum; nlinarith))
    simp [place, hab]
  · apply make_encoding (a,b) 1 (make_pair (by omega) (by omega) (by rw [← hac] at hsum; nlinarith))
    simp [place, hac]
  · apply make_encoding (b,a) 0 (make_pair (by omega) (by omega) (by rw [← hbc] at hsum; nlinarith))
    simp [place, hbc]

theorem r3_eq_of_bad {d : ℕ} (hsf : Squarefree d) (hd : 3 < d) (hbad : A343099.Bad d) :
    r3 d = 24 * (repeatedPairs d).card := by
  have he : (repeatedPairs d ×ˢ (Finset.univ : Finset Positions)).image encode =
      signedTriples d := by
    ext z
    exact ⟨fun hz => by obtain ⟨t,ht,rfl⟩ := Finset.mem_image.mp hz; exact encode_mem ht,
      fun hz => Finset.mem_image.mpr (repeated_of_bad hbad hz)⟩
  unfold r3
  rw [← he, Finset.card_image_of_injOn (encode_injOn hsf hd), Finset.card_product]
  rw [show (Finset.univ : Finset Positions).card = 24 by decide +kernel, Nat.mul_comm]

/-- The exact one-sided Gauss supplier needed for the squarefree branch. -/
def SquarefreeGauss : Prop :=
  ∀ d, Squarefree d → d % 8 = 3 → 3 < d →
    24 * A343099.Consolidated.Cutoff.h d ≤ r3 d

theorem forms_le_repeatedPairs (gauss : SquarefreeGauss) {d : ℕ}
    (hsf : Squarefree d) (hd : 3 < d) (hbad : A343099.Bad d) :
    A343099.Consolidated.Cutoff.h d ≤ (repeatedPairs d).card := by
  have h := gauss d hsf hbad.1 hd
  rw [r3_eq_of_bad hsf hd hbad] at h
  omega

#print axioms r3_eq_of_bad
#print axioms forms_le_repeatedPairs

end A343099.GaussCount
