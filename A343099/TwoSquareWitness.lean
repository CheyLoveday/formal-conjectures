import Mathlib

/-!
# A343099: two-square reduction of the interior-witness conclusion

The target `A343099.BadUpper.InteriorRepWitness` asks: for `n % 8 = 3` and every
strictly reduced primitive form `(A,B,C)` of discriminant `-n` (so
`4*A*C = B^2 + n`, `|B| < A < C`), there are distinct positive odd `x < y < z`
with `x^2 + y^2 + z^2 = n`.  The conclusion never mentions `(A,B,C)`.

Everything below is unconditional, with no `sorry`, no extra axiom and no
`native_decide`:

* `three_sq_of_two_sq` — the algebraic mechanism behind *any* construction of the
  witness: an odd `X` plus a two-square decomposition `s^2 + t^2 = (n-X^2)/2`
  gives `n = X^2 + (s+t)^2 + (s-t)^2`.
* `odd_add_of_three_mod_eight` — for `n % 8 = 3` the parity obligation is free:
  `s+t` and `s-t` are automatically odd.
* `witnessExists_iff_twoSqData` — soundness plus completeness: the witness
  exists **iff** such two-square data exists, so the reduction is an
  equivalence, not a weakening.
* `not_two_sq_77`, `not_two_sq_57` — kernel-checked obstructions: the two most
  natural choices of `X` are impossible in general.  For `n = 155` and the
  interior form `(A,B,C) = (3,1,13)` the choice `X = |B|` needs
  `77 = 2*A*C - B^2` to be a two-square sum, and for `n = 139` and `(5,1,7)` the
  choice `X = A` needs `57 = (n - A^2)/2`.  Neither is a sum of two squares.
-/

namespace A343099TwoSquare

/-! ## §1 The identity -/

/-- `X^2 + (s+t)^2 + (s-t)^2 = X^2 + 2s^2 + 2t^2`. -/
theorem sq_add_sq_split (X s t : ℤ) :
    X ^ 2 + (s + t) ^ 2 + (s - t) ^ 2 = X ^ 2 + 2 * s ^ 2 + 2 * t ^ 2 := by
  ring

/-- Splitting a two-square decomposition of `(n - X^2)/2` into three squares. -/
theorem three_sq_of_two_sq {n X s t : ℕ} (hts : t ≤ s)
    (h : X ^ 2 + 2 * s ^ 2 + 2 * t ^ 2 = n) :
    X ^ 2 + (s + t) ^ 2 + (s - t) ^ 2 = n := by
  have hcast : (X : ℤ) ^ 2 + 2 * (s : ℤ) ^ 2 + 2 * (t : ℤ) ^ 2 = (n : ℤ) := by
    exact_mod_cast h
  have hkey : (X : ℤ) ^ 2 + ((s : ℤ) + (t : ℤ)) ^ 2 + ((s : ℤ) - (t : ℤ)) ^ 2
      = (n : ℤ) := by
    rw [sq_add_sq_split]; exact hcast
  have hsub : ((s - t : ℕ) : ℤ) = (s : ℤ) - (t : ℤ) := by
    push_cast [hts]; ring
  have hfin : ((X ^ 2 + (s + t) ^ 2 + (s - t) ^ 2 : ℕ) : ℤ) = (n : ℤ) := by
    push_cast
    rw [hsub]
    exact hkey
  exact_mod_cast hfin

/-- The same splitting for `X = 0`, used in the converse. -/
theorem two_sq_split {s t : ℕ} (hts : t ≤ s) :
    2 * s ^ 2 + 2 * t ^ 2 = (s + t) ^ 2 + (s - t) ^ 2 := by
  have h := three_sq_of_two_sq (X := 0) (n := 2 * s ^ 2 + 2 * t ^ 2) hts (by ring)
  simpa using h.symm

/-! ## §2 Parity is automatic -/

theorem sq_mod_two (a : ℕ) : a ^ 2 % 2 = a % 2 := by
  rw [Nat.pow_mod]
  have h : a % 2 = 0 ∨ a % 2 = 1 := by omega
  rcases h with h | h <;> rw [h] <;> norm_num

