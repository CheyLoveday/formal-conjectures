import A343099.Structural

/-!
# A343099 / OneSidedGauss: the sign-rotation families are free (orbit size exactly 24)

`OneSidedGauss : ∀ n, n % 8 = 3 → 3 < n → 24 * hPrim n ≤ r3prim n`.

The previous audit (`.ultramath/smx1cqt41/m3/OneSidedGaussAudit.lean`) proved that
sign changes and cyclic rotations of a primitive three-square representation are
again primitive representations, and left open `FamInjClaim`: that the 24 maps
`(k, b) ↦ signOf b * v ∘ rot k` are *injective*, i.e. that the group
`C₃ × (Z/2)³` acts freely, so that every family really has 24 elements.

This file proves that claim (`fam_inj`), derives `(famSet v).card = 24`, and
hence proves

`GaussFormSelection → OneSidedGauss`

where `GaussFormSelection` is the single residual statement (one primitive
representation per reduced primitive form of discriminant `-n`, with pairwise
disjoint 24-element families).  What is left unsolved is precisely Gauss's
correspondence between reduced forms of discriminant `-n` and such families; the
combinatorial bookkeeping around it is complete.

Sections 0-4 are copied verbatim (with credit) from the audit file above, which
in turn copies its definitions from `.ultramath/smx1bfw0y/m1/Structural.lean`.
The definitions are the ones in `A343099/Structural.lean` verbatim, so the
bridge `A343099Audit.hPrim = A343099.hPrim` is `rfl` (see section 6).
-/

namespace A343099Audit

open Finset

/-! ## 0. Definitions (verbatim from m1 `Structural.lean`) -/

/-- Reduced primitive positive-definite forms `aX²+bXY+cY²` of discriminant `-n`,
as triples `(a,b,c)`. -/
def reducedPrimFormTriples (n : ℕ) : Finset (ℤ × ℤ × ℤ) :=
  ((Icc (1 : ℤ) (n : ℤ)) ×ˢ ((Icc (-(n : ℤ)) (n : ℤ)) ×ˢ
      (Icc (1 : ℤ) (n : ℤ)))).filter
    fun t => t.2.1 ^ 2 - 4 * t.1 * t.2.2 = -(n : ℤ) ∧
      |t.2.1| ≤ t.1 ∧ t.1 ≤ t.2.2 ∧
      (t.1 = |t.2.1| → 0 ≤ t.2.1) ∧ (t.1 = t.2.2 → 0 ≤ t.2.1) ∧
      Int.gcd t.1 (Int.gcd t.2.1 t.2.2) = 1

/-- Number of reduced primitive positive-definite forms of discriminant `-n`. -/
def hPrim (n : ℕ) : ℕ := (reducedPrimFormTriples n).card

/-- Primitive integer triples representing `n` as a sum of three squares. -/
def primRepTriples (n : ℕ) : Finset (ℤ × ℤ × ℤ) :=
  ((Icc (-(n : ℤ)) (n : ℤ)) ×ˢ ((Icc (-(n : ℤ)) (n : ℤ)) ×ˢ
      (Icc (-(n : ℤ)) (n : ℤ)))).filter
    fun t => t.1 ^ 2 + t.2.1 ^ 2 + t.2.2 ^ 2 = (n : ℤ) ∧
      Int.gcd t.1 (Int.gcd t.2.1 t.2.2) = 1

/-- Number of primitive representations of `n` as a sum of three squares. -/
def r3prim (n : ℕ) : ℕ := (primRepTriples n).card

/-- **One-sided Gauss**: `24 * hPrim n ≤ r3prim n` for `n ≡ 3 (mod 8)`, `n > 3`. -/
def OneSidedGauss : Prop := ∀ n : ℕ, n % 8 = 3 → 3 < n → 24 * hPrim n ≤ r3prim n

/-! ## 1. Extraction lemmas -/

lemma prim_sum_sq {n : ℕ} {t : ℤ × ℤ × ℤ} (h : t ∈ primRepTriples n) :
    t.1 ^ 2 + t.2.1 ^ 2 + t.2.2 ^ 2 = (n : ℤ) := by
  simp only [primRepTriples, mem_filter] at h
  exact h.2.1

lemma prim_gcd {n : ℕ} {t : ℤ × ℤ × ℤ} (h : t ∈ primRepTriples n) :
    Int.gcd t.1 (Int.gcd t.2.1 t.2.2) = 1 := by
  simp only [primRepTriples, mem_filter] at h
  exact h.2.2

