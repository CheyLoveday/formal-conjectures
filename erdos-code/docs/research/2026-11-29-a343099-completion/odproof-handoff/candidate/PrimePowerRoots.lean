import QuadraticRootLift

namespace A343099.RootDensity

/-- Iterating the digit lift preserves the original root modulo p. -/
theorem lift_root_to_prime_power {p : ℕ} (hp : p.Prime) (c r : ℤ)
    (hroot : (p : ℤ) ∣ r ^ 2 + r + c)
    (hsimple : ¬(p : ℤ) ∣ 2 * r + 1) (k : ℕ) (hk : 0 < k) :
    ∃ s : ℤ, (p : ℤ) ∣ s - r ∧ (p : ℤ) ^ k ∣ s ^ 2 + s + c := by
  induction k with
  | zero => omega
  | succ k ih =>
    by_cases hzero : k = 0
    · subst k
      exact ⟨r, by simp, by simpa using hroot⟩
    have hk' : 0 < k := Nat.pos_of_ne_zero hzero
    obtain ⟨s, hsr, hs⟩ := ih hk'
    have hsimple_s : ¬(p : ℤ) ∣ 2 * s + 1 := by
      intro h
      apply hsimple
      rw [show 2 * r + 1 = (2 * s + 1) - 2 * (s - r) by ring]
      exact dvd_sub h (dvd_mul_of_dvd_right hsr 2)
    obtain ⟨digit, _, hdigit⟩ := lift_simple_root hp hk' c s hs hsimple_s
    refine ⟨s + (p : ℤ) ^ k * (digit : ℤ), ?_, hdigit⟩
    rw [show s + (p : ℤ) ^ k * (digit : ℤ) - r =
      (s - r) + (p : ℤ) ^ k * (digit : ℤ) by ring]
    exact dvd_add hsr (dvd_mul_of_dvd_left (dvd_pow_self (p : ℤ) hzero) _)

/-- Two simple roots with different residues modulo p stay different through
every positive prime power. -/
theorem lift_distinct_roots {p : ℕ} (hp : p.Prime) (c r t : ℤ) (k : ℕ)
    (hk : 0 < k) (hr : (p : ℤ) ∣ r ^ 2 + r + c)
    (ht : (p : ℤ) ∣ t ^ 2 + t + c)
    (hsimple_r : ¬(p : ℤ) ∣ 2 * r + 1) (hsimple_t : ¬(p : ℤ) ∣ 2 * t + 1)
    (hdistinct : ¬(p : ℤ) ∣ r - t) :
    ∃ s u : ℤ, (p : ℤ) ^ k ∣ s ^ 2 + s + c ∧ (p : ℤ) ^ k ∣ u ^ 2 + u + c ∧
      ¬(p : ℤ) ^ k ∣ s - u := by
  obtain ⟨s, hsr, hs⟩ := lift_root_to_prime_power hp c r hr hsimple_r k hk
  obtain ⟨u, hut, hu⟩ := lift_root_to_prime_power hp c t ht hsimple_t k hk
  refine ⟨s, u, hs, hu, ?_⟩
  intro h
  apply hdistinct
  have hsu := (dvd_pow_self (p : ℤ) hk.ne').trans h
  rw [show r - t = (s - u) - (s - r) + (u - t) by ring]
  exact dvd_add (dvd_sub hsu hsr) hut

end A343099.RootDensity