theorem odd_sq_mod_four {X : ℕ} (hX : Odd X) : X ^ 2 % 4 = 1 := by
  obtain ⟨k, rfl⟩ := hX
  have h : (2 * k + 1) ^ 2 = 4 * (k * k + k) + 1 := by ring
  rw [h]; omega

/-- **The parity obligation of the witness is free** for `n % 8 = 3`. -/
theorem odd_add_of_three_mod_eight {n X s t : ℕ} (hn : n % 8 = 3) (hX : Odd X)
    (hts : t ≤ s) (h : X ^ 2 + 2 * s ^ 2 + 2 * t ^ 2 = n) :
    Odd (s + t) ∧ Odd (s - t) := by
  have hX4 : X ^ 2 % 4 = 1 := odd_sq_mod_four hX
  have hn4 : n % 4 = 3 := by omega
  obtain ⟨m, hm⟩ : ∃ m, X ^ 2 = 4 * m + 1 := ⟨X ^ 2 / 4, by omega⟩
  obtain ⟨j, hj⟩ : ∃ j, n = 4 * j + 3 := ⟨n / 4, by omega⟩
  have h2 : (s ^ 2 + t ^ 2) % 2 = 1 := by omega
  have hs : s ^ 2 % 2 = s % 2 := sq_mod_two s
  have ht : t ^ 2 % 2 = t % 2 := sq_mod_two t
  have hadd : (s + t) % 2 = 1 := by rw [Nat.add_mod]; omega
  have hsub : (s - t) % 2 = 1 := by omega
  exact ⟨Nat.odd_iff.mpr hadd, Nat.odd_iff.mpr hsub⟩

/-! ## §3 Two-square data implies the witness -/

/-- **Soundness.**  Odd `X > 0`, `0 < t < s`, `X^2 + 2s^2 + 2t^2 = n`, and `X`
different from `s-t` and `s+t` give three distinct positive odd squares of sum
`n`, sorted increasingly: exactly the conclusion asked for by
`InteriorRepWitness`. -/
theorem exists_witness_of_two_sq {n X s t : ℕ} (hn : n % 8 = 3) (hXpos : 0 < X)
    (hX : Odd X) (ht : 0 < t) (hts : t < s) (hne1 : X ≠ s - t) (hne2 : X ≠ s + t)
    (h : X ^ 2 + 2 * s ^ 2 + 2 * t ^ 2 = n) :
    ∃ x y z : ℕ, 0 < x ∧ x < y ∧ y < z ∧ Odd x ∧ Odd y ∧ Odd z ∧
      x ^ 2 + y ^ 2 + z ^ 2 = n := by
  obtain ⟨ho1, ho2⟩ := odd_add_of_three_mod_eight hn hX (le_of_lt hts) h
  have hsum : X ^ 2 + (s + t) ^ 2 + (s - t) ^ 2 = n := three_sq_of_two_sq (le_of_lt hts) h
  have hpos : 0 < s - t := Nat.sub_pos_of_lt hts
  have hlt : s - t < s + t := by omega
  rcases lt_trichotomy X (s - t) with h1 | h1 | h1
  · exact ⟨X, s - t, s + t, hXpos, h1, hlt, hX, ho2, ho1, by omega⟩
  · exact absurd h1 hne1
  · rcases lt_trichotomy X (s + t) with h2 | h2 | h2
    · exact ⟨s - t, X, s + t, hpos, h1, h2, ho2, hX, ho1, by omega⟩
    · exact absurd h2 hne2
    · exact ⟨s - t, s + t, X, hpos, hlt, h2, ho2, ho1, hX, by omega⟩

/-! ## §4 The converse -/