lemma prim_abs_le {n : ℕ} {t : ℤ × ℤ × ℤ} (h : t ∈ primRepTriples n) :
    |t.1| ≤ (n : ℤ) ∧ |t.2.1| ≤ (n : ℤ) ∧ |t.2.2| ≤ (n : ℤ) := by
  simp only [primRepTriples, mem_filter, mem_product, mem_Icc] at h
  obtain ⟨⟨h1, h2, h3⟩, -⟩ := h
  exact ⟨abs_le.mpr ⟨h1.1, h1.2⟩, abs_le.mpr ⟨h2.1, h2.2⟩, abs_le.mpr ⟨h3.1, h3.2⟩⟩

lemma reduced_disc {n : ℕ} {t : ℤ × ℤ × ℤ} (h : t ∈ reducedPrimFormTriples n) :
    t.2.1 ^ 2 - 4 * t.1 * t.2.2 = -(n : ℤ) := by
  simp only [reducedPrimFormTriples, mem_filter] at h
  exact h.2.1

lemma reduced_abs_le {n : ℕ} {t : ℤ × ℤ × ℤ} (h : t ∈ reducedPrimFormTriples n) :
    |t.2.1| ≤ t.1 ∧ t.1 ≤ t.2.2 := by
  simp only [reducedPrimFormTriples, mem_filter] at h
  exact ⟨h.2.2.1, h.2.2.2.1⟩

lemma reduced_gcd {n : ℕ} {t : ℤ × ℤ × ℤ} (h : t ∈ reducedPrimFormTriples n) :
    Int.gcd t.1 (Int.gcd t.2.1 t.2.2) = 1 := by
  simp only [reducedPrimFormTriples, mem_filter] at h
  exact h.2.2.2.2.2.2

/-! ## 2. The finite box in `reducedPrimFormTriples` loses no reduced form

`hPrim` counts reduced primitive forms inside the finite box `1 ≤ a ≤ n`,
`|b| ≤ n`, `1 ≤ c ≤ n`.  Every reduced primitive form of discriminant `-n`
satisfies those bounds, so the box is complete. -/

/-- Any reduced (primitive) integral form of discriminant `-n` with `n ≥ 1` lies in
the box `1 ≤ a ≤ n`, `|b| ≤ n`, `1 ≤ c ≤ n` used by `reducedPrimFormTriples`. -/
theorem reduced_form_bounds {n : ℕ} (hn : 1 ≤ n) {a b c : ℤ}
    (hdisc : b ^ 2 - 4 * a * c = -(n : ℤ))
    (hb : |b| ≤ a) (hac : a ≤ c)
    (hgcd : Int.gcd a (Int.gcd b c) = 1) :
    1 ≤ a ∧ a ≤ (n : ℤ) ∧ -(n : ℤ) ≤ b ∧ b ≤ (n : ℤ) ∧
      1 ≤ c ∧ c ≤ (n : ℤ) := by
  have hn' : (1 : ℤ) ≤ (n : ℤ) := by exact_mod_cast hn
  have ha0 : 0 ≤ a := le_trans (abs_nonneg b) hb
  have hane : a ≠ 0 := by
    rintro rfl
    have hb0 : b = 0 := by
      have h' : |b| ≤ 0 := by simpa using hb
      exact abs_nonpos_iff.mp h'
    rw [hb0] at hdisc
    simp at hdisc
    omega
  have ha1 : 1 ≤ a := by omega
  have hn_eq : (n : ℤ) = 4 * a * c - b ^ 2 := by linarith
  have hb2 : b ^ 2 ≤ a ^ 2 := by
    have h1 := abs_le.mp hb
    nlinarith [h1.1, h1.2]
  have hc1 : 1 ≤ c := le_trans ha1 hac
  have hc0 : 0 ≤ c := by linarith
  have hbabs : |b| ≤ a := hb
  refine ⟨ha1, ?_, ?_, ?_, hc1, ?_⟩
  · -- a ≤ n = 4ac - b² ≥ 4a² - a² = 3a² ≥ a
    nlinarith [hn_eq, hb2, ha1, hc1, sq_nonneg (a - 1)]
  · -- -(n) ≤ b since |b| ≤ a ≤ n
    have h1 : |b| ≤ (n : ℤ) := by nlinarith [hn_eq, hb2, ha1, hc1]
    have h2 := abs_le.mp h1
    linarith [h2.1]
  · have h1 : |b| ≤ (n : ℤ) := by nlinarith [hn_eq, hb2, ha1, hc1]
    have h2 := abs_le.mp h1
    exact h2.2
  · -- c ≤ n since n ≥ 4ac - a² = a(4c - a) ≥ 3ac ≥ 3c ≥ c
    nlinarith [hn_eq, hb2, ha1, hc1, mul_nonneg ha0 hc0]

