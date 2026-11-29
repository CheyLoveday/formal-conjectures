import A343099.Defs

namespace A343099

lemma oddSquare_mod_eight (a : ℕ) : (2 * a + 1) ^ 2 % 8 = 1 := by
  obtain ⟨k, hk⟩ := (Nat.even_mul_succ_self a).two_dvd
  rw [show (2 * a + 1) ^ 2 = 8 * k + 1 by nlinarith]
  omega

lemma representable_mod_eight {n : ℕ} (h : Representable n) : n % 8 = 3 := by
  obtain ⟨a, b, c, -, -, rfl⟩ := h
  have ha := oddSquare_mod_eight a
  have hb := oddSquare_mod_eight b
  have hc := oddSquare_mod_eight c
  omega

lemma representable_iff_exists_odd {n : ℕ} :
    Representable n ↔ ∃ x y z : ℕ, Odd x ∧ Odd y ∧ Odd z ∧ x < y ∧ y < z ∧
      n = x ^ 2 + y ^ 2 + z ^ 2 := by
  constructor
  · rintro ⟨a, b, c, hab, hbc, rfl⟩
    exact ⟨2 * a + 1, 2 * b + 1, 2 * c + 1, ⟨a, rfl⟩, ⟨b, rfl⟩, ⟨c, rfl⟩,
      by omega, by omega, rfl⟩
  · rintro ⟨x, y, z, ⟨a, rfl⟩, ⟨b, rfl⟩, ⟨c, rfl⟩, hxy, hyz, rfl⟩
    exact ⟨a, b, c, by omega, by omega, rfl⟩

/-- Multiplication by an odd square preserves the representation predicate. -/
lemma representable_mul_odd_sq {d : ℕ} (h : Representable d) (f : ℕ) (hf : Odd f) :
    Representable (d * f ^ 2) := by
  rw [representable_iff_exists_odd] at h ⊢
  obtain ⟨x, y, z, hx, hy, hz, hxy, hyz, rfl⟩ := h
  refine ⟨x * f, y * f, z * f, hx.mul hf, hy.mul hf, hz.mul hf, ?_, ?_, ?_⟩
  · exact (Nat.mul_lt_mul_right (by obtain ⟨t, rfl⟩ := hf; omega)).2 hxy
  · exact (Nat.mul_lt_mul_right (by obtain ⟨t, rfl⟩ := hf; omega)).2 hyz
  · ring

lemma bad_odd {n : ℕ} (h : Bad n) : Odd n := by
  rw [Nat.odd_iff]
  have := h.1
  omega

lemma odd_of_mul_odd_sq {d f : ℕ} (h : Odd (d * f ^ 2)) : Odd f := by
  have hs : Odd (f ^ 2) := (Nat.odd_mul.mp h).2
  have he : Odd (f * f) := by simpa [pow_two] using hs
  exact (Nat.odd_mul.mp he).1

lemma bad_squarefree_descent {n d f : ℕ} (hn : Bad n) (hfactor : f ^ 2 * d = n)
    (hf : Odd f) : Bad d := by
  have hn' : d * f ^ 2 = n := by nlinarith [hfactor]
  have hfsq : f ^ 2 % 8 = 1 := by
    obtain ⟨t, rfl⟩ := hf
    exact oddSquare_mod_eight t
  have hmod : d % 8 = 3 := by
    have hnmod := hn.1
    rw [← hn', Nat.mul_mod, hfsq] at hnmod
    simpa using hnmod
  refine ⟨hmod, fun hd ↦ hn.2 ?_⟩
  rw [← hn']
  exact representable_mul_odd_sq hd f hf

lemma cores_subset_exceptions : cores ⊆ exceptions := by
  decide

/-- A convenient constructor for explicit representation witnesses. -/
lemma representable_of_witness {n a b c : ℕ} (hab : a < b) (hbc : b < c)
    (h : n = (2 * a + 1) ^ 2 + (2 * b + 1) ^ 2 + (2 * c + 1) ^ 2) :
    Representable n := ⟨a, b, c, hab, hbc, h⟩

lemma representable_75 : Representable 75 := by
  apply representable_of_witness (a := 0) (b := 2) (c := 3) <;> decide

lemma representable_147 : Representable 147 := by
  apply representable_of_witness (a := 0) (b := 2) (c := 5) <;> decide

lemma representable_243 : Representable 243 := by
  apply representable_of_witness (a := 2) (b := 3) (c := 6) <;> decide

lemma representable_387 : Representable 387 := by
  apply representable_of_witness (a := 0) (b := 2) (c := 9) <;> decide

lemma representable_603 : Representable 603 := by
  apply representable_of_witness (a := 2) (b := 3) (c := 11) <;> decide

lemma representable_891 : Representable 891 := by
  apply representable_of_witness (a := 0) (b := 3) (c := 14) <;> decide

lemma representable_1107 : Representable 1107 := by
  apply representable_of_witness (a := 2) (b := 5) (c := 15) <;> decide

lemma representable_1467 : Representable 1467 := by
  apply representable_of_witness (a := 0) (b := 12) (c := 14) <;> decide

end A343099