/-- **Completeness.**  Every witness triple is two-square data, so the reduction
loses nothing. -/
theorem two_sq_of_exists_witness {n : ℕ}
    (hw : ∃ x y z : ℕ, 0 < x ∧ x < y ∧ y < z ∧ Odd x ∧ Odd y ∧ Odd z ∧
      x ^ 2 + y ^ 2 + z ^ 2 = n) :
    ∃ X s t : ℕ, 0 < X ∧ Odd X ∧ 0 < t ∧ t < s ∧ X ≠ s - t ∧ X ≠ s + t ∧
      X ^ 2 + 2 * s ^ 2 + 2 * t ^ 2 = n := by
  obtain ⟨x, y, z, hx, hxy, hyz, hox, hoy, hoz, hsum⟩ := hw
  have hy2 : y % 2 = 1 := Nat.odd_iff.mp hoy
  have hz2 : z % 2 = 1 := Nat.odd_iff.mp hoz
  have hz : 2 * ((y + z) / 2) = y + z := by omega
  have hy : 2 * ((z - y) / 2) = z - y := by omega
  refine ⟨x, (y + z) / 2, (z - y) / 2, hx, hox, by omega, by omega, by omega,
    by omega, ?_⟩
  have hs : (y + z) / 2 + (z - y) / 2 = z := by omega
  have ht : (y + z) / 2 - (z - y) / 2 = y := by omega
  have hle : (z - y) / 2 ≤ (y + z) / 2 := by omega
  have hident : 2 * ((y + z) / 2) ^ 2 + 2 * ((z - y) / 2) ^ 2 = y ^ 2 + z ^ 2 := by
    rw [two_sq_split hle, hs, ht]
    omega
  omega

/-! ## §5 The reduction is an equivalence -/

/-- The conclusion of `InteriorRepWitness`, as a predicate of `n`. -/
def WitnessExists (n : ℕ) : Prop :=
  ∃ x y z : ℕ, 0 < x ∧ x < y ∧ y < z ∧ Odd x ∧ Odd y ∧ Odd z ∧
    x ^ 2 + y ^ 2 + z ^ 2 = n

/-- Two-square data for `n`. -/
def TwoSqData (n : ℕ) : Prop :=
  ∃ X s t : ℕ, 0 < X ∧ Odd X ∧ 0 < t ∧ t < s ∧ X ≠ s - t ∧ X ≠ s + t ∧
    X ^ 2 + 2 * s ^ 2 + 2 * t ^ 2 = n

/-- **The exact reduction**: for `n % 8 = 3` the interior witness is equivalent to
the existence of an odd `X` with `(n - X^2)/2 = s^2 + t^2` a sum of two distinct
positive squares, `X` avoiding the two branches `s ± t`. -/
theorem witnessExists_iff_twoSqData {n : ℕ} (hn : n % 8 = 3) :
    WitnessExists n ↔ TwoSqData n := by
  constructor
  · intro hw
    obtain ⟨X, s, t, h1, h2, h3, h4, h5, h6, h7⟩ := two_sq_of_exists_witness hw
    exact ⟨X, s, t, h1, h2, h3, h4, h5, h6, h7⟩
  · rintro ⟨X, s, t, h1, h2, h3, h4, h5, h6, h7⟩
    exact exists_witness_of_two_sq hn h1 h2 h3 h4 h5 h6 h7

/-! ## §6 Kernel-checked obstructions -/

/-- `77 = 2*3*13 - 1` is not a sum of two squares: the choice `X = |B|` fails for
the interior form `(3,1,13)` of discriminant `-155`. -/
theorem not_two_sq_77 : ¬ ∃ s t : ℕ, s ^ 2 + t ^ 2 = 77 := by
  rintro ⟨s, t, h⟩
  have hs : s ≤ 8 := by nlinarith
  have ht : t ≤ 8 := by nlinarith
  interval_cases s <;> interval_cases t <;> norm_num at h

/-- `57 = (139 - 5^2)/2` is not a sum of two squares either: the choice `X = A`
fails for the interior form `(5,1,7)` of discriminant `-139`. -/
theorem not_two_sq_57 : ¬ ∃ s t : ℕ, s ^ 2 + t ^ 2 = 57 := by
  rintro ⟨s, t, h⟩
  have hs : s ≤ 7 := by nlinarith
  have ht : t ≤ 7 := by nlinarith
  interval_cases s <;> interval_cases t <;> norm_num at h


