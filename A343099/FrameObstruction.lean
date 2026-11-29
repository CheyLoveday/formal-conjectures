import A343099.InteriorReduction

/-!
# An obstruction to the Gram/frame ("complement lattice") construction

Every attempt to produce a three-square representation of `n` from a reduced
form `(a,b,c)` of discriminant `-n = b² - 4ac` by the complement-lattice method
goes through a pair `u w : ℤ³` with Gram matrix `[[2a,b],[b,2c]]`; then
`v = u × w` satisfies `|v|² = |u|²|w|² - (u·w)² = 4ac - b² = n`, and `v` is
primitive exactly when `u × w` is primitive (which is what makes `u, w` a
basis of `v^⊥` and the halved form of `v^⊥` equal to `(a,b,c)`).

This file proves a general arithmetic obstruction: if `a ≡ 2 (mod 3)`,
`3 ∣ b` and `3 ∣ c`, then **every** solution of the Gram system has `3 ∣ u × w`
coordinatewise, so the cross product is never primitive.

Proof, mod 3: `2c ≡ 0` and `w·w ≡ 0` force either `w ≡ 0`, or every `wᵢ ≢ 0`;
in the second case `2a ≡ 1` forces `u` to have exactly one nonzero residue, so
`u·w ≢ 0`, contradicting `b ≡ 0`.  The kernel check `aux_mod3` below is the
finite statement; the companion with `u·u ≡ 2` is *false* (`sharp`), so
`a ≡ 2 (mod 3)` is exactly the right hypothesis.

Concrete instance: the strictly interior reduced form `(5,3,9)` of discriminant
`-171` (`4·5·9 - 3² = 171`, `|3| < 5 < 9`) satisfies `5 ≡ 2`, `3 ≡ 0`,
`9 ≡ 0 (mod 3)`, so it admits no primitive frame at all.  This matches the
numerical fact that the class of `(5,±3,9)` is the halved-complement class of
no primitive representation of `171` (whose primitive representations are
`(1,1,13)`, `(5,5,11)`, `(1,7,11)` up to signs and permutation, with complement
classes `(1,1,43)`, `(1,1,43)`, `(7,5,7)`).
-/

namespace A343099.Refute

/-- Squared norm of an integer vector. -/
def norm2 (u : ℤ × ℤ × ℤ) : ℤ := u.1 ^ 2 + u.2.1 ^ 2 + u.2.2 ^ 2

/-- Dot product of integer vectors. -/
def dot (u w : ℤ × ℤ × ℤ) : ℤ := u.1 * w.1 + u.2.1 * w.2.1 + u.2.2 * w.2.2

/-- Cross product of integer vectors. -/
def cross (u w : ℤ × ℤ × ℤ) : ℤ × ℤ × ℤ :=
  (u.2.1 * w.2.2 - u.2.2 * w.2.1, u.2.2 * w.1 - u.1 * w.2.2, u.1 * w.2.1 - u.2.1 * w.1)

/-- The mod-3 core: `u·u = 1`, `w·w = 0`, `u·w = 0` over `ZMod 3` forces `u × w = 0`. -/
lemma aux_mod3 : ∀ u₁ u₂ u₃ w₁ w₂ w₃ : ZMod 3,
    u₁ ^ 2 + u₂ ^ 2 + u₃ ^ 2 = 1 → w₁ ^ 2 + w₂ ^ 2 + w₃ ^ 2 = 0 →
    u₁ * w₁ + u₂ * w₂ + u₃ * w₃ = 0 →
    (u₂ * w₃ - u₃ * w₂ = 0 ∧ u₃ * w₁ - u₁ * w₃ = 0 ∧ u₁ * w₂ - u₂ * w₁ = 0) := by
  decide

/-- The companion statement with `u·u = 2` fails: `a ≡ 2 (mod 3)` cannot be
replaced by `a ≡ 1 (mod 3)` in the obstruction. -/
lemma sharp : ∃ u₁ u₂ u₃ w₁ w₂ w₃ : ZMod 3,
    u₁ ^ 2 + u₂ ^ 2 + u₃ ^ 2 = 2 ∧ w₁ ^ 2 + w₂ ^ 2 + w₃ ^ 2 = 0 ∧
      u₁ * w₁ + u₂ * w₂ + u₃ * w₃ = 0 ∧
      (u₂ * w₃ - u₃ * w₂ ≠ 0 ∨ u₃ * w₁ - u₁ * w₃ ≠ 0 ∨ u₁ * w₂ - u₂ * w₁ ≠ 0) := by
  decide

