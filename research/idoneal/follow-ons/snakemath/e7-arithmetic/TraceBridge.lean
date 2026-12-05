import Mathlib.NumberTheory.LegendreSymbol.Basic

namespace IdonealTrace

variable {r : ℕ} [Fact r.Prime] {q x D v : ℤ} {e V : ℕ}

/-- Exact Legendre symbol of the trace polynomial of a norm witness. -/
theorem trace_symbol (h : x ^ 2 - D * v ^ 2 = 4 * q ^ e) :
    legendreSym r (x ^ 2 - 4 * q ^ e) =
      if (v : ZMod r) = 0 then 0 else legendreSym r D := by
  have hf : x ^ 2 - 4 * q ^ e = D * v ^ 2 := by omega
  rw [hf, legendreSym.mul]
  by_cases hv : (v : ZMod r) = 0
  · have hz : legendreSym r (v ^ 2) = 0 :=
      (legendreSym.eq_zero_iff r _).2 (by simp [hv])
    simp [hv, hz]
  · simp [hv, legendreSym.sq_one' r hv]

/-- The exact two-way local predicate retained in the exponent-seven sieve. -/
theorem inert_retained (h : x ^ 2 - D * v ^ 2 = 4 * q ^ e)
    (hinert : legendreSym r D = -1) (hv : v ≠ 0) (hV : v.natAbs ≤ V) :
    legendreSym r (x ^ 2 - 4 * q ^ e) = -1 ∨
      (legendreSym r (x ^ 2 - 4 * q ^ e) = 0 ∧ r ≤ V) := by
  rw [trace_symbol h]
  by_cases hzero : (v : ZMod r) = 0
  · have hd : (r : ℤ) ∣ v := (ZMod.intCast_zmod_eq_zero_iff_dvd v r).1 hzero
    have habs : r ∣ v.natAbs := Int.natCast_dvd.mp hd
    exact Or.inr ⟨by simp [hzero], (Nat.le_of_dvd (Int.natAbs_pos.mpr hv) habs).trans hV⟩
  · exact Or.inl (by simp [hzero, hinert])

/-- Every nonpositive field symbol gives a nonpositive trace symbol; this
also allows a ramified prime, as required in the exponent-six sieve. -/
theorem trace_nonpositive (h : x ^ 2 - D * v ^ 2 = 4 * q ^ e)
    (hD : legendreSym r D ≤ 0) : legendreSym r (x ^ 2 - 4 * q ^ e) ≤ 0 := by
  rw [trace_symbol h]
  split <;> simp_all

/-- One positive-symbol prime is a certificate against a proposed norm equality. -/
theorem reject_positive (hD : legendreSym r D ≤ 0)
    (hpos : 0 < legendreSym r (x ^ 2 - 4 * q ^ e)) :
    x ^ 2 - D * v ^ 2 ≠ 4 * q ^ e :=
  fun h => (not_lt_of_ge (trace_nonpositive h hD)) hpos

/-- A cover of a trace search domain by positive-symbol witnesses eliminates
every norm witness with trace in that domain. The cover can choose its prime
separately for each trace. -/
theorem exclude_covered_traces (S : Set ℤ)
    (cover : ∀ x ∈ S, ∃ r : ℕ, ∃ hr : r.Prime,
      letI : Fact r.Prime := ⟨hr⟩
      legendreSym r D ≤ 0 ∧ 0 < legendreSym r (x ^ 2 - 4 * q ^ e)) :
    ∀ x ∈ S, ∀ v : ℤ, x ^ 2 - D * v ^ 2 ≠ 4 * q ^ e := by
  intro x hx v
  obtain ⟨r, hr, hD, hpos⟩ := cover x hx
  let : Fact r.Prime := ⟨hr⟩
  exact reject_positive hD hpos

/-- The exponent-seven cover may also reject a zero residue when the auxiliary
prime exceeds the global bound on the nonzero multiplier. -/
theorem exclude_inert_covered_traces (S : Set ℤ)
    (cover : ∀ x ∈ S, ∃ r : ℕ, ∃ hr : r.Prime,
      letI : Fact r.Prime := ⟨hr⟩
      legendreSym r D = -1 ∧
        ¬ (legendreSym r (x ^ 2 - 4 * q ^ e) = -1 ∨
           (legendreSym r (x ^ 2 - 4 * q ^ e) = 0 ∧ r ≤ V))) :
    ∀ x ∈ S, ∀ v : ℤ, v ≠ 0 → v.natAbs ≤ V → x ^ 2 - D * v ^ 2 ≠ 4 * q ^ e := by
  intro x hx v hv hV hnorm
  obtain ⟨r, hr, hD, hrejected⟩ := cover x hx
  let : Fact r.Prime := ⟨hr⟩
  exact hrejected (inert_retained hnorm hD hv hV)

end IdonealTrace
