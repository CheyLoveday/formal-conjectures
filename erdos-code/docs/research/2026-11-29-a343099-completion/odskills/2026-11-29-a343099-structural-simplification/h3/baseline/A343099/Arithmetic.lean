import A343099.IssueReduction
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

namespace A343099

open OMA.S_oeis_a343099

/-- Multiplication by a positive odd square transports an ordered representation. -/
theorem representable_mul_odd_square {n f : ℕ} (hodd : f % 2 = 1)
    (h : IsSumThreeDistinctOddSquares n) :
    IsSumThreeDistinctOddSquares (n * f ^ 2) := by
  obtain ⟨a, b, c, hab, hbc, hn⟩ := h
  let t := f / 2
  have ht : f = 2 * t + 1 := by
    dsimp [t]
    omega
  have hf : 0 < f := by omega
  have scaled (i : ℕ) : 2 * (i * f + t) + 1 = f * (2 * i + 1) := by
    calc
      _ = f * (2 * i) + (2 * t + 1) := by ring
      _ = _ := by rw [← ht]; ring
  refine ⟨a * f + t, b * f + t, c * f + t, ?_, ?_, ?_⟩
  · exact Nat.add_lt_add_right (Nat.mul_lt_mul_of_pos_right hab hf) t
  · exact Nat.add_lt_add_right (Nat.mul_lt_mul_of_pos_right hbc hf) t
  · simp only [scaled]
    rw [hn]
    ring

private theorem odd_of_mod_eight {n : ℕ} (h : n % 8 = 3) : n % 2 = 1 := by
  calc
    n % 2 = n % 8 % 2 := (Nat.mod_mod_of_dvd n (by decide : 2 ∣ 8)).symm
    _ = 1 := by rw [h]

private theorem odd_square_mod_eight {f : ℕ} (hf : f % 2 = 1) :
    f ^ 2 % 8 = 1 := by
  have hparity : f % 8 % 2 = 1 := by
    rw [Nat.mod_mod_of_dvd f (by decide : 2 ∣ 8)]
    exact hf
  have hlt : f % 8 < 8 := Nat.mod_lt f (by decide)
  have hcases : f % 8 = 1 ∨ f % 8 = 3 ∨ f % 8 = 5 ∨ f % 8 = 7 := by omega
  rw [Nat.pow_mod]
  rcases hcases with h | h | h | h <;> rw [h] <;> decide

/-- A bad number descends to its squarefree part with an odd square multiplier. -/
theorem bad_squarefree_core {n : ℕ} (h : Bad n) :
    ∃ d f : ℕ, n = d * f ^ 2 ∧ Squarefree d ∧ f % 2 = 1 ∧ Bad d := by
  obtain ⟨hmod, hno⟩ := h
  obtain ⟨d, f, _, _, hprod, hd⟩ :=
    Nat.sq_mul_squarefree_of_pos (show 0 < n by omega)
  have hodd : f % 2 = 1 := by
    have hmod2 : (f ^ 2 * d) % 2 = 1 := by
      rw [hprod]
      exact odd_of_mod_eight hmod
    by_contra h
    have hfzero : f % 2 = 0 := by omega
    rw [Nat.mul_mod, Nat.pow_mod, hfzero] at hmod2
    simp at hmod2
  have hmod_d : d % 8 = 3 := by
    calc
      d % 8 = (f ^ 2 * d) % 8 := by
        rw [Nat.mul_mod, odd_square_mod_eight hodd, Nat.one_mul, Nat.mod_mod]
      _ = 3 := by rw [hprod]; exact hmod
  have hn : n = d * f ^ 2 := by simpa only [Nat.mul_comm] using hprod.symm
  refine ⟨d, f, hn, hd, hodd, hmod_d, ?_⟩
  intro hdrep
  apply hno
  rw [hn]
  exact representable_mul_odd_square hodd hdrep

/-- q stays split after multiplication by a square prime to q. -/
theorem split_mul_square {n f q : ℕ} (hq : q.Prime) (hf : ¬ q ∣ f) (h : Split n q) :
    Split (n * f ^ 2) q := by
  obtain ⟨r, hqr, hdiv⟩ := h
  refine ⟨r * f, fun hrf => (hq.dvd_mul.mp hrf).elim hqr hf, ?_⟩
  obtain ⟨k, hk⟩ := hdiv
  refine ⟨k * f ^ 2, ?_⟩
  calc
    (r * f) ^ 2 + n * f ^ 2 = (r ^ 2 + n) * f ^ 2 := by ring
    _ = q * (k * f ^ 2) := by rw [hk]; ring

