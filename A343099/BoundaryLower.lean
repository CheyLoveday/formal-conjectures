import A343099.Defs

/-!
# A343099: the explicit boundary-form lower bound `2^(ω n - 1) ≤ hPrim n`

Isolated module.  The definition layer (`reducedPrimFormTriples`, `hPrim`,
`factorPairs`, `BoundaryFormLowerBound`) is copied verbatim from the checked
structural work `.ultramath/smx1bfw0y/m1/Structural.lean` (m1, earlier swarm),
so the theorem proved here is literally that file's
`BoundaryFormLowerBound`.  The first family `(u,u,(u+v)/4)` is m2's own checked
`Fform_mem_left` from `.ultramath/smx1bfw0y/m2/Struct.lean`; the second family
`((u+v)/4,(v-u)/2,(u+v)/4)`, the injectivity of the combined map on coprime
factor pairs, and the factor-pair count `card (factorPairs n) = 2^(ω n - 1)`
are new here.

Main result: `boundaryFormLowerBound : BoundaryFormLowerBound`.
-/

namespace A343099.Boundary

open Finset

/-! ## §0. Definition layer (copied from m1 `Structural.lean`) -/

/-- Reduced primitive positive-definite forms `aX²+bXY+cY²` of discriminant
`-n`, as triples `(a,b,c)`. -/
def reducedPrimFormTriples (n : ℕ) : Finset (ℤ × ℤ × ℤ) :=
  ((Icc (1 : ℤ) (n : ℤ)) ×ˢ ((Icc (-(n : ℤ)) (n : ℤ)) ×ˢ
      (Icc (1 : ℤ) (n : ℤ)))).filter
    fun t => t.2.1 ^ 2 - 4 * t.1 * t.2.2 = -(n : ℤ) ∧
      |t.2.1| ≤ t.1 ∧ t.1 ≤ t.2.2 ∧
      (t.1 = |t.2.1| → 0 ≤ t.2.1) ∧ (t.1 = t.2.2 → 0 ≤ t.2.1) ∧
      Int.gcd t.1 (Int.gcd t.2.1 t.2.2) = 1

/-- Number of reduced primitive positive-definite forms of discriminant `-n`. -/
def hPrim (n : ℕ) : ℕ := (reducedPrimFormTriples n).card

/-- Unordered coprime factorisations `n = u * v`, `u ≤ v`. -/
def factorPairs (n : ℕ) : Finset (ℕ × ℕ) :=
  ((range (n + 1)) ×ˢ (range (n + 1))).filter
    (fun p => p.1 ≤ p.2 ∧ p.1 * p.2 = n ∧ Nat.Coprime p.1 p.2)

/-- The structural input that the boundary construction supplies. -/
def BoundaryFormLowerBound : Prop :=
  ∀ n : ℕ, n % 8 = 3 → 1 < n → 2 ^ (n.primeFactors.card - 1) ≤ hPrim n

/-! ## §1. Arithmetic helpers -/

/-- An odd product congruent to `3` modulo `8` has factors summing to `0` modulo
`4`. -/
theorem four_dvd_add_of_mul {u v n : ℕ} (huv : u * v = n) (hn : n % 8 = 3) :
    4 ∣ u + v := by
  have hm : u % 8 * (v % 8) % 8 = 3 := by rw [← Nat.mul_mod, huv]; exact hn
  have key : (u + v) % 4 = 0 := by
    have hu8 : u % 8 < 8 := Nat.mod_lt _ (by norm_num)
    have hv8 : v % 8 < 8 := Nat.mod_lt _ (by norm_num)
    interval_cases h : u % 8 <;> interval_cases h' : v % 8 <;> omega
  exact Nat.dvd_of_mod_eq_zero key

/-- Coprime factors with product `n` are both bounded by `n`. -/
theorem le_of_mul_eq {u v n : ℕ} (huv : u * v = n) (hu : 0 < u) (hv : 0 < v) :
    u ≤ n ∧ v ≤ n := by
  constructor
  · calc u = u * 1 := by ring
      _ ≤ u * v := Nat.mul_le_mul_left u hv
      _ = n := huv
  · calc v = 1 * v := by ring
      _ ≤ u * v := Nat.mul_le_mul_right v hu
      _ = n := huv

/-- Coprimality transfers to a divisor. -/
theorem gcd_eq_one_of_coprime {u v d : ℕ} (h : Nat.Coprime u v) (hu : d ∣ u) (hv : d ∣ v) :
    d = 1 := by
  have := Nat.dvd_gcd hu hv
  rw [h] at this
  exact Nat.dvd_one.mp this

/-- The two structural identities of the second family: writing `a = (u+v)/4`
and `b = (v-u)/2`, one has `2a = b + u` and `2a + b = v`. -/
theorem family2_id {u v : ℕ} (h4 : 4 ∣ u + v) (hle : u ≤ v) :
    2 * ((u + v) / 4) = (v - u) / 2 + u ∧
      2 * ((u + v) / 4) + (v - u) / 2 = v := by
  have h4a : 4 * ((u + v) / 4) = u + v := Nat.mul_div_cancel' h4
  have h2dvd : 2 ∣ v - u := by
    have h1 : 2 ∣ u + v := dvd_trans (by norm_num : 2 ∣ 4) h4
    have h2 : 2 ∣ 2 * u := ⟨u, by ring⟩
    have h3 := Nat.dvd_sub h1 h2
    rwa [show u + v - 2 * u = v - u by omega] at h3
  have h2b : 2 * ((v - u) / 2) = v - u := Nat.mul_div_cancel' h2dvd
  constructor <;> omega