/-! ## 3. `hPrim` vanishes modulo `1, 2 (mod 4)` and is nonzero for `3 (mod 8)` -/

/-- There is no integral form `aX² + bXY + cY²` of discriminant `-n` when `n ≡ 1`
or `n ≡ 2 (mod 4)`, since `b² ≡ -n (mod 4)` is impossible. -/
theorem hPrim_eq_zero_of_mod_four {n : ℕ} (h : n % 4 = 1 ∨ n % 4 = 2) : hPrim n = 0 := by
  have hsq : ∀ x : ZMod 4, x ^ 2 = 0 ∨ x ^ 2 = 1 := by decide
  have hempty : reducedPrimFormTriples n = ∅ := by
    apply Finset.not_nonempty_iff_eq_empty.mp
    rintro ⟨t, ht⟩
    obtain ⟨a, b, c⟩ := t
    have hd := reduced_disc ht
    have h4 : (4 : ZMod 4) = 0 := by decide
    have hcast : ((b : ℤ) : ZMod 4) ^ 2 = -(((n : ℕ) : ZMod 4)) := by
      have h' : (((b : ℤ) ^ 2 - 4 * (a : ℤ) * (c : ℤ) : ℤ) : ZMod 4) = ((-((n : ℤ)) : ℤ) : ZMod 4) := by
        rw [hd]
      push_cast at h'
      rw [h4] at h'
      simpa using h'
    have hmod : (((n : ℕ) : ZMod 4)) = 1 ∨ (((n : ℕ) : ZMod 4)) = 2 := by
      rcases h with h | h
      · left
        have hn : n = 4 * (n / 4) + 1 := by omega
        rw [hn]
        push_cast
        rw [h4]
        ring
      · right
        have hn : n = 4 * (n / 4) + 2 := by omega
        rw [hn]
        push_cast
        rw [h4]
        ring
    rcases hsq ((b : ℤ) : ZMod 4) with h0 | h1
    · rcases hmod with hm | hm
      · rw [hm, h0] at hcast; exact absurd hcast (by decide)
      · rw [hm, h0] at hcast; exact absurd hcast (by decide)
    · rcases hmod with hm | hm
      · rw [hm, h1] at hcast; exact absurd hcast (by decide)
      · rw [hm, h1] at hcast; exact absurd hcast (by decide)
  rw [hPrim, hempty]
  rfl

/-- The boundary form `(1, 1, (n+1)/4)` is a reduced primitive form of
discriminant `-n` whenever `n ≡ 3 (mod 8)`. -/
theorem boundary_form_mem {n : ℕ} (hn : n % 8 = 3) :
    ((1 : ℤ), (1 : ℤ), (((n + 1) / 4 : ℕ) : ℤ)) ∈ reducedPrimFormTriples n := by
  have hn3 : 3 ≤ n := by omega
  have hdvd : 4 ∣ n + 1 := by omega
  obtain ⟨k, hk⟩ := hdvd
  have hkval : (n + 1) / 4 = k := by
    rw [hk]; simp
  have hk4 : (4 : ℤ) * (k : ℤ) = (n : ℤ) + 1 := by
    have : ((4 * k : ℕ) : ℤ) = ((n + 1 : ℕ) : ℤ) := by rw [hk]
    push_cast at this ⊢
    linarith
  have hk1 : 1 ≤ k := by omega
  have hkn : k ≤ n := by omega
  simp only [reducedPrimFormTriples, mem_filter, mem_product, mem_Icc, hkval]
  refine ⟨⟨⟨by norm_num, by omega⟩, ⟨by omega, by omega⟩, ⟨by omega, by omega⟩⟩, ?_⟩
  refine ⟨by push_cast; nlinarith, by norm_num, by omega, by norm_num, by omega, ?_⟩
  simp