private def splitWitness : ℕ → ℕ × ℕ
  | 3 => (7, 2)
  | 11 => (5, 2)
  | 19 => (5, 1)
  | 43 => (13, 3)
  | 51 => (5, 2)
  | 67 => (23, 5)
  | 123 => (29, 14)
  | 163 => (47, 5)
  | 187 => (7, 3)
  | 267 => (23, 3)
  | 627 => (13, 6)
  | _ => (0, 0)

private theorem split_witness_spec :
    ∀ d ∈ squarefreeCores,
      let q := (splitWitness d).1
      let r := (splitWitness d).2
      q.Prime ∧ q % 2 = 1 ∧ (q % 8 = 5 ∨ q % 8 = 7) ∧
        ¬ q ∣ r ∧ q ∣ r ^ 2 + d ∧ 4 * q ^ 2 < d * 81 := by decide +kernel

private def representedNineCores : Finset ℕ := {43, 67, 123, 163}

private theorem nine_cases :
    ∀ d ∈ squarefreeCores,
      d * 9 ∈ exceptions ∨ 4 * (splitWitness d).1 ^ 2 < d * 9 ∨
        d ∈ representedNineCores := by decide +kernel

private theorem nine_represented {d : ℕ} (hd : d ∈ representedNineCores) :
    IsSumThreeDistinctOddSquares (d * 9) := by
  simp only [representedNineCores, Finset.mem_insert, Finset.mem_singleton] at hd
  rcases hd with rfl | rfl | rfl | rfl
  · exact ⟨0, 2, 9, by decide, by decide, by decide⟩
  · exact ⟨2, 3, 11, by decide, by decide, by decide⟩
  · exact ⟨2, 5, 15, by decide, by decide, by decide⟩
  · exact ⟨0, 12, 14, by decide, by decide, by decide⟩

private theorem cores_are_exceptions :
    ∀ d ∈ squarefreeCores, d ∈ exceptions := by decide +kernel

/-- Each split witness bounds the whole square multiplier of a bad number. -/
theorem square_multiplier_exception {d f : ℕ} (hd : d ∈ squarefreeCores)
    (hf : f % 2 = 1) (hb : Bad (d * f ^ 2))
    (hsupport : PrimeSupport (d * f ^ 2)) (hno : NoSmallSplit (d * f ^ 2)) :
    d * f ^ 2 ∈ exceptions := by
  let q := (splitWitness d).1
  let r := (splitWitness d).2
  have hrow := split_witness_spec d hd
  change q.Prime ∧ q % 2 = 1 ∧ (q % 8 = 5 ∨ q % 8 = 7) ∧
    ¬ q ∣ r ∧ q ∣ r ^ 2 + d ∧ 4 * q ^ 2 < d * 81 at hrow
  obtain ⟨hq, hqodd, hqres, hqr, hqdiv, hbound⟩ := hrow
  have hfdvd : f ∣ d * f ^ 2 := ⟨d * f, by ring⟩
  have hqf : ¬ q ∣ f := by
    intro h
    have hres := hsupport q hq (dvd_trans h hfdvd)
    omega
  have hsplit : Split (d * f ^ 2) q := split_mul_square hq hqf ⟨r, hqr, hqdiv⟩
  have hfsmall : f < 9 := by
    by_contra h
    have hp : 81 ≤ f ^ 2 := Nat.pow_le_pow_left (show 9 ≤ f by omega) 2
    exact hno q hq hqodd (lt_of_lt_of_le hbound (Nat.mul_le_mul_left d hp)) hsplit
  have hcases : f = 1 ∨ f = 3 ∨ f = 5 ∨ f = 7 := by omega
  rcases hcases with rfl | rfl | rfl | rfl
  · simpa using cores_are_exceptions d hd
  · have heq : d * (3 : ℕ) ^ 2 = d * 9 := by norm_num
    rw [heq] at hb hno hsplit ⊢
    rcases nine_cases d hd with he | hs | hr
    · exact he
    · exact False.elim (hno q hq hqodd hs hsplit)
    · exact False.elim (hb.2 (nine_represented hr))
  · have hres := hsupport 5 Nat.prime_five hfdvd
    omega
  · have hres := hsupport 7 Nat.prime_seven hfdvd
    omega

private theorem odd_factors {x y : ℕ} (h : (x * y) % 2 = 1) :
    x % 2 = 1 ∧ y % 2 = 1 := by
  have hx : x % 2 = 1 := by
    by_contra hne
    have hz : x % 2 = 0 := by omega
    have hmod := h
    rw [Nat.mul_mod, hz, Nat.zero_mul] at hmod
    omega
  have hy : y % 2 = 1 := by
    by_contra hne
    have hz : y % 2 = 0 := by omega
    have hmod := h
    rw [Nat.mul_mod, hz, Nat.mul_zero] at hmod
    omega
  exact ⟨hx, hy⟩

