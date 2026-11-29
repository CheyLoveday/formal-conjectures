import A343099.Uniqueness

/-!
# Lifting modular roots of `-2` to primitive representations

Every root `r` of `-2` modulo `n` (`r ^ 2 + 2 = n * m`) produces a coprime
positive solution of `2 a ^ 2 + b ^ 2 = n`, for `n ≡ 3 (mod 8)`. The proof is
the classical Euclidean/`h(-8) = 1` argument: the form `(n, 2r, m)` has
discriminant `-8`, its reduction is the unique reduced form `(1,0,2)` of that
discriminant, and evaluating the inverse basis change yields `n = s² + 2t²`.
This is the pointwise surjectivity ingredient; cardinality transfer and the
separate bad-case reduced-form upper bound are not proved here.
-/

namespace A343099Red

/-- **Core step.**  A root `r` of `-2` modulo `n` produces a determinant-one
change of variables taking the form `(n, 2r, m)` (discriminant `-8`) to the
principal form `(1, 0, 2)` of discriminant `-8`, hence `n = s ^ 2 + 2 * t ^ 2`. -/
theorem root_form_reduces {n : ℕ} {r m : ℤ} (hn : 0 < n)
    (hr : r ^ 2 + 2 = (n : ℤ) * m) :
    ∃ M : Mat, M.det = 1 ∧ act M ((n : ℤ), 2 * r, m) = (1, 0, 2) ∧
      (n : ℤ) = M.s ^ 2 + 2 * M.r ^ 2 := by
  have hdisc : disc ((n : ℤ), 2 * r, m) = -8 := by
    simp only [disc]; nlinarith [hr]
  have hn' : (0 : ℤ) < (n : ℤ) := by exact_mod_cast hn
  have hpos : posDef ((n : ℤ), 2 * r, m) := by
    rw [posDef_iff]
    exact ⟨hn', by rw [hdisc]; norm_num⟩
  obtain ⟨M, hM, hbox, hb1, -, -, -, -⟩ :=
    exists_reduced_of_posDef (n := 8) (by norm_num) ((n : ℤ), 2 * r, m) hpos
      (by rw [hdisc]; norm_num)
  set G := act M ((n : ℤ), 2 * r, m) with hG
  have hdiscG : disc G = -8 := by
    rw [hG, disc_act, hM, one_pow, one_mul]; exact hdisc
  have hGpos : 0 < G.1 := by omega
  have h3 : 3 * G.1 ^ 2 ≤ 8 := by
    have := three_mul_sq_le_neg_disc G hbox hGpos
    rw [hdiscG] at this; linarith
  have ha1 : G.1 = 1 := by
    have h2 : G.1 ^ 2 ≤ 2 := by nlinarith
    nlinarith
  have hb_abs : |G.2.1| ≤ 1 := by
    have := hbox.1.1
    rwa [ha1] at this
  have hb0 : G.2.1 = 0 := by
    have hd : G.2.1 ^ 2 - 4 * G.1 * G.2.2 = -8 := hdiscG
    rw [ha1] at hd
    have hd' : G.2.1 ^ 2 = 4 * G.2.2 - 8 := by linarith
    rcases Int.abs_le_one_iff.mp hb_abs with h | h | h
    · exact h
    · rw [h] at hd'; norm_num at hd'; omega
    · rw [h] at hd'; norm_num at hd'; omega
  have hc : G.2.2 = 2 := by
    have hd : G.2.1 ^ 2 - 4 * G.1 * G.2.2 = -8 := hdiscG
    rw [ha1, hb0] at hd; linarith
  have hGform : G = (1, 0, 2) := by
    obtain ⟨a, b, c⟩ := G
    simp only at ha1 hb0 hc
    rw [ha1, hb0, hc]
  refine ⟨M, hM, hGform, ?_⟩
  have hqb := q_back ((n : ℤ), 2 * r, m) M hM 1 0
  rw [← hG, hGform] at hqb
  have hlhs : q ((n : ℤ), 2 * r, m) 1 0 = (n : ℤ) := by simp [q]
  have hrhs : q ((1 : ℤ), 0, 2) (M.s * 1 - M.q * 0) (-(M.r * 1) + M.p * 0)
      = M.s ^ 2 + 2 * M.r ^ 2 := by
    simp only [q]; ring
  rw [hlhs, hrhs] at hqb
  exact hqb

end A343099Red

namespace A343099Red

