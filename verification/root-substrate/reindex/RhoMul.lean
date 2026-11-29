import Rb

/-!
# Multiplicativity of the local root count in coprime arguments

`rho d m` counts the roots of `X^2 + X + (d+1)/4` modulo `m`.  By the Chinese remainder
theorem the root sets for coprime `m` and `n` are in bijection with pairs of root sets,
so `rho d (m*n) = rho d m * rho d n`.  This is the step that makes the square-divisor
sum `sqDivSum (rho d)` multiplicative, which together with the prime-power values of
`rho` gives `sqDivSum (rho d) n = coeff (chi d) n`.
-/

namespace A343099.Reindex

/-- Polynomials with natural coefficients respect congruences. -/
lemma polynomial_modEq (d m : ℕ) {r s : ℕ} (h : r ≡ s [MOD m]) :
    polynomial d r ≡ polynomial d s [MOD m] := by
  unfold polynomial
  exact ((h.pow 2).add h).add (Nat.ModEq.refl _)

lemma dvd_polynomial_mod (d m r : ℕ) :
    m ∣ polynomial d r ↔ m ∣ polynomial d (r % m) := by
  have h : polynomial d r ≡ polynomial d (r % m) [MOD m] :=
    polynomial_modEq d m (Nat.mod_modEq r m).symm
  rw [Nat.dvd_iff_mod_eq_zero, Nat.dvd_iff_mod_eq_zero,
    show polynomial d r % m = polynomial d (r % m) % m from h]

lemma dvd_polynomial_of_modEq (d m : ℕ) {r s : ℕ} (h : r ≡ s [MOD m]) :
    m ∣ polynomial d r ↔ m ∣ polynomial d s := by
  rw [dvd_polynomial_mod d m r, dvd_polynomial_mod d m s, h]

/-- **Multiplicativity of the local root count** for coprime moduli. -/
theorem rho_mul (d : ℕ) {m n : ℕ} (h : m.Coprime n) :
    rho d (m * n) = rho d m * rho d n := by
  rcases Nat.eq_zero_or_pos m with hm | hm
  · subst hm
    have hn : n = 1 := (Nat.coprime_zero_left n).mp h
    subst hn
    rw [Nat.zero_mul, rho_zero, rho_one, Nat.mul_one]
  rcases Nat.eq_zero_or_pos n with hn | hn
  · subst hn
    have hm1 : m = 1 := (Nat.coprime_zero_left m).mp h.symm
    subst hm1
    rw [Nat.mul_zero, rho_zero, rho_one, Nat.one_mul]
  unfold rho
  rw [← Finset.card_product]
  refine Finset.card_bij (fun r _ => (r % m, r % n)) ?_ ?_ ?_
  · intro r hr
    obtain ⟨hrlt, hrdiv⟩ := Finset.mem_filter.mp hr
    have hm_dvd : m ∣ polynomial d r := dvd_trans (dvd_mul_right m n) hrdiv
    have hn_dvd : n ∣ polynomial d r := dvd_trans (dvd_mul_left n m) hrdiv
    rw [Finset.mem_product, Finset.mem_filter, Finset.mem_filter, Finset.mem_range,
      Finset.mem_range]
    exact ⟨⟨Nat.mod_lt _ hm, (dvd_polynomial_mod d m r).mp hm_dvd⟩,
      ⟨Nat.mod_lt _ hn, (dvd_polynomial_mod d n r).mp hn_dvd⟩⟩
  · intro r1 hr1 r2 hr2 heq
    have h1 : r1 % m = r2 % m := congrArg Prod.fst heq
    have h2 : r1 % n = r2 % n := congrArg Prod.snd heq
    have hlt1 : r1 < m * n := Finset.mem_range.mp (Finset.mem_filter.mp hr1).1
    have hlt2 : r2 < m * n := Finset.mem_range.mp (Finset.mem_filter.mp hr2).1
    have hme : r1 ≡ r2 [MOD m * n] :=
      (Nat.modEq_and_modEq_iff_modEq_mul h).mp ⟨h1, h2⟩
    exact Nat.ModEq.eq_of_lt_of_lt hme hlt1 hlt2
  · intro b hb
    obtain ⟨hb1lt, hb1dvd⟩ := Finset.mem_filter.mp (Finset.mem_product.mp hb).1
    obtain ⟨hb2lt, hb2dvd⟩ := Finset.mem_filter.mp (Finset.mem_product.mp hb).2
    have hn0 : n ≠ 0 := by omega
    have hm0 : m ≠ 0 := by omega
    set k := (Nat.chineseRemainder h.symm b.2 b.1).1 with hk
    have hk_lt : k < n * m := Nat.chineseRemainder_lt_mul h.symm b.2 b.1 hn0 hm0
    have hk_m : k ≡ b.1 [MOD m] := (Nat.chineseRemainder h.symm b.2 b.1).2.2
    have hk_n : k ≡ b.2 [MOD n] := (Nat.chineseRemainder h.symm b.2 b.1).2.1
    have hk_m_dvd : m ∣ polynomial d k :=
      (dvd_polynomial_of_modEq d m hk_m).mpr hb1dvd
    have hk_n_dvd : n ∣ polynomial d k :=
      (dvd_polynomial_of_modEq d n hk_n).mpr hb2dvd
    refine ⟨k, ?_, ?_⟩
    · rw [Finset.mem_filter, Finset.mem_range]
      exact ⟨by rwa [Nat.mul_comm], Nat.Coprime.mul_dvd_of_dvd_of_dvd h hk_m_dvd hk_n_dvd⟩
    · exact Prod.ext (by rw [show k % m = b.1 % m from hk_m, Nat.mod_eq_of_lt (Finset.mem_range.mp hb1lt)])
        (by rw [show k % n = b.2 % n from hk_n, Nat.mod_eq_of_lt (Finset.mem_range.mp hb2lt)])

#print axioms rho_mul
#print axioms dvd_polynomial_of_modEq

end A343099.Reindex