/-! ## §7 The witness needs no parity or ordering bookkeeping -/

theorem sq_mod_eight (a : ℕ) : a ^ 2 % 8 = 0 ∨ a ^ 2 % 8 = 1 ∨ a ^ 2 % 8 = 4 := by
  rw [Nat.pow_mod]
  have h : a % 8 < 8 := Nat.mod_lt _ (by norm_num)
  interval_cases a % 8 <;> norm_num

/-- For `n % 8 = 3` three squares summing to `n` are automatically all odd. -/
theorem odd_of_three_sq {n x y z : ℕ} (hn : n % 8 = 3)
    (h : x ^ 2 + y ^ 2 + z ^ 2 = n) : Odd x ∧ Odd y ∧ Odd z := by
  have hx := sq_mod_eight x
  have hy := sq_mod_eight y
  have hz := sq_mod_eight z
  have h3 : (x ^ 2 + y ^ 2 + z ^ 2) % 8 = 3 := by rw [h, hn]
  rw [Nat.add_mod, Nat.add_mod] at h3
  have e1 : x ^ 2 % 8 = 1 := by omega
  have e2 : y ^ 2 % 8 = 1 := by omega
  have e3 : z ^ 2 % 8 = 1 := by omega
  have o1 : x % 2 = 1 := by
    have := sq_mod_two x
    omega
  have o2 : y % 2 = 1 := by
    have := sq_mod_two y
    omega
  have o3 : z % 2 = 1 := by
    have := sq_mod_two z
    omega
  exact ⟨Nat.odd_iff.mpr o1, Nat.odd_iff.mpr o2, Nat.odd_iff.mpr o3⟩

/-- **Bookkeeping-free form of the interior witness.**  For `n % 8 = 3` the
witness exists iff `n` is a sum of three pairwise distinct nonzero squares: the
oddness, the positivity and the ordering are automatic. -/
theorem witnessExists_iff_distinct {n : ℕ} (hn : n % 8 = 3) :
    WitnessExists n ↔
      ∃ x y z : ℕ, x ^ 2 + y ^ 2 + z ^ 2 = n ∧
        x ≠ y ∧ x ≠ z ∧ y ≠ z ∧ x ≠ 0 ∧ y ≠ 0 ∧ z ≠ 0 := by
  constructor
  · rintro ⟨x, y, z, hx, hxy, hyz, hox, hoy, hoz, hsum⟩
    exact ⟨x, y, z, hsum, by omega, by omega, by omega, by omega, by omega, by omega⟩
  · rintro ⟨x, y, z, hsum, hxy, hxz, hyz, hx0, hy0, hz0⟩
    obtain ⟨hox, hoy, hoz⟩ := odd_of_three_sq hn hsum
    have hxpos : 0 < x := Nat.pos_of_ne_zero hx0
    have hypos : 0 < y := Nat.pos_of_ne_zero hy0
    have hzpos : 0 < z := Nat.pos_of_ne_zero hz0
    rcases lt_or_gt_of_ne hxy with h1 | h1
    · rcases lt_or_gt_of_ne hxz with h2 | h2
      · rcases lt_or_gt_of_ne hyz with h3 | h3
        · exact ⟨x, y, z, hxpos, h1, h3, hox, hoy, hoz, hsum⟩
        · exact ⟨x, z, y, hxpos, h2, h3, hox, hoz, hoy, by omega⟩
      · exact ⟨z, x, y, hzpos, h2, h1, hoz, hox, hoy, by omega⟩
    · rcases lt_or_gt_of_ne hxz with h2 | h2
      · exact ⟨y, x, z, hypos, h1, h2, hoy, hox, hoz, by omega⟩
      · rcases lt_or_gt_of_ne hyz with h3 | h3
        · exact ⟨y, z, x, hypos, h3, h2, hoy, hoz, hox, by omega⟩
        · exact ⟨z, y, x, hzpos, h3, h1, hoz, hoy, hox, by omega⟩

end A343099TwoSquare