/-! ## §2. The two boundary families -/

/-- The `a = b` boundary form attached to a factor pair. -/
def gForm1 (u v : ℕ) : ℤ × ℤ × ℤ :=
  ((u : ℤ), (u : ℤ), (((u + v) / 4 : ℕ) : ℤ))

/-- The `a = c` boundary form attached to a factor pair. -/
def gForm2 (u v : ℕ) : ℤ × ℤ × ℤ :=
  ((((u + v) / 4 : ℕ) : ℤ), (((v - u) / 2 : ℕ) : ℤ), (((u + v) / 4 : ℕ) : ℤ))

/-- **First family.**  For coprime `n = u * v` with `3 * u ≤ v`, the form
`(u, u, (u+v)/4)` is reduced, primitive, of discriminant `-n`. -/
theorem gForm1_mem {n u v : ℕ} (hn8 : n % 8 = 3) (huv : u * v = n)
    (hcop : Nat.Coprime u v) (hu : 0 < u) (hv : 0 < v) (h3 : 3 * u ≤ v) :
    gForm1 u v ∈ reducedPrimFormTriples n := by
  have h4 : 4 ∣ u + v := four_dvd_add_of_mul huv hn8
  have h4c : 4 * ((u + v) / 4) = u + v := Nat.mul_div_cancel' h4
  have hupper : u ≤ (u + v) / 4 := by
    have : 4 * u ≤ u + v := by omega
    exact Nat.le_div_iff_mul_le (by norm_num) |>.mpr (by omega)
  obtain ⟨hule, hvle⟩ := le_of_mul_eq huv hu hv
  have hclt : (u + v) / 4 ≤ n := Nat.div_le_of_le_mul (by omega)
  have hprim : Nat.gcd u ((u + v) / 4) = 1 := by
    refine gcd_eq_one_of_coprime hcop (Nat.gcd_dvd_left _ _) ?_
    have hdvd : Nat.gcd u ((u + v) / 4) ∣ u + v := by
      have h1 : Nat.gcd u ((u + v) / 4) ∣ 4 * ((u + v) / 4) :=
        dvd_mul_of_dvd_right (Nat.gcd_dvd_right u ((u + v) / 4)) 4
      rwa [h4c] at h1
    have hsub := Nat.dvd_sub hdvd (Nat.gcd_dvd_left u ((u + v) / 4))
    simpa using hsub
  have hdisc : (u : ℤ) ^ 2 - 4 * (u : ℤ) * ((((u + v) / 4 : ℕ) : ℤ)) = -(n : ℤ) := by
    have h4z : (4 : ℤ) * ((((u + v) / 4 : ℕ) : ℤ)) = ((u : ℤ) + (v : ℤ)) := by
      have hz : (4 : ℤ) * ((((u + v) / 4 : ℕ) : ℤ)) = ((u + v : ℕ) : ℤ) := by
        exact_mod_cast h4c
      have hsum : ((u + v : ℕ) : ℤ) = (u : ℤ) + (v : ℤ) := by push_cast; ring
      rw [hsum] at hz
      exact hz
    have huvz : (u : ℤ) * (v : ℤ) = (n : ℤ) := by exact_mod_cast huv
    calc (u : ℤ) ^ 2 - 4 * (u : ℤ) * ((((u + v) / 4 : ℕ) : ℤ))
        = (u : ℤ) ^ 2 - (u : ℤ) * ((4 : ℤ) * ((((u + v) / 4 : ℕ) : ℤ))) := by ring
      _ = (u : ℤ) ^ 2 - (u : ℤ) * ((u : ℤ) + (v : ℤ)) := by rw [h4z]
      _ = -((u : ℤ) * (v : ℤ)) := by ring
      _ = -(n : ℤ) := by rw [huvz]
  have hgcdZ : Int.gcd (u : ℤ) (Int.gcd (u : ℤ) ((((u + v) / 4 : ℕ) : ℤ))) = 1 := by
    rw [Int.gcd_eq_natAbs, Int.gcd_eq_natAbs, Int.natAbs_natCast, Int.natAbs_natCast,
      Int.natAbs_natCast]
    simpa using hprim
  show ((u : ℤ), (u : ℤ), (((u + v) / 4 : ℕ) : ℤ)) ∈ reducedPrimFormTriples n
  rw [reducedPrimFormTriples]
  refine Finset.mem_filter.mpr ⟨?_, ?_⟩
  · refine Finset.mem_product.mpr ⟨?_, Finset.mem_product.mpr ⟨?_, ?_⟩⟩
    · rw [mem_Icc]
      show (1 : ℤ) ≤ (u : ℤ) ∧ (u : ℤ) ≤ (n : ℤ)
      exact ⟨by exact_mod_cast hu, by exact_mod_cast hule⟩
    · rw [mem_Icc]
      show -(n : ℤ) ≤ (u : ℤ) ∧ (u : ℤ) ≤ (n : ℤ)
      exact ⟨by omega, by exact_mod_cast hule⟩
    · rw [mem_Icc]
      show (1 : ℤ) ≤ (((u + v) / 4 : ℕ) : ℤ) ∧ (((u + v) / 4 : ℕ) : ℤ) ≤ (n : ℤ)
      exact ⟨by exact_mod_cast (by omega : 0 < (u + v) / 4), by exact_mod_cast hclt⟩
  · refine ⟨hdisc, ?_, ?_, ?_, ?_, hgcdZ⟩
    · show |(u : ℤ)| ≤ (u : ℤ)
      rw [abs_of_nonneg (by exact_mod_cast (Nat.zero_le u))]
    · show (u : ℤ) ≤ (((u + v) / 4 : ℕ) : ℤ)
      exact_mod_cast hupper
    · intro _
      show (0 : ℤ) ≤ (u : ℤ)
      exact_mod_cast (Nat.zero_le u)
    · intro _
      show (0 : ℤ) ≤ (u : ℤ)
      exact_mod_cast (Nat.zero_le u)