/-- `hPrim n` is nonzero for `n ≡ 3 (mod 8)`. -/
theorem hPrim_pos_of_three_mod_eight {n : ℕ} (hn : n % 8 = 3) : 0 < hPrim n := by
  rw [hPrim]
  exact card_pos.mpr ⟨_, boundary_form_mem hn⟩

theorem one_le_hPrim_of_three_mod_eight {n : ℕ} (hn : n % 8 = 3) : 1 ≤ hPrim n :=
  hPrim_pos_of_three_mod_eight hn

/-! ## 4. Signs, cyclic rotations and the `24`-element families -/

/-- The triple as a vector over `Fin 3`. -/
def vecOf (t : ℤ × ℤ × ℤ) : Fin 3 → ℤ := ![t.1, t.2.1, t.2.2]

/-- The vector as a triple. -/
def tripleOf (v : Fin 3 → ℤ) : ℤ × ℤ × ℤ := (v 0, v 1, v 2)

/-- `±1` attached to a sign bit. -/
def signOf (b : Bool) : ℤ := if b then 1 else -1

/-- Cyclic rotation of the three coordinates. -/
def rot : Fin 3 → Fin 3 → Fin 3
  | 0, i => i
  | 1, 0 => 1
  | 1, 1 => 2
  | 1, 2 => 0
  | 2, 0 => 2
  | 2, 1 => 0
  | 2, 2 => 1

/-- The sign change `b` composed with the cyclic rotation `k`, applied to `v`. -/
def fam (v : Fin 3 → ℤ) (k : Fin 3) (b : Fin 3 → Bool) : Fin 3 → ℤ :=
  fun i => signOf (b i) * v (rot k i)

@[simp] lemma signOf_sq (b : Bool) : signOf b ^ 2 = 1 := by cases b <;> norm_num [signOf]

@[simp] lemma signOf_ne_zero (b : Bool) : signOf b ≠ 0 := by cases b <;> norm_num [signOf]

@[simp] lemma signOf_abs (b : Bool) : |signOf b| = 1 := by cases b <;> norm_num [signOf]

@[simp] lemma signOf_natAbs (b : Bool) : (signOf b).natAbs = 1 := by cases b <;> rfl

lemma signOf_inj {b b' : Bool} (h : signOf b = signOf b') : b = b' := by
  cases b <;> cases b' <;> simp [signOf] at h ⊢

@[simp] lemma rot_zero (i : Fin 3) : rot 0 i = i := by fin_cases i <;> rfl
@[simp] lemma rot_one_zero : rot 1 0 = 1 := rfl
@[simp] lemma rot_one_one : rot 1 1 = 2 := rfl
@[simp] lemma rot_one_two : rot 1 2 = 0 := rfl
@[simp] lemma rot_two_zero : rot 2 0 = 2 := rfl
@[simp] lemma rot_two_one : rot 2 1 = 0 := rfl
@[simp] lemma rot_two_two : rot 2 2 = 1 := rfl

@[simp] lemma vecOf_tripleOf (v : Fin 3 → ℤ) : vecOf (tripleOf v) = v := by
  funext i; fin_cases i <;> rfl

@[simp] lemma tripleOf_vecOf (t : ℤ × ℤ × ℤ) : tripleOf (vecOf t) = t := by
  obtain ⟨a, b, c⟩ := t; rfl

lemma abs_fam (v : Fin 3 → ℤ) (k : Fin 3) (b : Fin 3 → Bool) (i : Fin 3) :
    |fam v k b i| = |v (rot k i)| := by
  simp [fam, abs_mul]

lemma vecOf_abs_le {n : ℕ} {t : ℤ × ℤ × ℤ} (ht : t ∈ primRepTriples n) (j : Fin 3) :
    |vecOf t j| ≤ (n : ℤ) := by
  obtain ⟨h1, h2, h3⟩ := prim_abs_le ht
  fin_cases j
  · simpa [vecOf] using h1
  · simpa [vecOf] using h2
  · simpa [vecOf] using h3

/-- Signs and rotations preserve the sum of squares. -/
lemma fam_sum_sq (v : Fin 3 → ℤ) (k : Fin 3) (b : Fin 3 → Bool) :
    fam v k b 0 ^ 2 + fam v k b 1 ^ 2 + fam v k b 2 ^ 2 = v 0 ^ 2 + v 1 ^ 2 + v 2 ^ 2 := by
  fin_cases k <;> simp [fam, rot, mul_pow, signOf_sq] <;> ring

