import A343099.Structural

namespace A343099

private lemma square_mod_eight (x : ZMod 8) : x ^ 2 = 0 ∨ x ^ 2 = 1 ∨ x ^ 2 = 4 := by
  fin_cases x <;> decide

private lemma odd_of_square_eq_one_mod_eight {x : ℤ} (hx : (x : ZMod 8) ^ 2 = 1) : Odd x := by
  by_contra hodd
  rw [Int.not_odd_iff_even, even_iff_two_dvd] at hodd
  obtain ⟨k, hk⟩ := hodd
  rw [hk] at hx
  push_cast at hx
  have heven : ∀ t : ZMod 8, (2 * t) ^ 2 = 0 ∨ (2 * t) ^ 2 = 4 := by decide
  have hk := heven (k : ZMod 8)
  rw [hx] at hk
  exact (by decide : ¬ ((1 : ZMod 8) = 0 ∨ (1 : ZMod 8) = 4)) hk

lemma odd_natAbs_of_three_mod_eight {n : ℕ} {x y z : ℤ} (hn : n % 8 = 3)
    (hsum : x ^ 2 + y ^ 2 + z ^ 2 = (n : ℤ)) :
    Odd x.natAbs ∧ Odd y.natAbs ∧ Odd z.natAbs := by
  have hn' : (n : ZMod 8) = 3 := by
    rw [← ZMod.natCast_mod, hn]
    norm_num
  have hsum' : (x : ZMod 8) ^ 2 + (y : ZMod 8) ^ 2 + (z : ZMod 8) ^ 2 = 3 := by
    have hc := congrArg (fun t : ℤ => (t : ZMod 8)) hsum
    simpa [hn'] using hc
  have hx := square_mod_eight (x : ZMod 8)
  have hy := square_mod_eight (y : ZMod 8)
  have hz := square_mod_eight (z : ZMod 8)
  have hone : (x : ZMod 8) ^ 2 = 1 ∧ (y : ZMod 8) ^ 2 = 1 ∧
      (z : ZMod 8) ^ 2 = 1 := by
    rcases hx with hx | hx | hx <;> rcases hy with hy | hy | hy <;>
      rcases hz with hz | hz | hz
    all_goals rw [hx, hy, hz] at hsum' ⊢
    all_goals revert hsum'
    all_goals decide
  obtain ⟨hxone, hyone, hzone⟩ := hone
  exact ⟨Int.natAbs_odd.mpr (odd_of_square_eq_one_mod_eight hxone),
    Int.natAbs_odd.mpr (odd_of_square_eq_one_mod_eight hyone),
    Int.natAbs_odd.mpr (odd_of_square_eq_one_mod_eight hzone)⟩

lemma three_squares_natAbs_eq {n : ℕ} (x y z : ℤ)
    (h : x ^ 2 + y ^ 2 + z ^ 2 = (n : ℤ)) :
    x.natAbs ^ 2 + y.natAbs ^ 2 + z.natAbs ^ 2 = n := by
  apply Int.ofNat.inj
  change (((x.natAbs ^ 2 : ℕ) : ℤ) + ((y.natAbs ^ 2 : ℕ) : ℤ) +
    ((z.natAbs ^ 2 : ℕ) : ℤ)) = (n : ℤ)
  simpa only [Nat.cast_pow, Int.natAbs_sq] using h

end A343099

namespace A343099

private lemma representable_of_ordered_natAbs {n : ℕ} {x y z : ℤ}
    (hn : n % 8 = 3) (hsum : x ^ 2 + y ^ 2 + z ^ 2 = (n : ℤ))
    (hxy : x.natAbs < y.natAbs) (hyz : y.natAbs < z.natAbs) :
    Representable n := by
  obtain ⟨hxodd, hyodd, hzodd⟩ := odd_natAbs_of_three_mod_eight hn hsum
  obtain ⟨a, ha⟩ := hxodd
  obtain ⟨b, hb⟩ := hyodd
  obtain ⟨c, hc⟩ := hzodd
  have hx : x.natAbs = 2 * a + 1 := by omega
  have hy : y.natAbs = 2 * b + 1 := by omega
  have hz : z.natAbs = 2 * c + 1 := by omega
  refine ⟨a, b, c, by omega, by omega, ?_⟩
  rw [← hx, ← hy, ← hz]
  exact (three_squares_natAbs_eq x y z hsum).symm

/-- If `n` is not a sum of three distinct odd squares, every integer
three-square representation of `n ≡ 3 (mod 8)` has a coincident pair of
coordinates in absolute value. -/
theorem not_pairwise_distinct_squares_of_bad {n : ℕ} (hb : Bad n)
    {p : ℤ × ℤ × ℤ} (hp : p.1 ^ 2 + p.2.1 ^ 2 + p.2.2 ^ 2 = (n : ℤ)) :
    ¬ (p.1 ^ 2 ≠ p.2.1 ^ 2 ∧ p.2.1 ^ 2 ≠ p.2.2 ^ 2 ∧
      p.1 ^ 2 ≠ p.2.2 ^ 2) := by
  intro hd
  have hxy : p.1.natAbs ≠ p.2.1.natAbs := by
    intro h
    apply hd.1
    calc
      p.1 ^ 2 = (p.1.natAbs : ℤ) ^ 2 := (Int.natAbs_sq _).symm
      _ = (p.2.1.natAbs : ℤ) ^ 2 := congrArg (fun k : ℕ => (k : ℤ) ^ 2) h
      _ = p.2.1 ^ 2 := Int.natAbs_sq _
  have hyz : p.2.1.natAbs ≠ p.2.2.natAbs := by
    intro h
    apply hd.2.1
    calc
      p.2.1 ^ 2 = (p.2.1.natAbs : ℤ) ^ 2 := (Int.natAbs_sq _).symm
      _ = (p.2.2.natAbs : ℤ) ^ 2 := congrArg (fun k : ℕ => (k : ℤ) ^ 2) h
      _ = p.2.2 ^ 2 := Int.natAbs_sq _
  have hxz : p.1.natAbs ≠ p.2.2.natAbs := by
    intro h
    apply hd.2.2
    calc
      p.1 ^ 2 = (p.1.natAbs : ℤ) ^ 2 := (Int.natAbs_sq _).symm
      _ = (p.2.2.natAbs : ℤ) ^ 2 := congrArg (fun k : ℕ => (k : ℤ) ^ 2) h
      _ = p.2.2 ^ 2 := Int.natAbs_sq _
  have hcases :
      (p.1.natAbs < p.2.1.natAbs ∧ p.2.1.natAbs < p.2.2.natAbs) ∨
      (p.2.1.natAbs < p.1.natAbs ∧ p.1.natAbs < p.2.2.natAbs) ∨
      (p.1.natAbs < p.2.2.natAbs ∧ p.2.2.natAbs < p.2.1.natAbs) ∨
      (p.2.2.natAbs < p.1.natAbs ∧ p.1.natAbs < p.2.1.natAbs) ∨
      (p.2.1.natAbs < p.2.2.natAbs ∧ p.2.2.natAbs < p.1.natAbs) ∨
      (p.2.2.natAbs < p.2.1.natAbs ∧ p.2.1.natAbs < p.1.natAbs) := by
    omega
  rcases hcases with h | h | h | h | h | h
  · exact hb.2 (representable_of_ordered_natAbs hb.1 hp h.1 h.2)
  · exact hb.2 (representable_of_ordered_natAbs hb.1 (by linear_combination hp) h.1 h.2)
  · exact hb.2 (representable_of_ordered_natAbs hb.1 (by linear_combination hp) h.1 h.2)
  · exact hb.2 (representable_of_ordered_natAbs hb.1 (by linear_combination hp) h.1 h.2)
  · exact hb.2 (representable_of_ordered_natAbs hb.1 (by linear_combination hp) h.1 h.2)
  · exact hb.2 (representable_of_ordered_natAbs hb.1 (by linear_combination hp) h.1 h.2)

end A343099