/-- **Second family.**  For coprime `n = u * v`, `u ≤ v`, `3 * u > v`, the form
`((u+v)/4, (v-u)/2, (u+v)/4)` is reduced, primitive, of discriminant `-n`. -/
theorem gForm2_mem {n u v : ℕ} (hn8 : n % 8 = 3) (huv : u * v = n)
    (hcop : Nat.Coprime u v) (hu : 0 < u) (hv : 0 < v) (hle : u ≤ v)
    (h3 : ¬ 3 * u ≤ v) :
    gForm2 u v ∈ reducedPrimFormTriples n := by
  have h4 : 4 ∣ u + v := four_dvd_add_of_mul huv hn8
  have h4a : 4 * ((u + v) / 4) = u + v := Nat.mul_div_cancel' h4
  obtain ⟨hid1, hid2⟩ := family2_id h4 hle
  have hpos : 0 < (u + v) / 4 := by omega
  obtain ⟨hule, hvle⟩ := le_of_mul_eq huv hu hv
  have hclt : (u + v) / 4 ≤ n := by
    have h : 4 * ((u + v) / 4) ≤ 4 * n := by
      rw [h4a]
      omega
    exact Nat.le_of_mul_le_mul_left h (by norm_num)
  have hba : (v - u) / 2 ≤ (u + v) / 4 := by
    have h2dvd : 2 ∣ v - u := by
      have h1 : 2 ∣ u + v := dvd_trans (by norm_num : 2 ∣ 4) h4
      have h2 : 2 ∣ 2 * u := ⟨u, by ring⟩
      have h3' := Nat.dvd_sub h1 h2
      rwa [show u + v - 2 * u = v - u by omega] at h3'
    have h2b : 2 * ((v - u) / 2) = v - u := Nat.mul_div_cancel' h2dvd
    have hkey : 2 * (v - u) ≤ u + v := by omega
    have h : 4 * ((v - u) / 2) ≤ 4 * ((u + v) / 4) := by
      rw [h4a]
      calc 4 * ((v - u) / 2) = 2 * (2 * ((v - u) / 2)) := by ring
        _ = 2 * (v - u) := by rw [h2b]
        _ ≤ u + v := hkey
    exact Nat.le_of_mul_le_mul_left h (by norm_num)
  have hprim : Nat.gcd ((u + v) / 4) ((v - u) / 2) = 1 := by
    have hd : Nat.gcd ((u + v) / 4) ((v - u) / 2) ∣ u := by
      have h1 : Nat.gcd ((u + v) / 4) ((v - u) / 2) ∣ 2 * ((u + v) / 4) :=
        dvd_mul_of_dvd_right (Nat.gcd_dvd_left _ _) 2
      rw [hid1] at h1
      have h2 : Nat.gcd ((u + v) / 4) ((v - u) / 2) ∣ (v - u) / 2 := Nat.gcd_dvd_right _ _
      have h3 := Nat.dvd_sub h1 h2
      simpa using h3
    have hd' : Nat.gcd ((u + v) / 4) ((v - u) / 2) ∣ v := by
      have h1 : Nat.gcd ((u + v) / 4) ((v - u) / 2) ∣ 2 * ((u + v) / 4) :=
        dvd_mul_of_dvd_right (Nat.gcd_dvd_left _ _) 2
      have h2 : Nat.gcd ((u + v) / 4) ((v - u) / 2) ∣ (v - u) / 2 := Nat.gcd_dvd_right _ _
      have h3 := Nat.dvd_add h1 h2
      rwa [hid2] at h3
    exact gcd_eq_one_of_coprime hcop hd hd'
  have hdisc : (((v - u) / 2 : ℕ) : ℤ) ^ 2 -
      4 * ((((u + v) / 4 : ℕ) : ℤ)) * ((((u + v) / 4 : ℕ) : ℤ)) = -(n : ℤ) := by
    have h4z : (4 : ℤ) * ((((u + v) / 4 : ℕ) : ℤ)) = ((u : ℤ) + (v : ℤ)) := by
      have hz : (4 : ℤ) * ((((u + v) / 4 : ℕ) : ℤ)) = ((u + v : ℕ) : ℤ) := by
        exact_mod_cast h4a
      have hsum : ((u + v : ℕ) : ℤ) = (u : ℤ) + (v : ℤ) := by push_cast; ring
      rw [hsum] at hz
      exact hz
    have h2z : (2 : ℤ) * ((((v - u) / 2 : ℕ) : ℤ)) = ((v : ℤ) - (u : ℤ)) := by
      have h2b : 2 * ((v - u) / 2) = v - u := by
        have h2dvd : 2 ∣ v - u := by
          have h1 : 2 ∣ u + v := dvd_trans (by norm_num : 2 ∣ 4) h4
          have h2 : 2 ∣ 2 * u := ⟨u, by ring⟩
          have h3' := Nat.dvd_sub h1 h2
          rwa [show u + v - 2 * u = v - u by omega] at h3'
        exact Nat.mul_div_cancel' h2dvd
      have hz : (2 : ℤ) * ((((v - u) / 2 : ℕ) : ℤ)) = ((v - u : ℕ) : ℤ) := by
        exact_mod_cast h2b
      have hsub : ((v - u : ℕ) : ℤ) = (v : ℤ) - (u : ℤ) := by
        push_cast [Nat.cast_sub hle]; ring
      rw [hsub] at hz
      exact hz
    have huvz : (u : ℤ) * (v : ℤ) = (n : ℤ) := by exact_mod_cast huv
    nlinarith [h4z, h2z, huvz]
  have hgcdZ : Int.gcd ((((u + v) / 4 : ℕ) : ℤ))
      (Int.gcd ((((v - u) / 2 : ℕ) : ℤ)) ((((u + v) / 4 : ℕ) : ℤ))) = 1 := by
    rw [Int.gcd_eq_natAbs, Int.gcd_eq_natAbs, Int.natAbs_natCast, Int.natAbs_natCast,
      Int.natAbs_natCast]
    have hdvd : Nat.gcd ((u + v) / 4) (Nat.gcd ((v - u) / 2) ((u + v) / 4)) ∣ 1 := by
      rw [← hprim]
      exact Nat.dvd_gcd (Nat.gcd_dvd_left _ _)
        ((Nat.gcd_dvd_right _ _).trans (Nat.gcd_dvd_left _ _))
    exact Nat.dvd_one.mp hdvd
  show ((((u + v) / 4 : ℕ) : ℤ), (((v - u) / 2 : ℕ) : ℤ), (((u + v) / 4 : ℕ) : ℤ)) ∈
    reducedPrimFormTriples n
  rw [reducedPrimFormTriples]
  refine Finset.mem_filter.mpr ⟨?_, ?_⟩
  · refine Finset.mem_product.mpr ⟨?_, Finset.mem_product.mpr ⟨?_, ?_⟩⟩
    · rw [mem_Icc]
      show (1 : ℤ) ≤ (((u + v) / 4 : ℕ) : ℤ) ∧ (((u + v) / 4 : ℕ) : ℤ) ≤ (n : ℤ)
      exact ⟨by exact_mod_cast hpos, by exact_mod_cast hclt⟩
    · rw [mem_Icc]
      show -(n : ℤ) ≤ (((v - u) / 2 : ℕ) : ℤ) ∧ (((v - u) / 2 : ℕ) : ℤ) ≤ (n : ℤ)
      refine ⟨?_, by exact_mod_cast (by omega : (v - u) / 2 ≤ n)⟩
      have h0 : (0 : ℤ) ≤ (((v - u) / 2 : ℕ) : ℤ) := by exact_mod_cast Nat.zero_le ((v - u) / 2)
      have hn0 : (0 : ℤ) ≤ (n : ℤ) := by exact_mod_cast Nat.zero_le n
      linarith
    · rw [mem_Icc]
      show (1 : ℤ) ≤ (((u + v) / 4 : ℕ) : ℤ) ∧ (((u + v) / 4 : ℕ) : ℤ) ≤ (n : ℤ)
      exact ⟨by exact_mod_cast hpos, by exact_mod_cast hclt⟩
  · refine ⟨hdisc, ?_, le_refl _, ?_, ?_, hgcdZ⟩
    · show |(((v - u) / 2 : ℕ) : ℤ)| ≤ (((u + v) / 4 : ℕ) : ℤ)
      rw [abs_of_nonneg (by exact_mod_cast (Nat.zero_le ((v - u) / 2)))]
      exact_mod_cast hba
    · intro _
      show (0 : ℤ) ≤ (((v - u) / 2 : ℕ) : ℤ)
      exact_mod_cast (Nat.zero_le ((v - u) / 2))
    · intro _
      show (0 : ℤ) ≤ (((v - u) / 2 : ℕ) : ℤ)
      exact_mod_cast (Nat.zero_le ((v - u) / 2))

