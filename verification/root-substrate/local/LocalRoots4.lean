/-
A343099.RootDensity: CRT multiplicativity of the local root count (the archive's `RootCRT`).
-/
import LocalRoots3

namespace A343099.RootDensity

open scoped BigOperators

/-- The square-root count of `-d` modulo a product of coprime moduli is multiplicative. -/
theorem card_filter_sq_mul (d m n : ℕ) [NeZero m] [NeZero n] [NeZero (m * n)]
    (hc : m.Coprime n) :
    ((Finset.univ : Finset (ZMod (m * n))).filter (fun y => y ^ 2 = -(d : ZMod (m * n)))).card
      = ((Finset.univ : Finset (ZMod m)).filter (fun y => y ^ 2 = -(d : ZMod m))).card
        * ((Finset.univ : Finset (ZMod n)).filter (fun y => y ^ 2 = -(d : ZMod n))).card := by
  classical
  obtain ⟨e, -⟩ : ∃ e : ZMod (m * n) ≃+* (ZMod m × ZMod n), True := ⟨ZMod.chineseRemainder hc, trivial⟩
  rw [← Finset.card_product]
  refine Finset.card_bij (fun y _ => ((e y).1, (e y).2)) ?_ ?_ ?_
  · intro y hy
    simp only [Finset.mem_filter, Finset.mem_univ, Finset.mem_product, true_and] at hy ⊢
    have step1 : e (y ^ 2) = (e y) ^ 2 := map_pow e y 2
    have step2 : e (-(d : ZMod (m * n))) = (-(d : ZMod m), -(d : ZMod n)) := by
      rw [map_neg, map_natCast]
      rfl
    have hsq : (e y) ^ 2 = (-(d : ZMod m), -(d : ZMod n)) := by
      rw [← step1, hy, step2]
    constructor
    · have h := congrArg Prod.fst hsq
      simpa [pow_two] using h
    · have h := congrArg Prod.snd hsq
      simpa [pow_two] using h
  · intro y hy y' hy' heq
    exact e.injective heq
  · intro p hp
    simp only [Finset.mem_product, Finset.mem_filter, Finset.mem_univ, true_and] at hp
    obtain ⟨hp1, hp2⟩ := hp
    have hp2eq : p ^ 2 = (-(d : ZMod m), -(d : ZMod n)) := by
      show (p.1 ^ 2, p.2 ^ 2) = (-(d : ZMod m), -(d : ZMod n))
      rw [hp1, hp2]
    refine ⟨e.symm p, ?_, ?_⟩
    · simp only [Finset.mem_filter, Finset.mem_univ, true_and]
      have h1 : e ((e.symm p) ^ 2) = (-(d : ZMod m), -(d : ZMod n)) := by
        rw [map_pow, RingEquiv.apply_symm_apply, hp2eq]
      have h2 : e (-(d : ZMod (m * n))) = (-(d : ZMod m), -(d : ZMod n)) := by
        rw [map_neg, map_natCast]
        rfl
      exact e.injective (by rw [h1, h2])
    · simp

/-- The local root count `rho` is multiplicative in coprime arguments. -/
theorem residues_card_mul (d m n : ℕ) (hd : d % 8 = 3) (hm : m ≠ 0) (hn : n ≠ 0)
    (hc : m.Coprime n) :
    (residues d (m * n)).card = (residues d m).card * (residues d n).card := by
  rcases Nat.even_or_odd m with ⟨c, rfl⟩ | hmodd
  · -- m even
    have h1 : (residues d (c + c)).card = 0 :=
      residues_card_eq_zero_of_even d _ hd ⟨c, by ring⟩
    have h2 : (residues d ((c + c) * n)).card = 0 := by
      rw [show (c + c) * n = (c * n + c * n) by ring]
      exact residues_card_eq_zero_of_even d _ hd ⟨c * n, by ring⟩
    rw [h1, h2]; simp
  · rcases Nat.even_or_odd n with ⟨c, rfl⟩ | hnodd
    · have h1 : (residues d (c + c)).card = 0 :=
        residues_card_eq_zero_of_even d _ hd ⟨c, by ring⟩
      have h2 : (residues d (m * (c + c))).card = 0 := by
        rw [show m * (c + c) = (m * c + m * c) by ring]
        exact residues_card_eq_zero_of_even d _ hd ⟨m * c, by ring⟩
      rw [h1, h2]; simp
    · -- both odd: transport to `ZMod`
      have hmn_ne : m * n ≠ 0 := Nat.mul_ne_zero hm hn
      have hmnodd : (m * n) % 2 = 1 := by
        rw [Nat.mul_mod]
        rw [Nat.odd_iff.mp hmodd, Nat.odd_iff.mp hnodd]
      haveI : NeZero m := ⟨hm⟩
      haveI : NeZero n := ⟨hn⟩
      haveI : NeZero (m * n) := ⟨hmn_ne⟩
      have h1 := card_residues_eq_sq_roots d (m * n) hd hmnodd
      have h2 := card_residues_eq_sq_roots d m hd (Nat.odd_iff.mp hmodd)
      have h3 := card_residues_eq_sq_roots d n hd (Nat.odd_iff.mp hnodd)
      have h4 := card_filter_sq_mul d m n hc
      rw [h1, h2, h3, h4]

#print axioms residues_card_mul
#print axioms card_filter_sq_mul

end A343099.RootDensity
