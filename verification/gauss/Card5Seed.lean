/-
A343099 · swarm smx2js8ff · member m8 · direction d4 (attack card 5).

The repeated-coordinate ("seed") decomposition of a bad `n ≡ 3 (mod 8)` is a
*consequence* of badness, for every bad `n`, not only for squarefree `n`.

The banked lemma `A343099.PrimeTransport.repeated_seed` (source:
`PrimeTransportSeed.lean`, replayed in `verification/transport/`) proves

  Squarefree d -> Bad d -> ∃ a b, a % 2 = 1 ∧ b % 2 = 1 ∧ a.Coprime b ∧
                                 d = 2 * a ^ 2 + b ^ 2.

The squarefree hypothesis is used there only to obtain `a.Coprime b`; the seed
equation itself needs nothing beyond `Bad`.  Below, the same Legendre +
`not_pairwise_distinct_squares_of_bad` argument is run without it, giving the
general statement.  Together with
`Card5Obstruction.seed_data_is_badness_blind` (seed data satisfied at both the
bad `11` and the non-bad `59`) this shows the seed carries no information that
could produce representation lower bounds: it is implied by badness and it is
compatible with its negation.

Legendre input: `LegendreThreeSquares.lean`, Apache-2.0, Git blob
3b95b082cbac580906725254b5d6bb800a6d1109 at commit
ccba1781ee74fa51208fa0d3e0b99e8f82dffd6f (local copy sha256
27b34f2b377da6ce360f3becfd01fe3195bec7f9975861777510e770f29e2917),
independently replayed in `research/a343099/PROOF_MAP.md` section 2.
-/
import LegendreThreeSquares
import A343099.ThreeSquares

namespace A343099.Card5

open A343099

/-- Squares of two naturals that agree as integer squares are equal. -/
lemma nat_eq_of_sq_eq_sq {a b : ℕ} (h : (a : ℤ) ^ 2 = (b : ℤ) ^ 2) : a = b := by
  have h' : (a : ℤ) = (b : ℤ) ∨ (a : ℤ) = -(b : ℤ) := sq_eq_sq_iff_eq_or_eq_neg.mp h
  rcases h' with h' | h'
  · exact_mod_cast h'
  · have hb0 : (b : ℤ) = 0 := by
      have hsum : (a : ℤ) + (b : ℤ) = 0 := by rw [h']; ring
      have ha : (0 : ℤ) ≤ (a : ℤ) := by exact_mod_cast Nat.zero_le a
      have hb : (0 : ℤ) ≤ (b : ℤ) := by exact_mod_cast Nat.zero_le b
      omega
    have hb : b = 0 := by exact_mod_cast hb0
    have ha0 : (a : ℤ) = 0 := by rw [h', hb0]; ring
    have ha : a = 0 := by exact_mod_cast ha0
    rw [ha, hb]

/-- **Seed decomposition for every bad integer.**  A bad `n` (in particular
`n % 8 = 3`) is of the shape `2 a ^ 2 + b ^ 2` with `a, b > 0`.  This is
`PrimeTransport.repeated_seed` with the squarefree hypothesis removed. -/
theorem bad_seed {n : ℕ} (hb : Bad n) :
    ∃ a b : ℕ, 0 < a ∧ 0 < b ∧ 2 * a ^ 2 + b ^ 2 = n := by
  obtain ⟨x, y, z, hsum⟩ := (ThreeSquares.sum_three_squares_nat_iff n).2 (by
    rintro ⟨a, b, rfl⟩
    cases a with
    | zero =>
      have hmod := hb.1
      simp at hmod
    | succ a =>
      have hfour : 4 ∣ 4 ^ (a + 1) * (8 * b + 7) :=
        dvd_mul_of_dvd_left (dvd_pow_self 4 (by omega)) _
      obtain ⟨k, hk⟩ := hfour
      have hmod := hb.1
      omega)
  have hZ : (x : ℤ) ^ 2 + (y : ℤ) ^ 2 + (z : ℤ) ^ 2 = (n : ℤ) := by
    have h : ((x ^ 2 + y ^ 2 + z ^ 2 : ℕ) : ℤ) = (n : ℤ) := by rw [hsum]
    push_cast at h ⊢
    linarith
  have hnd := not_pairwise_distinct_squares_of_bad hb
    (p := ((x : ℤ), (y : ℤ), (z : ℤ))) hZ
  obtain ⟨hxo, hyo, hzo⟩ := odd_natAbs_of_three_mod_eight hb.1 hZ
  have hxodd : Odd x := by simpa using hxo
  have hyodd : Odd y := by simpa using hyo
  have hzodd : Odd z := by simpa using hzo
  have hxpos : 0 < x := by obtain ⟨k, hk⟩ := hxodd; omega
  have hypos : 0 < y := by obtain ⟨k, hk⟩ := hyodd; omega
  have hzpos : 0 < z := by obtain ⟨k, hk⟩ := hzodd; omega
  by_cases hxy : (x : ℤ) ^ 2 = (y : ℤ) ^ 2
  · have h : x = y := nat_eq_of_sq_eq_sq hxy
    refine ⟨x, z, hxpos, hzpos, ?_⟩
    rw [← h] at hsum
    omega
  by_cases hxz : (x : ℤ) ^ 2 = (z : ℤ) ^ 2
  · have h : x = z := nat_eq_of_sq_eq_sq hxz
    refine ⟨x, y, hxpos, hypos, ?_⟩
    rw [← h] at hsum
    omega
  by_cases hyz : (y : ℤ) ^ 2 = (z : ℤ) ^ 2
  · have h : y = z := nat_eq_of_sq_eq_sq hyz
    refine ⟨y, x, hypos, hxpos, ?_⟩
    rw [← h] at hsum
    omega
  exact absurd ⟨hxy, hyz, hxz⟩ hnd

/-- The bad `11` seed, obtained from `bad_seed` rather than by hand. -/
theorem eleven_from_bad_seed : ∃ a b : ℕ, 0 < a ∧ 0 < b ∧ 2 * a ^ 2 + b ^ 2 = 11 := by
  have hb : Bad 11 := ⟨by decide, by
    rintro ⟨a, b, c, hab, hbc, hsum⟩
    have hc : 2 ≤ c := by omega
    have h5 : 5 ≤ 2 * c + 1 := by omega
    have hsq : 25 ≤ (2 * c + 1) ^ 2 := by nlinarith
    have ha1 : 1 ≤ (2 * a + 1) ^ 2 := by nlinarith
    have hb1 : 1 ≤ (2 * b + 1) ^ 2 := by nlinarith
    nlinarith⟩
  exact bad_seed hb

#print axioms A343099.Card5.nat_eq_of_sq_eq_sq
#print axioms A343099.Card5.bad_seed
#print axioms A343099.Card5.eleven_from_bad_seed

end A343099.Card5