/-- The two boundary families as one map on factor pairs. -/
def gForm (u v : ℕ) : ℤ × ℤ × ℤ :=
  if 3 * u ≤ v then gForm1 u v else gForm2 u v

theorem gForm_fst_le {u v : ℕ} (h : 3 * u ≤ v) : (gForm u v).1 = (u : ℤ) := by
  simp [gForm, gForm1, h]

theorem gForm_fst_gt {u v : ℕ} (h : ¬ 3 * u ≤ v) :
    (gForm u v).1 = (((u + v) / 4 : ℕ) : ℤ) := by
  simp [gForm, gForm2, h]

theorem gForm_snd_le {u v : ℕ} (h : 3 * u ≤ v) : (gForm u v).2.1 = (u : ℤ) := by
  simp [gForm, gForm1, h]

theorem gForm_snd_gt {u v : ℕ} (h : ¬ 3 * u ≤ v) :
    (gForm u v).2.1 = (((v - u) / 2 : ℕ) : ℤ) := by
  simp [gForm, gForm2, h]

theorem gForm_thd_le {u v : ℕ} (h : 3 * u ≤ v) :
    (gForm u v).2.2 = (((u + v) / 4 : ℕ) : ℤ) := by
  simp [gForm, gForm1, h]

theorem gForm_thd_gt {u v : ℕ} (h : ¬ 3 * u ≤ v) :
    (gForm u v).2.2 = (((u + v) / 4 : ℕ) : ℤ) := by
  simp [gForm, gForm2, h]