lemma gcd_rot1 (a b c : ℕ) : Nat.gcd b (Nat.gcd c a) = Nat.gcd a (Nat.gcd b c) := by
  refine Nat.dvd_antisymm ?_ ?_
  · have h1 : Nat.gcd b (Nat.gcd c a) ∣ a :=
      (Nat.gcd_dvd_right b _).trans (Nat.gcd_dvd_right c a)
    have h2 : Nat.gcd b (Nat.gcd c a) ∣ b := Nat.gcd_dvd_left b _
    have h3 : Nat.gcd b (Nat.gcd c a) ∣ c :=
      (Nat.gcd_dvd_right b _).trans (Nat.gcd_dvd_left c a)
    exact Nat.dvd_gcd h1 (Nat.dvd_gcd h2 h3)
  · have h1 : Nat.gcd a (Nat.gcd b c) ∣ a := Nat.gcd_dvd_left a _
    have h2 : Nat.gcd a (Nat.gcd b c) ∣ b :=
      (Nat.gcd_dvd_right a _).trans (Nat.gcd_dvd_left b c)
    have h3 : Nat.gcd a (Nat.gcd b c) ∣ c :=
      (Nat.gcd_dvd_right a _).trans (Nat.gcd_dvd_right b c)
    exact Nat.dvd_gcd h2 (Nat.dvd_gcd h3 h1)

lemma gcd_rot2 (a b c : ℕ) : Nat.gcd c (Nat.gcd a b) = Nat.gcd a (Nat.gcd b c) :=
  (gcd_rot1 c a b).symm

/-- Signs and rotations preserve primitivity. -/
lemma fam_gcd (v : Fin 3 → ℤ) (k : Fin 3) (b : Fin 3 → Bool) :
    Int.gcd (fam v k b 0) (Int.gcd (fam v k b 1) (fam v k b 2)) =
      Int.gcd (v 0) (Int.gcd (v 1) (v 2)) := by
  have key : ∀ i : Fin 3, (fam v k b i).natAbs = (v (rot k i)).natAbs := by
    intro i
    simp [fam, Int.natAbs_mul]
  simp only [Int.gcd_def, key]
  fin_cases k
  · rfl
  · exact gcd_rot1 _ _ _
  · exact gcd_rot2 _ _ _

/-- Sign changes and cyclic rotations of a primitive representation are primitive
representations. -/
lemma fam_prim {n : ℕ} {t : ℤ × ℤ × ℤ} (ht : t ∈ primRepTriples n) (k : Fin 3)
    (b : Fin 3 → Bool) : tripleOf (fam (vecOf t) k b) ∈ primRepTriples n := by
  have hsum := prim_sum_sq ht
  have hgcd := prim_gcd ht
  simp only [primRepTriples, mem_filter, mem_product, mem_Icc, tripleOf]
  refine ⟨⟨?_, ?_, ?_⟩, ?_, ?_⟩
  · exact abs_le.mp ((abs_fam (vecOf t) k b 0).trans_le (vecOf_abs_le ht (rot k 0)))
  · exact abs_le.mp ((abs_fam (vecOf t) k b 1).trans_le (vecOf_abs_le ht (rot k 1)))
  · exact abs_le.mp ((abs_fam (vecOf t) k b 2).trans_le (vecOf_abs_le ht (rot k 2)))
  · rw [fam_sum_sq]
    simpa [vecOf] using hsum
  · rw [fam_gcd]
    simpa [vecOf] using hgcd