/-- Casting a residue: `x % 3 = r` with `r` a residue in `[0,3)` gives the
corresponding `ZMod 3` element. -/
lemma int_cast_eq_of_emod (x r : ℤ) (h : x % 3 = r) (hr : r % 3 = r) :
    ((x : ZMod 3)) = ((r : ℤ) : ZMod 3) := by
  rw [ZMod.intCast_eq_intCast_iff']
  have h' : x % ((3 : ℕ) : ℤ) = r := h
  have h2 : r % ((3 : ℕ) : ℤ) = r := hr
  rw [h', h2]

/-- **General obstruction.**  If `a ≡ 2`, `b ≡ 0`, `c ≡ 0 (mod 3)` then any pair
with Gram matrix `[[2a,b],[b,2c]]` has cross product divisible by `3`
coordinatewise. -/
theorem three_dvd_cross {a b c : ℤ} (ha : a % 3 = 2) (hb : b % 3 = 0) (hc : c % 3 = 0)
    {u w : ℤ × ℤ × ℤ} (hu : norm2 u = 2 * a) (hw : norm2 w = 2 * c) (huw : dot u w = b) :
    (3 : ℤ) ∣ (cross u w).1 ∧ (3 : ℤ) ∣ (cross u w).2.1 ∧ (3 : ℤ) ∣ (cross u w).2.2 := by
  have ha3 : ((a : ZMod 3)) = ((2 : ℤ) : ZMod 3) := int_cast_eq_of_emod a 2 ha (by norm_num)
  have hb3 : ((b : ZMod 3)) = ((0 : ℤ) : ZMod 3) := int_cast_eq_of_emod b 0 hb (by norm_num)
  have hc3 : ((c : ZMod 3)) = ((0 : ℤ) : ZMod 3) := int_cast_eq_of_emod c 0 hc (by norm_num)
  have hu' : ((u.1 : ZMod 3)) ^ 2 + ((u.2.1 : ZMod 3)) ^ 2 + ((u.2.2 : ZMod 3)) ^ 2
      = ((2 : ZMod 3)) * ((a : ZMod 3)) := by
    have h := congrArg (fun t : ℤ => (t : ZMod 3)) hu
    simp only [norm2] at h
    push_cast at h
    exact h
  have hw' : ((w.1 : ZMod 3)) ^ 2 + ((w.2.1 : ZMod 3)) ^ 2 + ((w.2.2 : ZMod 3)) ^ 2
      = ((2 : ZMod 3)) * ((c : ZMod 3)) := by
    have h := congrArg (fun t : ℤ => (t : ZMod 3)) hw
    simp only [norm2] at h
    push_cast at h
    exact h
  have huw' : ((u.1 : ZMod 3)) * ((w.1 : ZMod 3)) + ((u.2.1 : ZMod 3)) * ((w.2.1 : ZMod 3))
      + ((u.2.2 : ZMod 3)) * ((w.2.2 : ZMod 3)) = ((b : ZMod 3)) := by
    have h := congrArg (fun t : ℤ => (t : ZMod 3)) huw
    simp only [dot] at h
    push_cast at h
    exact h
  have h1 : ((u.1 : ZMod 3)) ^ 2 + ((u.2.1 : ZMod 3)) ^ 2 + ((u.2.2 : ZMod 3)) ^ 2 = 1 := by
    rw [hu', ha3]; decide
  have h2 : ((w.1 : ZMod 3)) ^ 2 + ((w.2.1 : ZMod 3)) ^ 2 + ((w.2.2 : ZMod 3)) ^ 2 = 0 := by
    rw [hw', hc3]; decide
  have h3 : ((u.1 : ZMod 3)) * ((w.1 : ZMod 3)) + ((u.2.1 : ZMod 3)) * ((w.2.1 : ZMod 3))
      + ((u.2.2 : ZMod 3)) * ((w.2.2 : ZMod 3)) = 0 := by
    rw [huw', hb3]
    decide
  obtain ⟨e1, e2, e3⟩ := aux_mod3 _ _ _ _ _ _ h1 h2 h3
  have c1 : ((cross u w).1 : ZMod 3) = 0 := by
    simp only [cross]; push_cast; exact e1
  have c2 : ((cross u w).2.1 : ZMod 3) = 0 := by
    simp only [cross]; push_cast; exact e2
  have c3 : ((cross u w).2.2 : ZMod 3) = 0 := by
    simp only [cross]; push_cast; exact e3
  exact ⟨(ZMod.intCast_zmod_eq_zero_iff_dvd (cross u w).1 3).mp c1,
    (ZMod.intCast_zmod_eq_zero_iff_dvd (cross u w).2.1 3).mp c2,
    (ZMod.intCast_zmod_eq_zero_iff_dvd (cross u w).2.2 3).mp c3⟩

/-- A *primitive frame* for `(a,b,c)`: a pair with Gram matrix `[[2a,b],[b,2c]]`
whose cross product is primitive, i.e. a basis of the orthogonal complement of a
primitive `v = u × w` with `|v|² = 4ac - b²`. -/
def PrimitiveFrame (a b c : ℤ) (u w : ℤ × ℤ × ℤ) : Prop :=
  norm2 u = 2 * a ∧ norm2 w = 2 * c ∧ dot u w = b ∧
    (cross u w).1.gcd ((cross u w).2.1.gcd (cross u w).2.2) = 1

/-- **Obstruction, final form.**  `a ≡ 2`, `b ≡ 0`, `c ≡ 0 (mod 3)` rule out
primitive frames entirely. -/
theorem no_primitiveFrame_of_mod3 {a b c : ℤ} (ha : a % 3 = 2) (hb : b % 3 = 0)
    (hc : c % 3 = 0) (u w : ℤ × ℤ × ℤ) : ¬ PrimitiveFrame a b c u w := by
  rintro ⟨hu, hw, huw, hgcd⟩
  have h := three_dvd_cross ha hb hc hu hw huw
  have h1 : ((3 : ℕ) : ℤ) ∣ (cross u w).1 := h.1
  have h2 : ((3 : ℕ) : ℤ) ∣ (((cross u w).2.1.gcd (cross u w).2.2 : ℕ) : ℤ) :=
    Int.natCast_dvd_natCast.mpr (Int.dvd_gcd h.2.1 h.2.2)
  have hdvd : (3 : ℕ) ∣ (cross u w).1.gcd ((cross u w).2.1.gcd (cross u w).2.2) :=
    Int.dvd_gcd h1 h2
  rw [hgcd] at hdvd
  norm_num at hdvd

/-- **The `n = 171` obstruction.**  The strictly interior reduced form `(5,3,9)`
of discriminant `-171` admits no primitive frame. -/
theorem no_primitiveFrame_171 (u w : ℤ × ℤ × ℤ) : ¬ PrimitiveFrame 5 3 9 u w :=
  no_primitiveFrame_of_mod3 (by decide) (by decide) (by decide) u w

/-- `(5,3,9)` really is a strictly interior reduced form of discriminant `-171`. -/
theorem form_5_3_9_data : (3 : ℤ) ^ 2 - 4 * 5 * 9 = -(171 : ℤ) ∧ |(3 : ℤ)| < 5 ∧ (5 : ℤ) < 9 ∧
    Nat.gcd 5 (Nat.gcd 3 9) = 1 := by
  refine ⟨by norm_num, by norm_num, by norm_num, by decide⟩

/-- The target's conclusion holds at `n = 171`: `171 = 1² + 7² + 11²`. -/
theorem witness_171 :
    ∃ x y z : ℕ, 0 < x ∧ x < y ∧ y < z ∧ Odd x ∧ Odd y ∧ Odd z ∧ x ^ 2 + y ^ 2 + z ^ 2 = 171 :=
  ⟨1, 7, 11, by decide, by decide, by decide, by decide, by decide, by decide, by norm_num⟩

end A343099.Refute

#print axioms A343099.Refute.aux_mod3
#print axioms A343099.Refute.sharp
#print axioms A343099.Refute.three_dvd_cross
#print axioms A343099.Refute.no_primitiveFrame_of_mod3
#print axioms A343099.Refute.no_primitiveFrame_171