/-- Every coprime factor pair `u ≤ v` of `n ≡ 3 (mod 8)` yields a reduced
primitive form of discriminant `-n`. -/
theorem gForm_mem {n u v : ℕ} (hn8 : n % 8 = 3) (huv : u * v = n)
    (hcop : Nat.Coprime u v) (hu : 0 < u) (hv : 0 < v) (hle : u ≤ v) :
    gForm u v ∈ reducedPrimFormTriples n := by
  unfold gForm
  split
  · exact gForm1_mem hn8 huv hcop hu hv ‹3 * u ≤ v›
  · exact gForm2_mem hn8 huv hcop hu hv hle ‹¬ 3 * u ≤ v›

/-- **Injectivity** of the boundary construction on coprime factor pairs. -/
theorem gForm_inj {n : ℕ} (hn8 : n % 8 = 3) {p q : ℕ × ℕ} (hp : p ∈ factorPairs n)
    (hq : q ∈ factorPairs n) (heq : gForm p.1 p.2 = gForm q.1 q.2) : p = q := by
  obtain ⟨u, v⟩ := p
  obtain ⟨u', v'⟩ := q
  simp only [factorPairs, mem_filter, mem_product, mem_range] at hp hq
  obtain ⟨-, hle, huv, hcop⟩ := hp
  obtain ⟨-, hle', huv', hcop'⟩ := hq
  have hn3 : 3 ≤ n := by omega
  have hu : 0 < u := by nlinarith
  have hv : 0 < v := by nlinarith
  have hu' : 0 < u' := by nlinarith
  have hv' : 0 < v' := by nlinarith
  have h4 : 4 ∣ u + v := four_dvd_add_of_mul huv hn8
  have h4' : 4 ∣ u' + v' := four_dvd_add_of_mul huv' hn8
  have h4a : 4 * ((u + v) / 4) = u + v := Nat.mul_div_cancel' h4
  have h4a' : 4 * ((u' + v') / 4) = u' + v' := Nat.mul_div_cancel' h4'
  obtain ⟨hid1, hid2⟩ := family2_id h4 hle
  obtain ⟨hid1', hid2'⟩ := family2_id h4' hle'
  have e1 : (gForm u v).1 = (gForm u' v').1 := congrArg Prod.fst heq
  have e2 : (gForm u v).2.1 = (gForm u' v').2.1 := congrArg (fun t => t.2.1) heq
  have e3 : (gForm u v).2.2 = (gForm u' v').2.2 := congrArg (fun t => t.2.2) heq
  have key : u = u' ∧ v = v' := by
    by_cases h : 3 * u ≤ v <;> by_cases h' : 3 * u' ≤ v'
    · -- first family versus first family
      have n1 : u = u' := by
        have hh := e1
        rw [gForm_fst_le h, gForm_fst_le h'] at hh
        exact_mod_cast hh
      have n3 : (u + v) / 4 = (u' + v') / 4 := by
        have hh := e3
        rw [gForm_thd_le h, gForm_thd_le h'] at hh
        exact_mod_cast hh
      exact ⟨n1, by omega⟩
    · -- first family versus second family
      have n1 : u = (u' + v') / 4 := by
        have hh := e1
        rw [gForm_fst_le h, gForm_fst_gt h'] at hh
        exact_mod_cast hh
      have n2 : u = (v' - u') / 2 := by
        have hh := e2
        rw [gForm_snd_le h, gForm_snd_gt h'] at hh
        exact_mod_cast hh
      have n3 : (u + v) / 4 = (u' + v') / 4 := by
        have hh := e3
        rw [gForm_thd_le h, gForm_thd_gt h'] at hh
        exact_mod_cast hh
      exact ⟨by omega, by omega⟩
    · -- second family versus first family
      have n1 : (u + v) / 4 = u' := by
        have hh := e1
        rw [gForm_fst_gt h, gForm_fst_le h'] at hh
        exact_mod_cast hh
      have n2 : (v - u) / 2 = u' := by
        have hh := e2
        rw [gForm_snd_gt h, gForm_snd_le h'] at hh
        exact_mod_cast hh
      have n3 : (u + v) / 4 = (u' + v') / 4 := by
        have hh := e3
        rw [gForm_thd_gt h, gForm_thd_le h'] at hh
        exact_mod_cast hh
      exact ⟨by omega, by omega⟩
    · -- second family versus second family
      have n1 : (u + v) / 4 = (u' + v') / 4 := by
        have hh := e1
        rw [gForm_fst_gt h, gForm_fst_gt h'] at hh
        exact_mod_cast hh
      have n2 : (v - u) / 2 = (v' - u') / 2 := by
        have hh := e2
        rw [gForm_snd_gt h, gForm_snd_gt h'] at hh
        exact_mod_cast hh
      exact ⟨by omega, by omega⟩
  obtain ⟨rfl, rfl⟩ := key
  rfl

/-! ## §4. The factor-pair count `card (factorPairs n) = 2^(ω n - 1)`

Every coprime factorisation `n = u * v` assigns to each prime `p | n` its whole
power `p^(v_p(n))` to exactly one of `u`, `v`.  Fixing a prime factor `p₀` of
`n` to the second side gives an exact parametrisation of the unordered coprime
factorisations by subsets of `n.primeFactors \ {p₀}`, whose cardinality is
`2^(ω n - 1)`. -/

/-- The `S`-part of the coprime splitting of `n`. -/
def fpart (n : ℕ) (S : Finset ℕ) : ℕ := S.prod fun p => p ^ n.factorization p

theorem fpart_pos {n : ℕ} {S : Finset ℕ} (hS : S ⊆ n.primeFactors) : 0 < fpart n S := by
  refine Finset.prod_pos fun p hp => ?_
  exact pow_pos (Nat.pos_of_ne_zero (Nat.prime_of_mem_primeFactors (hS hp)).ne_zero) _

theorem fpart_mul_compl {n : ℕ} (hn : n ≠ 0) {S : Finset ℕ} (hS : S ⊆ n.primeFactors) :
    fpart n S * fpart n (n.primeFactors \ S) = n := by
  unfold fpart
  rw [← Finset.prod_union Finset.disjoint_sdiff, Finset.union_sdiff_of_subset hS,
    ← Nat.prod_primeFactors_pow_factorization hn]

theorem fpart_coprime {n : ℕ} {S : Finset ℕ} (hS : S ⊆ n.primeFactors) :
    Nat.Coprime (fpart n S) (fpart n (n.primeFactors \ S)) := by
  unfold fpart
  rw [Nat.coprime_prod_left_iff]
  intro p hp
  rw [Nat.coprime_prod_right_iff]
  intro q hq
  obtain ⟨hqP, hqp⟩ := Finset.mem_sdiff.mp hq
  exact Nat.coprime_pow_primes _ _ (Nat.prime_of_mem_primeFactors (hS hp))
    (Nat.prime_of_mem_primeFactors hqP) (fun h => hqp (h ▸ hp))

/-- A prime divides the `S`-part exactly when it belongs to `S`. -/
theorem fpart_dvd_iff {n p : ℕ} (hn : n ≠ 0) {S : Finset ℕ} (hS : S ⊆ n.primeFactors)
    (hp : p.Prime) : p ∣ fpart n S ↔ p ∈ S := by
  constructor
  · intro hd
    obtain ⟨q, hqS, hqd⟩ :=
      (Prime.dvd_finsetProd_iff (Nat.prime_iff.mp hp) (fun q => q ^ n.factorization q)).mp hd
    have hqp : p ∣ q := hp.dvd_of_dvd_pow hqd
    have hqprime : q.Prime := Nat.prime_of_mem_primeFactors (hS hqS)
    have hpq : p = q := (Nat.prime_dvd_prime_iff_eq hp hqprime).mp hqp
    rw [hpq]
    exact hqS
  · intro hpS
    have hfac : 1 ≤ n.factorization p :=
      Nat.Prime.factorization_pos_of_dvd (Nat.prime_of_mem_primeFactors (hS hpS)) hn
        (Nat.dvd_of_mem_primeFactors (hS hpS))
    exact dvd_trans (by simpa using pow_dvd_pow p hfac : p ∣ p ^ n.factorization p)
      (Finset.dvd_prod_of_mem (fun q => q ^ n.factorization q) hpS)

/-- The `S`-part determines `S`. -/
theorem fpart_inj {n : ℕ} (hn : n ≠ 0) {S T : Finset ℕ} (hS : S ⊆ n.primeFactors)
    (hT : T ⊆ n.primeFactors) (h : fpart n S = fpart n T) : S = T := by
  ext p
  by_cases hp : p.Prime
  · rw [← fpart_dvd_iff hn hS hp, h, fpart_dvd_iff hn hT hp]
  · constructor
    · intro hpS
      exact absurd (Nat.prime_of_mem_primeFactors (hS hpS)) hp
    · intro hpT
      exact absurd (Nat.prime_of_mem_primeFactors (hT hpT)) hp

theorem min_mul_max_eq (a b : ℕ) : min a b * max a b = a * b := by
  rcases le_total a b with h | h
  · rw [min_eq_left h, max_eq_right h]
  · rw [min_eq_right h, max_eq_left h, mul_comm]

theorem coprime_min_max {a b : ℕ} (h : Nat.Coprime a b) :
    Nat.Coprime (min a b) (max a b) := by
  rcases le_total a b with hab | hab
  · rw [min_eq_left hab, max_eq_right hab]; exact h
  · rw [min_eq_right hab, max_eq_left hab]; exact h.symm

/-- **The factor-pair count** (lower bound form): the construction `S ↦ (fpart n S,
fpart n (primeFactors n \ S))` is injective on subsets of `primeFactors n \ {p₀}`
with image in `factorPairs n`. -/
theorem factorPairs_lower {n : ℕ} (hn8 : n % 8 = 3) :
    2 ^ (n.primeFactors.card - 1) ≤ (factorPairs n).card := by
  have hn : n ≠ 0 := by omega
  have hn1 : n ≠ 1 := by omega
  have hn3 : 3 ≤ n := by omega
  have hne : n.primeFactors.Nonempty := by
    obtain ⟨p, hp, hpd⟩ := Nat.exists_prime_and_dvd hn1
    exact ⟨p, Nat.mem_primeFactors.mpr ⟨hp, hpd, hn⟩⟩
  obtain ⟨p₀, hp₀⟩ := hne
  have hpdiv : p₀.Prime := Nat.prime_of_mem_primeFactors hp₀
  have hd1sub : n.primeFactors \ ∅ ⊆ n.primeFactors := Finset.sdiff_subset
  have hGinj : Set.InjOn (fun S : Finset ℕ =>
      (min (fpart n S) (fpart n (n.primeFactors \ S)),
        max (fpart n S) (fpart n (n.primeFactors \ S))))
      ↑((n.primeFactors.erase p₀).powerset) := by
    intro S hS T hT hST
    rw [Finset.mem_coe, Finset.mem_powerset] at hS hT
    have hSP : S ⊆ n.primeFactors := fun p hp => (Finset.mem_erase.mp (hS hp)).2
    have hTP : T ⊆ n.primeFactors := fun p hp => (Finset.mem_erase.mp (hT hp)).2
    have hSp₀ : p₀ ∉ S := fun h => (Finset.mem_erase.mp (hS h)).1 rfl
    have hTp₀ : p₀ ∉ T := fun h => (Finset.mem_erase.mp (hT h)).1 rfl
    have hna : ¬ p₀ ∣ fpart n S := by
      rw [fpart_dvd_iff hn hSP hpdiv]; exact hSp₀
    have hnb : ¬ p₀ ∣ fpart n T := by
      rw [fpart_dvd_iff hn hTP hpdiv]; exact hTp₀
    have hda : p₀ ∣ fpart n (n.primeFactors \ S) :=
      (fpart_dvd_iff hn Finset.sdiff_subset hpdiv).mpr (Finset.mem_sdiff.mpr ⟨hp₀, hSp₀⟩)
    have hdb : p₀ ∣ fpart n (n.primeFactors \ T) :=
      (fpart_dvd_iff hn Finset.sdiff_subset hpdiv).mpr (Finset.mem_sdiff.mpr ⟨hp₀, hTp₀⟩)
    have hmin : min (fpart n S) (fpart n (n.primeFactors \ S)) =
        min (fpart n T) (fpart n (n.primeFactors \ T)) := congrArg Prod.fst hST
    have hmax : max (fpart n S) (fpart n (n.primeFactors \ S)) =
        max (fpart n T) (fpart n (n.primeFactors \ T)) := congrArg Prod.snd hST
    have ha : fpart n S = fpart n T ∨ fpart n S = fpart n (n.primeFactors \ T) := by
      have hstep : fpart n S = min (fpart n T) (fpart n (n.primeFactors \ T)) ∨
          fpart n S = max (fpart n T) (fpart n (n.primeFactors \ T)) := by
        rcases le_total (fpart n S) (fpart n (n.primeFactors \ S)) with h | h
        · exact Or.inl (by rw [← min_eq_left h, hmin])
        · exact Or.inr (by rw [← max_eq_left h, hmax])
      rcases hstep with hc | hc
      · rcases le_total (fpart n T) (fpart n (n.primeFactors \ T)) with h' | h'
        · exact Or.inl (by rw [hc, min_eq_left h'])
        · exact Or.inr (by rw [hc, min_eq_right h'])
      · rcases le_total (fpart n T) (fpart n (n.primeFactors \ T)) with h' | h'
        · exact Or.inr (by rw [hc, max_eq_right h'])
        · exact Or.inl (by rw [hc, max_eq_left h'])
    have hb : fpart n (n.primeFactors \ S) = fpart n T ∨
        fpart n (n.primeFactors \ S) = fpart n (n.primeFactors \ T) := by
      have hstep : fpart n (n.primeFactors \ S) =
            min (fpart n T) (fpart n (n.primeFactors \ T)) ∨
          fpart n (n.primeFactors \ S) =
            max (fpart n T) (fpart n (n.primeFactors \ T)) := by
        rcases le_total (fpart n (n.primeFactors \ S)) (fpart n S) with h | h
        · exact Or.inl (by rw [← min_eq_right h, hmin])
        · exact Or.inr (by rw [← max_eq_right h, hmax])
      rcases hstep with hc | hc
      · rcases le_total (fpart n T) (fpart n (n.primeFactors \ T)) with h' | h'
        · exact Or.inl (by rw [hc, min_eq_left h'])
        · exact Or.inr (by rw [hc, min_eq_right h'])
      · rcases le_total (fpart n T) (fpart n (n.primeFactors \ T)) with h' | h'
        · exact Or.inr (by rw [hc, max_eq_right h'])
        · exact Or.inl (by rw [hc, max_eq_left h'])
    rcases ha with ha | ha <;> rcases hb with hb | hb
    · have hcontra : p₀ ∣ fpart n S := by rw [ha, ← hb]; exact hda
      exact absurd hcontra hna
    · exact fpart_inj hn hSP hTP ha
    · have hcontra : p₀ ∣ fpart n S := by rw [ha]; exact hdb
      exact absurd hcontra hna
    · have hcontra : p₀ ∣ fpart n S := by rw [ha]; exact hdb
      exact absurd hcontra hna
  have hGmem : ∀ S ∈ (n.primeFactors.erase p₀).powerset,
      (min (fpart n S) (fpart n (n.primeFactors \ S)),
        max (fpart n S) (fpart n (n.primeFactors \ S))) ∈ factorPairs n := by
    intro S hS
    rw [Finset.mem_powerset] at hS
    have hSP : S ⊆ n.primeFactors := fun p hp => (Finset.mem_erase.mp (hS hp)).2
    have hcompl : n.primeFactors \ S ⊆ n.primeFactors := Finset.sdiff_subset
    have hw₁ : fpart n S * fpart n (n.primeFactors \ S) = n := fpart_mul_compl hn hSP
    have hw₂ : Nat.Coprime (fpart n S) (fpart n (n.primeFactors \ S)) := fpart_coprime hSP
    have hprod : min (fpart n S) (fpart n (n.primeFactors \ S)) *
        max (fpart n S) (fpart n (n.primeFactors \ S)) = n := by
      rw [min_mul_max_eq]; exact hw₁
    have hle : min (fpart n S) (fpart n (n.primeFactors \ S)) ≤
        max (fpart n S) (fpart n (n.primeFactors \ S)) := min_le_max
    have hcop : Nat.Coprime (min (fpart n S) (fpart n (n.primeFactors \ S)))
        (max (fpart n S) (fpart n (n.primeFactors \ S))) := coprime_min_max hw₂
    have hpos1 : 0 < fpart n S := fpart_pos hSP
    have hpos2 : 0 < fpart n (n.primeFactors \ S) := fpart_pos hcompl
    have hb1 : fpart n S ≤ n := by
      calc fpart n S = fpart n S * 1 := by ring
        _ ≤ fpart n S * fpart n (n.primeFactors \ S) := Nat.mul_le_mul_left _ hpos2
        _ = n := hw₁
    have hb2 : fpart n (n.primeFactors \ S) ≤ n := by
      calc fpart n (n.primeFactors \ S) = fpart n (n.primeFactors \ S) * 1 := by ring
        _ ≤ fpart n (n.primeFactors \ S) * fpart n S := Nat.mul_le_mul_left _ hpos1
        _ = n := by rw [mul_comm]; exact hw₁
    have hbox1 : min (fpart n S) (fpart n (n.primeFactors \ S)) < n + 1 := by omega
    have hbox2 : max (fpart n S) (fpart n (n.primeFactors \ S)) < n + 1 := by omega
    show (min (fpart n S) (fpart n (n.primeFactors \ S)),
        max (fpart n S) (fpart n (n.primeFactors \ S))) ∈ factorPairs n
    rw [factorPairs]
    exact Finset.mem_filter.mpr
      ⟨Finset.mem_product.mpr ⟨by rw [Finset.mem_range]; exact hbox1,
        by rw [Finset.mem_range]; exact hbox2⟩, hle, hprod, hcop⟩
  have hcard : ((n.primeFactors.erase p₀).powerset).card = 2 ^ (n.primeFactors.card - 1) := by
    rw [Finset.card_powerset, Finset.card_erase_of_mem hp₀]
  calc 2 ^ (n.primeFactors.card - 1)
      = ((n.primeFactors.erase p₀).powerset).card := hcard.symm
    _ = (((n.primeFactors.erase p₀).powerset).image (fun S : Finset ℕ =>
          (min (fpart n S) (fpart n (n.primeFactors \ S)),
            max (fpart n S) (fpart n (n.primeFactors \ S))))).card :=
        (Finset.card_image_of_injOn hGinj).symm
    _ ≤ (factorPairs n).card := Finset.card_le_card (fun x hx => by
        obtain ⟨S, hS, rfl⟩ := Finset.mem_image.mp hx
        exact hGmem S hS)

/-! ## §5. The boundary-form lower bound -/

/-- **A343099 boundary-form lower bound**: for `n ≡ 3 (mod 8)`, `n > 1`, the
`2^(ω n - 1)` boundary forms attached to the coprime factorisations of `n` are
distinct reduced primitive forms of discriminant `-n`. -/
theorem boundaryFormLowerBound : BoundaryFormLowerBound := by
  intro n hn8 hn1
  have hn3 : 3 ≤ n := by omega
  have hmem : ∀ p ∈ factorPairs n, gForm p.1 p.2 ∈ reducedPrimFormTriples n := by
    intro p hp
    simp only [factorPairs, mem_filter, mem_product, mem_range] at hp
    obtain ⟨-, hle, huv, hcop⟩ := hp
    have hu : 0 < p.1 := by nlinarith
    have hv : 0 < p.2 := by nlinarith
    exact gForm_mem hn8 huv hcop hu hv hle
  have hinj : Set.InjOn (fun p : ℕ × ℕ => gForm p.1 p.2) ↑(factorPairs n) := by
    intro p hp q hq hpq
    exact gForm_inj hn8 hp hq hpq
  have hsub : (factorPairs n).card ≤ (reducedPrimFormTriples n).card := by
    calc (factorPairs n).card
        = ((factorPairs n).image (fun p : ℕ × ℕ => gForm p.1 p.2)).card :=
          (Finset.card_image_of_injOn hinj).symm
      _ ≤ (reducedPrimFormTriples n).card := Finset.card_le_card (fun x hx => by
          obtain ⟨p, hp, rfl⟩ := Finset.mem_image.mp hx
          exact hmem p hp)
  show 2 ^ (n.primeFactors.card - 1) ≤ hPrim n
  rw [hPrim]
  exact le_trans (factorPairs_lower hn8) hsub

end A343099.Boundary

#print axioms A343099.Boundary.boundaryFormLowerBound
#print axioms A343099.Boundary.factorPairs_lower