/-- For `n ≡ 3 (mod 8)` every coordinate of a primitive representation of `n` is
nonzero (indeed odd). -/
lemma coord_ne_zero {n : ℕ} (hn : n % 8 = 3) {v : Fin 3 → ℤ}
    (hsum : v 0 ^ 2 + v 1 ^ 2 + v 2 ^ 2 = (n : ℤ)) (j : Fin 3) : v j ≠ 0 := by
  have hdec : ∀ a b c : ZMod 8, a ^ 2 + b ^ 2 + c ^ 2 = 3 → a ^ 2 = 1 ∧ b ^ 2 = 1 ∧ c ^ 2 = 1 := by
    decide
  have h3 : (((n : ℕ) : ZMod 8)) = 3 := by
    have hn8 : n = 8 * (n / 8) + 3 := by omega
    rw [hn8]
    push_cast
    rw [show (8 : ZMod 8) = 0 by decide]
    ring
  have hcast : (((v 0 : ℤ) : ZMod 8)) ^ 2 + (((v 1 : ℤ) : ZMod 8)) ^ 2 +
      (((v 2 : ℤ) : ZMod 8)) ^ 2 = 3 := by
    have hc : (((v 0 ^ 2 + v 1 ^ 2 + v 2 ^ 2 : ℤ) : ZMod 8)) = (((n : ℕ) : ZMod 8)) := by
      rw [hsum]
      norm_num
    push_cast at hc
    rw [h3] at hc
    simpa using hc
  obtain ⟨h0, h1, h2⟩ := hdec _ _ _ hcast
  have hne : ∀ (i : Fin 3), (((v i : ℤ) : ZMod 8)) ^ 2 = 1 → v i ≠ 0 := by
    intro i hi hv
    rw [hv] at hi
    exact absurd hi (by decide)
  fin_cases j
  · exact hne 0 h0
  · exact hne 1 h1
  · exact hne 2 h2

/-! ## 5. Freedom of the `C₃ × (Z/2)³` action: every family has exactly 24 elements -/

/-- The three absolute values of a *primitive* representation of an `n > 3` are
not all equal: if they were, the common value would divide the gcd of the
coordinates, hence be `1`, forcing `n = 3`. -/
lemma abs_not_all_equal {n : ℕ} (hn3 : 3 < n) {v : Fin 3 → ℤ}
    (hsum : v 0 ^ 2 + v 1 ^ 2 + v 2 ^ 2 = (n : ℤ))
    (hgcd : Int.gcd (v 0) (Int.gcd (v 1) (v 2)) = 1) :
    ¬ (|v 0| = |v 1| ∧ |v 1| = |v 2|) := by
  rintro ⟨h01, h12⟩
  have e01 : (v 0).natAbs = (v 1).natAbs := by
    have h := congrArg Int.natAbs h01
    simpa [Int.natAbs_abs] using h
  have e12 : (v 1).natAbs = (v 2).natAbs := by
    have h := congrArg Int.natAbs h12
    simpa [Int.natAbs_abs] using h
  have hinner : Int.gcd (v 1) (v 2) = (v 0).natAbs := by
    rw [Int.gcd_def, ← e12, ← e01, Nat.gcd_self]
  have hg : Int.gcd (v 0) (Int.gcd (v 1) (v 2)) = (v 0).natAbs := by
    rw [hinner, Int.gcd_def]
    simp [Int.natAbs_abs]
  have hone : (v 0).natAbs = 1 := by
    rw [hg] at hgcd
    exact hgcd
  have e1 : (v 1).natAbs = 1 := by rw [← e01]; exact hone
  have e2 : (v 2).natAbs = 1 := by rw [← e12, ← e01]; exact hone
  have sq : ∀ i : Fin 3, v i ^ 2 = 1 := by
    intro i
    have hi : (v i).natAbs = ((1 : ℤ)).natAbs := by
      fin_cases i
      · simpa using hone
      · simpa using e1
      · simpa using e2
    have := (Int.natAbs_eq_iff_sq_eq (a := v i) (b := (1 : ℤ))).mp hi
    simpa using this
  have h3 : (n : ℤ) = 3 := by
    have h0 := sq 0
    have h1 := sq 1
    have h2 := sq 2
    linarith
  omega