set_option maxHeartbeats 1000000 in
/-- **S2, pointwise form.**  Any root `r` of `-2` modulo `n` (`r ^ 2 + 2 = n * m`)
with `n ≡ 3 (mod 8)` produces a coprime pair of *positive* integers with
`2 a ^ 2 + b ^ 2 = n`.  This is the surjectivity half of
`nCount n = #{root classes of x ^ 2 = -2 mod n}` (the injectivity half is
`A343099.RootPair`); nothing about class numbers is used, only the reduction of
the discriminant `-8` form `(n, 2r, m)` to the principal form `(1, 0, 2)`. -/
theorem exists_coprime_solution {n : ℕ} {r m : ℤ} (hn8 : n % 8 = 3)
    (hr : r ^ 2 + 2 = (n : ℤ) * m) :
    ∃ a b : ℕ, 0 < a ∧ 0 < b ∧ a.Coprime b ∧ 2 * a ^ 2 + b ^ 2 = n := by
  have hn : 0 < n := by omega
  obtain ⟨M, hM, -, heq⟩ := root_form_reduces hn hr
  have hdet : M.p * M.s - M.q * M.r = 1 := by simpa [Mat.det] using hM
  have hd1 : ((Int.gcd M.s M.r : ℕ) : ℤ) ∣ M.s := Int.gcd_dvd_left M.s M.r
  have hd2 : ((Int.gcd M.s M.r : ℕ) : ℤ) ∣ M.r := Int.gcd_dvd_right M.s M.r
  have hd3 : ((Int.gcd M.s M.r : ℕ) : ℤ) ∣ (1 : ℤ) := by
    rw [← hdet]
    exact dvd_sub (hd1.mul_left M.p) (hd2.mul_left M.q)
  have hgcd : Int.gcd M.s M.r = 1 := by
    have h : Int.gcd M.s M.r ∣ 1 := by exact_mod_cast hd3
    have hle := Nat.le_of_dvd (by norm_num : 0 < 1) h
    have hpos : 0 < Int.gcd M.s M.r := Nat.pos_of_dvd_of_pos h (by norm_num)
    omega
  have hs0 : M.s ≠ 0 := by
    rintro h
    rw [h] at heq
    have h2 : (n : ℤ) = 2 * M.r ^ 2 := by linarith
    have h4 : (n : ℤ) % 2 = 0 := by rw [h2]; omega
    omega
  have hr0 : M.r ≠ 0 := by
    rintro h
    rw [h] at heq
    have hnn : n = M.s.natAbs ^ 2 := by
      have h2 : (n : ℤ) = M.s ^ 2 := by linarith
      have := congrArg Int.natAbs h2
      simpa [Int.natAbs_pow] using this
    have hnodd : n % 2 = 1 := by omega
    have hxodd : M.s.natAbs % 2 = 1 := by
      have hsq2 : (M.s.natAbs ^ 2) % 2 = 1 := by rw [← hnn]; exact hnodd
      rw [Nat.pow_mod] at hsq2
      rcases Nat.mod_two_eq_zero_or_one M.s.natAbs with h1 | h1
      · rw [h1] at hsq2; simp at hsq2
      · exact h1
    have hodd : Odd M.s.natAbs := Nat.odd_iff.mpr hxodd
    obtain ⟨k, hk⟩ := hodd
    rw [hnn, hk] at hn8
    rw [A343099.oddSquare_mod_eight k] at hn8
    omega
  refine ⟨M.r.natAbs, M.s.natAbs, Int.natAbs_pos.mpr hr0, Int.natAbs_pos.mpr hs0, ?_, ?_⟩
  · refine Nat.coprime_iff_gcd_eq_one.mpr ?_
    show Nat.gcd M.r.natAbs M.s.natAbs = 1
    rw [Nat.gcd_comm]
    have h : Int.gcd M.s M.r = Nat.gcd M.s.natAbs M.r.natAbs := rfl
    rw [← h]; exact hgcd
  · have hgoal : ((2 * M.r.natAbs ^ 2 + M.s.natAbs ^ 2 : ℕ) : ℤ) = (n : ℤ) := by
      have h1 : ((M.s.natAbs * M.s.natAbs : ℕ) : ℤ) = (M.s : ℤ) * M.s := Int.natAbs_mul_self
      have h2 : ((M.r.natAbs * M.r.natAbs : ℕ) : ℤ) = (M.r : ℤ) * M.r := Int.natAbs_mul_self
      have h3 : ((2 * M.r.natAbs ^ 2 + M.s.natAbs ^ 2 : ℕ) : ℤ)
          = 2 * ((M.r.natAbs * M.r.natAbs : ℕ) : ℤ)
            + ((M.s.natAbs * M.s.natAbs : ℕ) : ℤ) := by
        push_cast
        ring
      rw [h3, h1, h2]
      linarith [heq]
    exact_mod_cast hgoal

end A343099Red