/-- Badness descends along any intermediate divisor of the multiplier. -/
theorem bad_intermediate {d f m : ℕ} (hd : d % 8 = 3) (hf : f % 2 = 1)
    (hbad : Bad (d * f ^ 2)) (hm : m ∣ f) : Bad (d * m ^ 2) := by
  obtain ⟨k, hk⟩ := hm
  have hodd_prod : (m * k) % 2 = 1 := by simpa only [hk] using hf
  obtain ⟨hmod_m, hmod_k⟩ := odd_factors hodd_prod
  have hmod : (d * m ^ 2) % 8 = 3 := by
    rw [Nat.mul_mod, hd, odd_square_mod_eight hmod_m] <;> decide
  refine ⟨hmod, ?_⟩
  intro hrep
  have hprod : d * f ^ 2 = d * m ^ 2 * k ^ 2 := by rw [hk]; ring
  apply hbad.2
  rw [hprod]
  exact representable_mul_odd_square hmod_k hrep

/-- The structural proof only needs to supply the two local obstructions. -/
theorem h1_from_local_obstructions :
    (∀ n : ℕ, Bad n → PrimeSupport n) →
    (∀ n : ℕ, Bad n → NoSmallSplit n) → OMA.R_oeis_a343099_R1.H1 := by
  intro support split n hmod hrep
  have hn : Bad n := ⟨hmod, hrep⟩
  refine ⟨⟨support n hn, ?_⟩, ?_⟩
  · intro q hq hodd hsize r hr hrq hroot
    apply split n hn q hq hodd hsize
    refine ⟨r, ?_, Nat.dvd_of_mod_eq_zero hroot⟩
    rw [Nat.dvd_iff_mod_eq_zero, Nat.mod_eq_of_lt hrq]
    exact Nat.ne_of_gt hr
  · obtain ⟨d, f, hprod, hsf, hodd, hdb⟩ := bad_squarefree_core hn
    have hbad : Bad (d * f ^ 2) := by simpa only [hprod] using hn
    exact ⟨d, f, hsf, hprod, by omega, hdb.1, hdb.2,
      fun _ hm => bad_intermediate hdb.1 hodd hbad hm⟩

private theorem no_small_split_from_residue {n : ℕ}
    (h : ∀ q : ℕ, q.Prime → q % 2 = 1 → 4 * q ^ 2 < n →
      ∀ r : ℕ, 0 < r → r < q → (r ^ 2 + n) % q ≠ 0) : NoSmallSplit n := by
  intro q hq hqodd hbound hsplit
  obtain ⟨r, hr, hdvd⟩ := hsplit
  have hrpos : 0 < r % q := by
    rw [Nat.dvd_iff_mod_eq_zero] at hr
    omega
  have hroot : ((r % q) ^ 2 + n) % q = 0 := by
    calc
      ((r % q) ^ 2 + n) % q = (((r % q) ^ 2) % q + n % q) % q := Nat.add_mod _ _ _
      _ = ((r ^ 2) % q + n % q) % q := by rw [← Nat.pow_mod r 2 q]
      _ = (r ^ 2 + n) % q := (Nat.add_mod _ _ _).symm
      _ = 0 := Nat.mod_eq_zero_of_dvd hdvd
  exact h q hq hqodd hbound (r % q) hrpos (Nat.mod_lt r hq.pos) hroot

/-- Discharge the exact H4 from issue 339 by using the obstruction at m = f. -/
theorem h4 : OMA.R_oeis_a343099_R1.H4 := by
  intro d f hd _ hsub
  obtain ⟨hbad, hsupport, hres⟩ := hsub f (dvd_refl f)
  have hbad' : Bad (d * f ^ 2) := hbad
  have hmod : (d * (f * f)) % 2 = 1 := by
    rw [← pow_two]
    exact odd_of_mod_eight hbad'.1
  have hodd : f % 2 = 1 := (odd_factors (odd_factors hmod).2).1
  exact square_multiplier_exception hd hodd hbad' hsupport
    (no_small_split_from_residue hres)

/-- The registered conclusion with the elementary discharge steps applied. -/
theorem main_with_remaining_inputs :
    (∀ n : ℕ, Bad n → PrimeSupport n) →
    (∀ n : ℕ, Bad n → NoSmallSplit n) →
    OMA.R_oeis_a343099_R1.H2 → OMA.R_oeis_a343099_R1.H3 →
    ∀ n : ℕ, n % 8 = 3 →
      ((∃ a b c : ℕ, a < b ∧ b < c ∧
          n = (2 * a + 1) ^ 2 + (2 * b + 1) ^ 2 + (2 * c + 1) ^ 2) ↔
        n ∉ ({3, 11, 19, 27, 43, 51, 67, 99, 123, 163, 187, 267, 627} : Finset ℕ)) := by
  intro support split cutoff sieve
  exact OMA.R_oeis_a343099_R1.main (h1_from_local_obstructions support split) cutoff sieve h4

end A343099
