import A343099.Closure

/-!
# Ordinary-kernel finite obstruction sieve

The executable predicates in this file are accompanied by reflection lemmas.
No result of an external enumeration is accepted as a proof: the final list
identity has to be checked by `decide`.
-/

namespace A343099

/-- The bounded form used by the decidable sieve. -/
def BoundedRootNegMod (n q : ℕ) : Prop :=
  ∃ r : ℕ, 0 < r ∧ r < q ∧ q ∣ r ^ 2 + n

lemma boundedRootNegMod_iff {n q : ℕ} (hq : 0 < q) :
    BoundedRootNegMod n q ↔ NonzeroRootNegMod n q := by
  constructor
  · rintro ⟨r, hr, hrq, hroot⟩
    exact ⟨r, hr, fun hqr ↦ (Nat.not_dvd_of_pos_of_lt hr hrq) hqr, hroot⟩
  · rintro ⟨r, hr, hqr, hroot⟩
    refine ⟨r % q, ?_, Nat.mod_lt _ hq, ?_⟩
    · have hz : r % q ≠ 0 := fun hz ↦ hqr (Nat.dvd_of_mod_eq_zero hz)
      omega
    · have hm : r % q ≡ r [MOD q] := Nat.mod_modEq r q
      have hp := hm.pow 2 |>.add_right n
      exact Nat.modEq_zero_iff_dvd.mp (hp.trans (Nat.modEq_zero_iff_dvd.mpr hroot))

/-- Direct root enumeration modulo `q`. -/
def boundedRootNegModBool (n q : ℕ) : Bool :=
  (List.range q).any fun r ↦ decide (0 < r ∧ q ∣ r ^ 2 + n)

lemma boundedRootNegModBool_eq_true {n q : ℕ} :
    boundedRootNegModBool n q = true ↔ BoundedRootNegMod n q := by
  simp only [boundedRootNegModBool, List.any_eq_true, decide_eq_true_eq, List.mem_range]
  constructor
  · rintro ⟨r, hrq, hr, hroot⟩
    exact ⟨r, hr, hrq, hroot⟩
  · rintro ⟨r, hr, hrq, hroot⟩
    exact ⟨r, hrq, hr, hroot⟩

/-- Primes used in the finite computation. -/
def sievePrimes : List ℕ :=
  [3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37, 41, 43, 47, 53, 59, 61, 67,
    71, 73, 79, 83, 89, 97]

lemma mem_sievePrimes_prime {q : ℕ} (hq : q ∈ sievePrimes) : q.Prime := by
  simp [sievePrimes] at hq
  rcases hq with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl |
    rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  all_goals decide

lemma mem_sievePrimes_odd {q : ℕ} (hq : q ∈ sievePrimes) : q % 2 = 1 := by
  simp [sievePrimes] at hq
  rcases hq with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl |
    rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  all_goals decide

/-- `true` means that no small split prime eliminates `n`. -/
def necessarySieveBool (n : ℕ) : Bool :=
  sievePrimes.all fun q ↦ !(decide (4 * q ^ 2 < n) && boundedRootNegModBool n q)

lemma necessarySieveBool_eq_true {n : ℕ} : necessarySieveBool n = true ↔
    ∀ q ∈ sievePrimes, ¬ (4 * q ^ 2 < n ∧ BoundedRootNegMod n q) := by
  constructor
  · intro h q hq ⟨hlarge, hroot⟩
    have hall := List.all_eq_true.mp h q hq
    simp [hlarge, boundedRootNegModBool_eq_true.mpr hroot] at hall
  · intro h
    apply List.all_eq_true.mpr
    intro q hq
    by_cases hl : 4 * q ^ 2 < n
    · have hnr : ¬ BoundedRootNegMod n q := fun hr ↦ h q hq ⟨hl, hr⟩
      have hb : boundedRootNegModBool n q = false := by
        apply Bool.eq_false_iff.mpr
        exact fun ht ↦ hnr (boundedRootNegModBool_eq_true.mp ht)
      simp [hl, hb]
    · simp [hl]

/-- Indices `k` for which `n = 8k+3` survives all necessary-condition tests. -/
def sieveSurvivorIndices (bound : ℕ) : List ℕ :=
  (List.range bound).filter fun k ↦ necessarySieveBool (8 * k + 3)

/-- The exact 39-integer census, encoded as indices `(n-3)/8`. -/
def sieve39 : List ℕ :=
  [0, 1, 2, 3, 4, 5, 6, 8, 9, 11, 12, 14, 15, 18, 20, 23, 24, 29, 33, 39, 48, 50, 53, 54, 60, 69, 74, 75, 78, 89, 99, 144, 179, 183, 249, 363, 375, 414, 509]

/-- The same certificate as natural numbers. -/
def sieve39n : List ℕ := sieve39.map (8 * · + 3)

lemma sieve39n_eq : sieve39n =
    [3, 11, 19, 27, 35, 43, 51, 67, 75, 91, 99, 115, 123, 147, 163, 187, 195, 235,
      267, 315, 387, 403, 427, 435, 483, 555, 595, 603, 627, 715, 795, 1155, 1435,
      1467, 1995, 2907, 3003, 3315, 4075] := by decide

end A343099