/-- Rotation injectivity: when the absolute-value pattern is not constant, the
cyclic rotation index is determined by the absolute values. -/
lemma rot_eq_of_abs_eq {v : Fin 3 → ℤ}
    (hne : ¬ (|v 0| = |v 1| ∧ |v 1| = |v 2|)) {k k' : Fin 3}
    (h : ∀ i, |v (rot k i)| = |v (rot k' i)|) : k = k' := by
  fin_cases k <;> fin_cases k' <;>
    first
      | rfl
      | (exfalso; apply hne
         have h0 := h 0
         have h1 := h 1
         simp only [rot] at h0 h1
         constructor <;> linarith [h0, h1])

/-- **The `24`-element families are strictly `24`-element.**  For `n ≡ 3 (mod 8)`
and `n > 3`, the map `(k, b) ↦ signOf b * v ∘ rot k` from
`Fin 3 × (Fin 3 → Bool)` to `ℤ³` is injective on primitive representations of `n`:
the group `C₃ × (Z/2)³` of order `24` acts freely. -/
theorem fam_inj {n : ℕ} (hn : n % 8 = 3) (hn3 : 3 < n) {v : Fin 3 → ℤ}
    (hsum : v 0 ^ 2 + v 1 ^ 2 + v 2 ^ 2 = (n : ℤ))
    (hgcd : Int.gcd (v 0) (Int.gcd (v 1) (v 2)) = 1)
    (k k' : Fin 3) (b b' : Fin 3 → Bool) (h : fam v k b = fam v k' b') :
    k = k' ∧ b = b' := by
  have hne := abs_not_all_equal hn3 hsum hgcd
  have habs : ∀ i, |v (rot k i)| = |v (rot k' i)| := by
    intro i
    have hh : signOf (b i) * v (rot k i) = signOf (b' i) * v (rot k' i) := congrFun h i
    calc |v (rot k i)| = |signOf (b i) * v (rot k i)| := by simp
      _ = |signOf (b' i) * v (rot k' i)| := by rw [hh]
      _ = |v (rot k' i)| := by simp
  have hk : k = k' := rot_eq_of_abs_eq hne habs
  subst hk
  refine ⟨rfl, ?_⟩
  funext i
  apply signOf_inj
  have hi : signOf (b i) * v (rot k i) = signOf (b' i) * v (rot k i) := congrFun h i
  exact mul_right_cancel₀ (coord_ne_zero hn hsum (rot k i)) hi

/-- The set of `24` sign/rotation images of a vector. -/
def famSet (v : Fin 3 → ℤ) : Finset (ℤ × ℤ × ℤ) :=
  (univ : Finset (Fin 3 × (Fin 3 → Bool))).image fun p => tripleOf (fam v p.1 p.2)

/-- Each family really has `24` elements. -/
theorem famSet_card {n : ℕ} (hn : n % 8 = 3) (hn3 : 3 < n) {v : Fin 3 → ℤ}
    (hv : tripleOf v ∈ primRepTriples n) : (famSet v).card = 24 := by
  have hsum : v 0 ^ 2 + v 1 ^ 2 + v 2 ^ 2 = (n : ℤ) := by
    have h := prim_sum_sq hv
    simpa [tripleOf] using h
  have hg : Int.gcd (v 0) (Int.gcd (v 1) (v 2)) = 1 := by
    have h := prim_gcd hv
    simpa [tripleOf] using h
  have hinj : Function.Injective
      (fun p : Fin 3 × (Fin 3 → Bool) => tripleOf (fam v p.1 p.2)) := by
    rintro ⟨k, b⟩ ⟨k', b'⟩ hpq
    have hfam : fam v k b = fam v k' b' := by
      have h := congrArg vecOf hpq
      simpa using h
    obtain ⟨rfl, rfl⟩ := fam_inj hn hn3 hsum hg k k' b b' hfam
    rfl
  rw [famSet, Finset.card_image_of_injective _ hinj, Finset.card_univ]
  simp [Fintype.card_prod, Fintype.card_fun]

/-! ## 6. What is left: Gauss's selection, and the reduction to `OneSidedGauss` -/

/-- **Residual hypothesis (Gauss's three-square selection, one-sided form).**
For `n ≡ 3 (mod 8)`, `n > 3`, one primitive representation of `n` per reduced
primitive form of discriminant `-n`, whose `24`-element sign/rotation families are
pairwise disjoint.  This is the still-unproved half of Gauss's correspondence;
everything else on this route is proved. -/
def GaussFormSelection : Prop :=
  ∀ n : ℕ, n % 8 = 3 → 3 < n →
    ∃ φ : (ℤ × ℤ × ℤ) → Fin 3 → ℤ,
      (∀ t ∈ reducedPrimFormTriples n, tripleOf (φ t) ∈ primRepTriples n) ∧
      (∀ t ∈ reducedPrimFormTriples n, ∀ t' ∈ reducedPrimFormTriples n, t ≠ t' →
        Disjoint (famSet (φ t)) (famSet (φ t')))

set_option maxHeartbeats 2000000 in
/-- **`GaussFormSelection` implies one-sided Gauss:** `24 * hPrim n ≤ r3prim n`.
The `24` is exactly the orbit size, so no slack is used. -/
theorem oneSidedGauss_of_gaussFormSelection (hsel : GaussFormSelection) : OneSidedGauss := by
  intro n hn hn3
  obtain ⟨φ, hmem, hdisj⟩ := hsel n hn hn3
  set F := reducedPrimFormTriples n with hF
  have hcard : ∀ t ∈ F.attach, (famSet (φ t.1)).card = 24 := by
    intro t _
    exact famSet_card hn hn3 (hmem t.1 t.2)
  have hPD : (F.attach : Set {x // x ∈ F}).PairwiseDisjoint (fun t => famSet (φ t.1)) := by
    intro t _ t' _ hne
    exact hdisj t.1 t.2 t'.1 t'.2 (fun h => hne (Subtype.ext h))
  have hsub : (F.attach.biUnion fun t => famSet (φ t.1)) ⊆ primRepTriples n := by
    intro x hx
    obtain ⟨t, ht, hxt⟩ := Finset.mem_biUnion.mp hx
    obtain ⟨⟨k, b⟩, -, rfl⟩ := Finset.mem_image.mp hxt
    simpa using fam_prim (hmem t.1 t.2) k b
  have hU := Finset.card_biUnion (s := F.attach) (t := fun t => famSet (φ t.1)) hPD
  have hU24 : (F.attach.biUnion fun t => famSet (φ t.1)).card = 24 * F.card := by
    rw [hU, Finset.sum_congr rfl (fun t (ht : t ∈ F.attach) => hcard t ht)]
    simp [Finset.card_attach, Nat.mul_comm]
  have hle : 24 * F.card ≤ (primRepTriples n).card := by
    rw [← hU24]
    exact Finset.card_le_card hsub
  rw [hF] at hle
  simpa [hPrim, r3prim] using hle

/-! ## 7. The inequality is sharp, and `3 < n` cannot be dropped -/

set_option maxRecDepth 100000 in
/-- `n = 3` is the only obstruction to the `24`-orbit structure: `hPrim 3 = 1` but
`r3prim 3 = 8`, so `24 * hPrim 3 = 24 > 8 = r3prim 3`.  The hypothesis `3 < n`
in `OneSidedGauss` is therefore essential, not cosmetic. -/
theorem one_sided_gauss_fails_at_three : r3prim 3 = 8 ∧ hPrim 3 = 1 := by
  have h1 : hPrim 3 = 1 := by decide
  have h2 : r3prim 3 = 8 := by decide
  exact ⟨h2, h1⟩

set_option maxRecDepth 200000 in
/-- At `n = 11` the inequality `24 * hPrim n ≤ r3prim n` is an equality, so the
constant `24` in `OneSidedGauss` cannot be improved and any proof of it must be
sharp at `n = 11`. -/
theorem one_sided_gauss_tight_at_eleven : hPrim 11 = 1 ∧ r3prim 11 = 24 := by
  have h1 : hPrim 11 = 1 := by decide
  have h2 : r3prim 11 = 24 := by decide
  exact ⟨h1, h2⟩

#print axioms A343099Audit.fam_inj
#print axioms A343099Audit.famSet_card
#print axioms A343099Audit.oneSidedGauss_of_gaussFormSelection
#print axioms A343099Audit.one_sided_gauss_fails_at_three
#print axioms A343099Audit.one_sided_gauss_tight_at_eleven

end A343099Audit

/-! ## 8. Bridge to the project's own definitions

`A343099/Structural.lean` defines `reducedPrimFormTriples`, `hPrim`,
`primRepTriples`, `r3prim`, `OneSidedGauss` by literally the same expressions, so
the copies used above are definitionally equal to the project's; the transfer is
`rfl` and is checked by Lean below. -/

namespace A343099

set_option maxRecDepth 100000 in
example (n : ℕ) : A343099Audit.hPrim n = hPrim n := rfl
set_option maxRecDepth 100000 in
example (n : ℕ) : A343099Audit.r3prim n = r3prim n := rfl

/-- One-sided Gauss for the project's own `A343099.OneSidedGauss`, from Gauss's
selection hypothesis (phrased with the definitionally identical copies). -/
theorem oneSidedGauss_of_gaussFormSelection (h : A343099Audit.GaussFormSelection) :
    OneSidedGauss :=
  A343099Audit.oneSidedGauss_of_gaussFormSelection h

#print axioms A343099.oneSidedGauss_of_gaussFormSelection

end A343099
