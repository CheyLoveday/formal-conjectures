import A343099.Basic

/-!
# A343099 — Direction (2): the root-pair count bound

This module proves, from scratch, the arithmetic core of the `RootPairCountBound`
interface of the structural argument for A343099:

* every positive coprime solution `2a² + b² = n` yields the root `x = b·a⁻¹` of
  `x² ≡ -2 (mod n)`;
* two solutions whose roots are equal or opposite must coincide (an explicit
  two-solution identity `(bb' - 2aa')² + 2(ab' + a'b)² = n²` rules out the
  opposite case);
* the roots of `x² = -2` in `ZMod n` split into the pairs `{x, -x}`, so their
  number is twice the number of canonical representatives `x` with
  `x.val ≤ (-x).val`;
* for odd `n` the number of roots is at most `2 ^ ω(n)`: reduce modulo each
  prime power by the Chinese remainder theorem, and note that a root modulo
  `p ^ k` is determined by its reduction modulo `p` because `p` cannot divide
  `y + y'` when `y, y'` are roots modulo `p`;
* hence the number of solutions is at most `2 ^ (ω(n) - 1)`.

All results are stated for the literal copy of `repeatedCoordSolutions` /
`nCount` used in the structural interface (`.ultramath/smx1bfw0y/m1/Structural.lean`),
reproduced below verbatim under the suffix `M` to avoid a name clash.
-/

namespace A343099.Root

open Finset

/-! ## The counting function (verbatim copy of the structural interface) -/

/-- Positive coprime solutions of `2a² + b² = n`.  This is the definition of
`A343099.repeatedCoordSolutions` from `.ultramath/smx1bfw0y/m1/Structural.lean`. -/
def repeatedCoordSolutionsM (n : ℕ) : Finset (ℕ × ℕ) :=
  ((range (n + 1)) ×ˢ (range (n + 1))).filter
    fun p => 0 < p.1 ∧ 0 < p.2 ∧ 2 * p.1 ^ 2 + p.2 ^ 2 = n ∧ p.1.Coprime p.2

/-- Number of positive coprime solutions of `2a² + b² = n`. -/
def nCountM (n : ℕ) : ℕ := (repeatedCoordSolutionsM n).card

lemma mem_repeatedCoordSolutionsM {n : ℕ} {p : ℕ × ℕ} :
    p ∈ repeatedCoordSolutionsM n ↔
      0 < p.1 ∧ 0 < p.2 ∧ 2 * p.1 ^ 2 + p.2 ^ 2 = n ∧ p.1.Coprime p.2 := by
  constructor
  · intro h
    simp only [repeatedCoordSolutionsM, mem_filter, mem_product, mem_range] at h
    exact h.2
  · rintro ⟨h1, h2, h3, h4⟩
    have hle : p.1 < n + 1 ∧ p.2 < n + 1 := by
      constructor <;> nlinarith [h1, h2, h3]
    simp only [repeatedCoordSolutionsM, mem_filter, mem_product, mem_range]
    exact ⟨hle, h1, h2, h3, h4⟩

/-! ## From a solution to a root of `x² = -2` -/

/-- `a` is coprime to `n = 2a² + b²` whenever `a` is coprime to `b`. -/
lemma coprime_right_of_solution {a b n : ℕ} (hn : 2 * a ^ 2 + b ^ 2 = n)
    (h : a.Coprime b) : a.Coprime n := by
  have hb : a.Coprime (b ^ 2) := h.pow_right 2
  have h1 : a.Coprime (b ^ 2 + a * (2 * a)) :=
    (Nat.coprime_add_mul_left_right a (b ^ 2) (2 * a)).mpr hb
  rwa [show b ^ 2 + a * (2 * a) = 2 * a ^ 2 + b ^ 2 by ring, hn] at h1

/-- The root `b · a⁻¹` of `x² = -2` modulo `n` attached to `2a² + b² = n`. -/
noncomputable def rootOf (n a b : ℕ) (h : a.Coprime n) : ZMod n :=
  (b : ZMod n) * ↑((ZMod.unitOfCoprime a h)⁻¹)

lemma rootOf_mul_left {n a b : ℕ} (h : a.Coprime n) :
    rootOf n a b h * (a : ZMod n) = (b : ZMod n) := by
  have hu : ((ZMod.unitOfCoprime a h : (ZMod n)ˣ) : ZMod n) = (a : ZMod n) :=
    ZMod.coe_unitOfCoprime a h
  rw [rootOf, mul_assoc, ← hu, Units.inv_mul]; simp

lemma rootOf_sq {n a b : ℕ} (hn : 2 * a ^ 2 + b ^ 2 = n) (h : a.Coprime n) :
    rootOf n a b h ^ 2 = -2 := by
  have hb2 : ((b : ZMod n)) ^ 2 = -2 * ((a : ZMod n)) ^ 2 := by
    have hcast : ((2 * a ^ 2 + b ^ 2 : ℕ) : ZMod n) = 0 := by
      rw [hn]; exact ZMod.natCast_self n
    push_cast at hcast
    linear_combination hcast
  have hau : IsUnit ((a : ZMod n)) := ⟨ZMod.unitOfCoprime a h, ZMod.coe_unitOfCoprime a h⟩
  have key : ((a : ZMod n)) ^ 2 * rootOf n a b h ^ 2 = ((a : ZMod n)) ^ 2 * (-2) := by
    have h2 : (rootOf n a b h * (a : ZMod n)) ^ 2 = -2 * ((a : ZMod n)) ^ 2 := by
      rw [rootOf_mul_left]; exact hb2
    rw [mul_pow] at h2
    linear_combination h2
  exact IsUnit.mul_left_cancel (hau.pow 2) key

/-! ## Injectivity on roots and on opposite roots -/

/-- Two solutions with the same root coincide. -/
lemma rootOf_inj {n a b a' b' : ℕ}
    (h : 2 * a ^ 2 + b ^ 2 = n) (hc : a.Coprime b)
    (h' : 2 * a' ^ 2 + b' ^ 2 = n) (hc' : a'.Coprime b')
    (ha : a.Coprime n) (ha' : a'.Coprime n) (hpa : 0 < a) (hpa' : 0 < a')
    (heq : rootOf n a b ha = rootOf n a' b' ha') : a = a' ∧ b = b' := by
  have hpos : 0 < a ∧ 0 < a' := ⟨hpa, hpa'⟩
  -- The two roots agree, hence `b * a' = b' * a` in `ZMod n`.
  have hcross : ((b * a' : ℕ) : ZMod n) = ((b' * a : ℕ) : ZMod n) := by
    have e1 : ((b : ZMod n)) = rootOf n a b ha * (a : ZMod n) := (rootOf_mul_left ha).symm
    have e2 : ((b' : ZMod n)) = rootOf n a' b' ha' * (a' : ZMod n) := (rootOf_mul_left ha').symm
    push_cast
    calc (b : ZMod n) * (a' : ZMod n)
        = rootOf n a b ha * (a : ZMod n) * (a' : ZMod n) := by rw [e1]
      _ = rootOf n a' b' ha' * (a' : ZMod n) * (a : ZMod n) := by rw [heq]; ring
      _ = (b' : ZMod n) * (a : ZMod n) := by rw [e2]
  -- Both sides are smaller than `n`.
  have hlt1 : b * a' < n := by
    rcases Nat.eq_zero_or_pos b with h0 | h0
    · subst h0; simp only [zero_mul]; nlinarith [hpa, h]
    · nlinarith [hpos.2, h0, h', sq_nonneg (b * a'), sq_nonneg b', sq_nonneg b, sq_nonneg a']
  have hlt2 : b' * a < n := by
    rcases Nat.eq_zero_or_pos b' with h0 | h0
    · subst h0; simp only [zero_mul]; nlinarith [hpos.1, h']
    · nlinarith [hpos.1, h0, h, sq_nonneg (b' * a), sq_nonneg b, sq_nonneg b', sq_nonneg a]
  have hnat : b * a' = b' * a := by
    rw [ZMod.natCast_eq_natCast_iff] at hcross
    exact Nat.ModEq.eq_of_lt_of_lt hcross hlt1 hlt2
  -- Coprimality forces `a = a'` and then `b = b'`.
  have hdvd1 : a' ∣ a := by
    refine hc'.dvd_of_dvd_mul_right ?_
    rw [mul_comm a b', ← hnat]
    exact dvd_mul_left a' b
  have hdvd2 : a ∣ a' := by
    refine hc.dvd_of_dvd_mul_right ?_
    rw [mul_comm a' b, hnat]
    exact dvd_mul_left a b'
  have haa : a = a' := le_antisymm (Nat.le_of_dvd hpos.2 hdvd2) (Nat.le_of_dvd hpos.1 hdvd1)
  refine ⟨haa, ?_⟩
  rw [haa] at hnat
  exact Nat.mul_right_cancel hpa' hnat

/-- Two solutions with opposite roots coincide.  The key identity is
`(bb' - 2aa')² + 2(ab' + a'b)² = n²`, which is incompatible with `n ∣ ab' + a'b`
and `ab' + a'b > 0`. -/
lemma rootOf_inj_neg {n a b a' b' : ℕ}
    (h : 2 * a ^ 2 + b ^ 2 = n) (h' : 2 * a' ^ 2 + b' ^ 2 = n)
    (ha : a.Coprime n) (ha' : a'.Coprime n) (hn8 : n % 8 = 3)
    (hpa : 0 < a) (hpa' : 0 < a') (hpb : 0 < b) (hpb' : 0 < b')
    (heq : rootOf n a b ha = -rootOf n a' b' ha') : a = a' ∧ b = b' := by
  have hn3 : 3 ≤ n := by omega
  -- `b * a' + b' * a ≡ 0 (mod n)`
  have hdiv : n ∣ b * a' + b' * a := by
    have e1 : ((b : ZMod n)) = rootOf n a b ha * (a : ZMod n) := (rootOf_mul_left ha).symm
    have e2 : ((b' : ZMod n)) = rootOf n a' b' ha' * (a' : ZMod n) := (rootOf_mul_left ha').symm
    have hzero : ((b * a' + b' * a : ℕ) : ZMod n) = 0 := by
      push_cast
      calc (b : ZMod n) * (a' : ZMod n) + (b' : ZMod n) * (a : ZMod n)
          = rootOf n a b ha * (a : ZMod n) * (a' : ZMod n)
            + rootOf n a' b' ha' * (a' : ZMod n) * (a : ZMod n) := by rw [e1, e2]
        _ = 0 := by rw [heq]; ring
    exact (ZMod.natCast_eq_zero_iff _ _).mp hzero
  -- The two-solution identity in `ℤ`.
  have hident : (((b : ℤ) * b' - 2 * a * a') ^ 2
      + 2 * ((a' : ℤ) * b + a * b') ^ 2) = (n : ℤ) ^ 2 := by
    have h1 : (b : ℤ) ^ 2 + 2 * (a : ℤ) ^ 2 = (n : ℤ) := by
      have hh : ((2 * a ^ 2 + b ^ 2 : ℕ) : ℤ) = (n : ℤ) := by rw [h]
      push_cast at hh
      linarith
    have h2 : (b' : ℤ) ^ 2 + 2 * (a' : ℤ) ^ 2 = (n : ℤ) := by
      have hh : ((2 * a' ^ 2 + b' ^ 2 : ℕ) : ℤ) = (n : ℤ) := by rw [h']
      push_cast at hh
      linarith
    calc ((b : ℤ) * b' - 2 * a * a') ^ 2 + 2 * ((a' : ℤ) * b + a * b') ^ 2
        = ((b : ℤ) ^ 2 + 2 * (a : ℤ) ^ 2) * ((b' : ℤ) ^ 2 + 2 * (a' : ℤ) ^ 2) := by ring
      _ = (n : ℤ) * (n : ℤ) := by rw [h1, h2]
      _ = (n : ℤ) ^ 2 := by ring
  have hvpos : 0 < (a' : ℤ) * b + a * b' := by
    have ha1 : (0 : ℤ) < a' := by exact_mod_cast hpa'
    have hb1 : (0 : ℤ) < b := by exact_mod_cast hpb
    have ha2 : (0 : ℤ) < a := by exact_mod_cast hpa
    have hb2 : (0 : ℤ) < b' := by exact_mod_cast hpb'
    nlinarith [mul_pos ha1 hb1, mul_pos ha2 hb2]
  have hle : (n : ℤ) ≤ (a' : ℤ) * b + a * b' := by
    have hdvd : (n : ℤ) ∣ (a' : ℤ) * b + a * b' := by
      have hcast : (n : ℤ) ∣ ((b * a' + b' * a : ℕ) : ℤ) := by exact_mod_cast hdiv
      simpa [Nat.cast_add, Nat.cast_mul, mul_comm, mul_left_comm, mul_assoc] using hcast
    obtain ⟨k, hk⟩ := hdvd
    have hkpos : 0 < k := by
      rcases lt_or_ge (0 : ℤ) k with hk0 | hk0
      · exact hk0
      · exfalso
        have : ((a' : ℤ) * b + a * b') ≤ 0 := by nlinarith [hk, hk0]
        linarith
    have hk1 : (1 : ℤ) ≤ k := hkpos
    have hn3' : (3 : ℤ) ≤ n := by exact_mod_cast hn3
    nlinarith [hk, hk1, hn3']
  have hnpos : (0 : ℤ) < n := by omega
  nlinarith [sq_nonneg ((b : ℤ) * b' - 2 * a * a'), hident, hle, hvpos, hnpos]

/-! ## Root pairs and canonical representatives -/

/-- Roots of `x² = -2` in `ZMod n` (for `n ≠ 0`). -/
def rootSet (n : ℕ) [NeZero n] : Finset (ZMod n) := Finset.univ.filter fun x => x ^ 2 = -2

/-- Canonical representatives of the pairs `{x, -x}` of roots: those with
`x.val ≤ (-x).val`. -/
def rootReps (n : ℕ) [NeZero n] : Finset (ZMod n) :=
  (rootSet n).filter fun x => x.val ≤ (-x).val

/-- The complementary half of the roots. -/
def rootRepsHi (n : ℕ) [NeZero n] : Finset (ZMod n) :=
  (rootSet n).filter fun x => (-x).val ≤ x.val

lemma mem_rootSet {n : ℕ} [NeZero n] {x : ZMod n} : x ∈ rootSet n ↔ x ^ 2 = -2 := by
  simp [rootSet]

lemma mem_rootReps {n : ℕ} [NeZero n] {x : ZMod n} :
    x ∈ rootReps n ↔ x ^ 2 = -2 ∧ x.val ≤ (-x).val := by
  simp [rootReps, mem_rootSet]

lemma mem_rootRepsHi {n : ℕ} [NeZero n] {x : ZMod n} :
    x ∈ rootRepsHi n ↔ x ^ 2 = -2 ∧ (-x).val ≤ x.val := by
  simp [rootRepsHi, mem_rootSet]

/-- For `n % 8 = 3` a root of `x² = -2` is never equal to its opposite, so the
two comparison classes of `ZMod.val` are disjoint on the root set. -/
lemma root_ne_neg_val {n : ℕ} (hn8 : n % 8 = 3) {x : ZMod n} (hx : x ^ 2 = -2) :
    x.val ≠ (-x).val := by
  have hn0 : n ≠ 0 := by omega
  have hn3 : 3 ≤ n := by omega
  haveI : NeZero n := ⟨hn0⟩
  intro h
  have hxneg : x = -x := ZMod.val_injective n h
  have h2x : (2 : ZMod n) * x = 0 := by
    have h' : x + x = 0 := by linear_combination hxneg
    rw [← two_mul] at h'
    exact h'
  have hodd : Odd n := by rw [Nat.odd_iff]; omega
  have hunit : IsUnit (2 : ZMod n) :=
    (ZMod.isUnit_iff_coprime 2 n).mpr (Nat.coprime_two_left.mpr hodd)
  have hx0 : x = 0 := IsUnit.mul_left_cancel hunit (by rw [h2x, mul_zero])
  rw [hx0] at hx
  have h0 : (0 : ZMod n) = -2 := by simpa using hx
  have h2 : (2 : ZMod n) = 0 := by linear_combination h0
  have hdvd : n ∣ 2 := (ZMod.natCast_eq_zero_iff 2 n).mp h2
  have hle : n ≤ 2 := Nat.le_of_dvd (by norm_num) hdvd
  omega

/-- The root set is the disjoint union of the two comparison classes. -/
lemma rootSet_eq_union {n : ℕ} [NeZero n] (hn8 : n % 8 = 3) :
    rootSet n = rootReps n ∪ rootRepsHi n := by
  ext x
  simp only [mem_rootSet, mem_rootReps, mem_rootRepsHi, Finset.mem_union]
  constructor
  · intro hx
    rcases le_total x.val (-x).val with h | h
    · exact Or.inl ⟨hx, h⟩
    · exact Or.inr ⟨hx, h⟩
  · rintro (⟨hx, -⟩ | ⟨hx, -⟩) <;> exact hx

lemma disjoint_rootReps {n : ℕ} [NeZero n] (hn8 : n % 8 = 3) :
    Disjoint (rootReps n) (rootRepsHi n) := by
  rw [Finset.disjoint_left]
  intro x hx hx'
  rw [mem_rootReps] at hx
  rw [mem_rootRepsHi] at hx'
  exact root_ne_neg_val hn8 hx.1 (le_antisymm hx.2 hx'.2)

/-- Negation is a bijection between the two comparison classes. -/
lemma card_rootReps_eq {n : ℕ} [NeZero n] (hn8 : n % 8 = 3) :
    (rootReps n).card = (rootRepsHi n).card := by
  refine Finset.card_bij (fun x _ => -x) ?_ ?_ ?_
  · intro x hx
    rw [mem_rootReps] at hx
    rw [mem_rootRepsHi]
    exact ⟨by simpa using hx.1, by simpa using hx.2⟩
  · intro x1 _ x2 _ he
    simpa using he
  · intro y hy
    rw [mem_rootRepsHi] at hy
    refine ⟨-y, ?_, by simp⟩
    rw [mem_rootReps]
    exact ⟨by simpa using hy.1, by simpa using hy.2⟩

/-- The number of roots is twice the number of root pairs. -/
lemma card_rootSet_eq_two_mul {n : ℕ} [NeZero n] (hn8 : n % 8 = 3) :
    (rootSet n).card = 2 * (rootReps n).card := by
  have h1 : (rootSet n).card = (rootReps n).card + (rootRepsHi n).card := by
    rw [rootSet_eq_union hn8, Finset.card_union_of_disjoint (disjoint_rootReps hn8)]
  have h2 : (rootReps n).card = (rootRepsHi n).card := card_rootReps_eq hn8
  omega

/-- The canonical representative of the pair `{x, -x}` (least `ZMod.val`). -/
noncomputable def canon (n : ℕ) (x : ZMod n) : ZMod n :=
  if x.val ≤ (-x).val then x else -x

lemma canon_mem_rootReps {n : ℕ} [NeZero n] {x : ZMod n} (hx : x ^ 2 = -2) :
    canon n x ∈ rootReps n := by
  unfold canon
  split_ifs with h
  · rw [mem_rootReps]
    exact ⟨hx, h⟩
  · have h' : (-x).val ≤ x.val := le_of_lt (Nat.lt_of_not_le h)
    rw [mem_rootReps]
    exact ⟨by simpa using hx, by simpa using h'⟩

lemma canon_eq_or {n : ℕ} {x y : ZMod n} (h : canon n x = canon n y) :
    x = y ∨ x = -y := by
  unfold canon at h
  split_ifs at h with h1 h2 h3 h4
  · exact Or.inl h
  · exact Or.inr h
  · exact Or.inr (by rw [← h]; simp)
  · refine Or.inl ?_
    rw [neg_inj] at h
    exact h

/-! ## The number of roots of `x² = -2` -/

/-- Modulo a prime there are at most two roots of `x² = -2`. -/
lemma card_roots_mod_prime_le {p : ℕ} [NeZero p] (hp : p.Prime) (hp2 : p ≠ 2) :
    (rootSet p).card ≤ 2 := by
  haveI : Fact p.Prime := ⟨hp⟩
  by_cases hempty : (rootSet p).card = 0
  · omega
  · obtain ⟨r, hr⟩ := Finset.card_pos.mp (Nat.pos_of_ne_zero hempty)
    have hsub : rootSet p ⊆ ({r, -r} : Finset (ZMod p)) := by
      intro s hs
      rw [mem_rootSet] at hs hr
      simp only [Finset.mem_insert, Finset.mem_singleton]
      have hzero : (s - r) * (s + r) = 0 := by
        have h : s ^ 2 - r ^ 2 = 0 := by rw [hs, hr]; ring
        calc (s - r) * (s + r) = s ^ 2 - r ^ 2 := by ring
          _ = 0 := h
      rcases mul_eq_zero.mp hzero with h | h
      · exact Or.inl (sub_eq_zero.mp h)
      · exact Or.inr (eq_neg_of_add_eq_zero_left h)
    calc (rootSet p).card ≤ ({r, -r} : Finset (ZMod p)).card := Finset.card_le_card hsub
      _ ≤ 2 := Finset.card_le_two

/-- A root of `x² = -2` modulo `p ^ k` (with `p` an odd prime) is determined by
its reduction modulo `p`, hence there are at most two of them. -/
lemma card_roots_mod_prime_pow_le {p k : ℕ} [NeZero p] [NeZero (p ^ k)]
    (hp : p.Prime) (hp2 : p ≠ 2) (hk : 1 ≤ k) :
    (rootSet (p ^ k)).card ≤ 2 := by
  haveI : Fact p.Prime := ⟨hp⟩
  have hcard : (rootSet (p ^ k)).card = Fintype.card {x : ZMod (p ^ k) // x ^ 2 = -2} := by
    rw [rootSet, Fintype.card_subtype]
  rw [hcard]
  have hdiv : p ∣ p ^ k := dvd_pow_self p (by omega)
  have hinj : Function.Injective
      (fun x : {x : ZMod (p ^ k) // x ^ 2 = -2} =>
        (⟨(ZMod.castHom hdiv (ZMod p)) x.val, by
          calc ((ZMod.castHom hdiv (ZMod p)) x.val) ^ 2
              = (ZMod.castHom hdiv (ZMod p)) (x.val ^ 2) := by rw [map_pow]
            _ = (ZMod.castHom hdiv (ZMod p)) (-2) := by rw [x.property]
            _ = -2 := by
                rw [map_neg]
                exact congrArg Neg.neg (map_ofNat (ZMod.castHom hdiv (ZMod p)) 2)⟩ :
            {y : ZMod p // y ^ 2 = -2})) := by
    intro x x' hxx'
    have hcast : (ZMod.castHom hdiv (ZMod p)) x.val
        = (ZMod.castHom hdiv (ZMod p)) x'.val := by
      have := congrArg Subtype.val hxx'
      simpa using this
    -- the difference-product vanishes
    have hprod : (x.val - x'.val) * (x.val + x'.val) = 0 := by
      have h : x.val ^ 2 - x'.val ^ 2 = 0 := by rw [x.property, x'.property]; ring
      calc (x.val - x'.val) * (x.val + x'.val) = x.val ^ 2 - x'.val ^ 2 := by ring
        _ = 0 := h
    have hval0 : ((x.val - x'.val) * (x.val + x'.val)).val = 0 :=
      (ZMod.val_eq_zero _).mpr hprod
    rw [ZMod.val_mul] at hval0
    have hdvd : p ^ k ∣ (x.val - x'.val).val * (x.val + x'.val).val :=
      Nat.dvd_of_mod_eq_zero hval0
    -- `p` does not divide `y + y'`
    have hne : ¬ p ∣ (x.val + x'.val).val := by
      intro hpd
      have hc0 : (ZMod.castHom hdiv (ZMod p)) (x.val + x'.val) = 0 := by
        rw [ZMod.castHom_apply, ZMod.cast_eq_val, ZMod.natCast_eq_zero_iff]
        exact hpd
      rw [map_add, hcast] at hc0
      have h2 : (2 : ZMod p) * (ZMod.castHom hdiv (ZMod p)) x'.val = 0 := by
        rw [two_mul]
        exact hc0
      have key : (2 : ZMod p) = 0 := by
        rcases mul_eq_zero.mp h2 with htwo | hc
        · exact htwo
        · have hsq : ((ZMod.castHom hdiv (ZMod p)) x'.val) ^ 2 = -2 := by
            calc ((ZMod.castHom hdiv (ZMod p)) x'.val) ^ 2
                = (ZMod.castHom hdiv (ZMod p)) (x'.val ^ 2) := by rw [map_pow]
              _ = (ZMod.castHom hdiv (ZMod p)) (-2) := by rw [x'.property]
              _ = -2 := by
                  rw [map_neg]
                  exact congrArg Neg.neg (map_ofNat (ZMod.castHom hdiv (ZMod p)) 2)
          rw [hc] at hsq
          have h0 : (0 : ZMod p) = -2 := by simpa using hsq
          linear_combination h0
      have hdvd2 : p ∣ 2 := (ZMod.natCast_eq_zero_iff 2 p).mp key
      rcases (Nat.dvd_prime Nat.prime_two).mp hdvd2 with h | h
      · exact hp.ne_one h
      · exact hp2 h
    have hcop : (p ^ k).Coprime (x.val + x'.val).val :=
      ((hp.coprime_iff_not_dvd).mpr hne).pow_left k
    have hdvd2 : p ^ k ∣ (x.val - x'.val).val := hcop.dvd_of_dvd_mul_right hdvd
    have hzero : (x.val - x'.val).val = 0 :=
      Nat.eq_zero_of_dvd_of_lt hdvd2 (ZMod.val_lt _)
    have hsub : x.val - x'.val = 0 := (ZMod.val_eq_zero _).mp hzero
    exact Subtype.ext (sub_eq_zero.mp hsub)
  calc Fintype.card {x : ZMod (p ^ k) // x ^ 2 = -2}
      ≤ Fintype.card {y : ZMod p // y ^ 2 = -2} :=
        Fintype.card_le_of_injective _ hinj
    _ = (rootSet p).card := by rw [rootSet, Fintype.card_subtype]
    _ ≤ 2 := card_roots_mod_prime_le hp hp2

/-- The number of roots of `x² = -2` modulo an odd `n` is at most `2 ^ ω(n)`:
by the Chinese remainder theorem a root is a tuple of roots modulo the prime
powers, and each prime power contributes at most two. -/
lemma card_rootSet_le {n : ℕ} [NeZero n] (hn0 : n ≠ 0) (hn2 : n % 2 = 1) :
    (rootSet n).card ≤ 2 ^ n.primeFactors.card := by
  have hcard : (rootSet n).card = Fintype.card {x : ZMod n // x ^ 2 = -2} := by
    rw [rootSet, Fintype.card_subtype]
  rw [hcard]
  haveI hft : ∀ p : n.primeFactors,
      Fintype {y : ZMod ((p : ℕ) ^ n.factorization (p : ℕ)) // y ^ 2 = -2} :=
    fun p => by
      haveI : NeZero ((p : ℕ) ^ n.factorization (p : ℕ)) :=
        ⟨pow_ne_zero _ (Nat.mem_primeFactors.mp p.2).1.ne_zero⟩
      infer_instance
  have hinj : Function.Injective
      (fun x : {x : ZMod n // x ^ 2 = -2} => fun p : n.primeFactors =>
        (⟨(ZMod.equivPi n hn0 x.val) p, by
          have h := congrArg (fun z => (ZMod.equivPi n hn0 z) p) x.property
          rw [map_pow, map_neg] at h
          have h2 : ((ZMod.equivPi n hn0 (2 : ZMod n)) p) = 2 :=
            congrFun (map_ofNat (ZMod.equivPi n hn0) 2) p
          simpa [h2] using h⟩ :
          {y : ZMod ((p : ℕ) ^ n.factorization (p : ℕ)) // y ^ 2 = -2})) := by
    intro x x' hxx'
    have hfun : (ZMod.equivPi n hn0) x.val = (ZMod.equivPi n hn0) x'.val := by
      funext p
      exact congrArg Subtype.val (congrFun hxx' p)
    exact Subtype.ext ((ZMod.equivPi n hn0).injective hfun)
  calc Fintype.card {x : ZMod n // x ^ 2 = -2}
      ≤ Fintype.card (∀ p : n.primeFactors,
          {y : ZMod ((p : ℕ) ^ n.factorization (p : ℕ)) // y ^ 2 = -2}) :=
        Fintype.card_le_of_injective _ hinj
    _ = ∏ p : n.primeFactors,
          Fintype.card {y : ZMod ((p : ℕ) ^ n.factorization (p : ℕ)) // y ^ 2 = -2} :=
        Fintype.card_pi
    _ ≤ ∏ _p : n.primeFactors, 2 := by
        refine Finset.prod_le_prod (fun p hp => ?_)
        have hpprime : (p : ℕ).Prime := (Nat.mem_primeFactors.mp p.2).1
        have hpdvd : (p : ℕ) ∣ n := (Nat.mem_primeFactors.mp p.2).2.1
        have hp2 : (p : ℕ) ≠ 2 := by
          intro h2
          rw [h2] at hpdvd
          omega
        have hk : 1 ≤ n.factorization (p : ℕ) := hpprime.factorization_pos_of_dvd hn0 hpdvd
        haveI : NeZero (p : ℕ) := ⟨hpprime.ne_zero⟩
        haveI : NeZero ((p : ℕ) ^ n.factorization (p : ℕ)) :=
          ⟨pow_ne_zero _ hpprime.ne_zero⟩
        have hcardp : Fintype.card {y : ZMod ((p : ℕ) ^ n.factorization (p : ℕ)) // y ^ 2 = -2}
            = (rootSet ((p : ℕ) ^ n.factorization (p : ℕ))).card := by
          rw [rootSet, Fintype.card_subtype]
        rw [hcardp]
        exact card_roots_mod_prime_pow_le hpprime hp2 hk
    _ = 2 ^ n.primeFactors.card := by simp

/-! ## The root-pair count bound -/

/-- **`RootPairCountBound`.**  The number of positive coprime solutions of
`2a² + b² = n` is at most `2 ^ (ω(n) - 1)` for `n ≡ 3 (mod 8)`. -/
theorem rootPairCountBoundM (n : ℕ) (hn8 : n % 8 = 3) :
    nCountM n ≤ 2 ^ (n.primeFactors.card - 1) := by
  have hn0 : n ≠ 0 := by omega
  have hn2 : n % 2 = 1 := by omega
  have hn3 : 3 ≤ n := by omega
  haveI : NeZero n := ⟨hn0⟩
  -- the solutions inject into the canonical representatives of the root pairs
  have hinj : nCountM n ≤ (rootReps n).card := by
    rw [nCountM]
    refine Finset.card_le_card_of_injOn
      (fun p : ℕ × ℕ => if h : 2 * p.1 ^ 2 + p.2 ^ 2 = n ∧ p.1.Coprime p.2
        then canon n (rootOf n p.1 p.2 (coprime_right_of_solution h.1 h.2)) else 0) ?_ ?_
    · intro p hp
      have hp' : p ∈ repeatedCoordSolutionsM n := hp
      rw [mem_repeatedCoordSolutionsM] at hp'
      simp only [dif_pos (show 2 * p.1 ^ 2 + p.2 ^ 2 = n ∧ p.1.Coprime p.2
        from ⟨hp'.2.2.1, hp'.2.2.2⟩)]
      exact canon_mem_rootReps (rootOf_sq hp'.2.2.1 _)
    · intro p1 hp1 p2 hp2 heq
      have hp1' : p1 ∈ repeatedCoordSolutionsM n := hp1
      have hp2' : p2 ∈ repeatedCoordSolutionsM n := hp2
      rw [mem_repeatedCoordSolutionsM] at hp1' hp2'
      simp only [dif_pos (show 2 * p1.1 ^ 2 + p1.2 ^ 2 = n ∧ p1.1.Coprime p1.2
            from ⟨hp1'.2.2.1, hp1'.2.2.2⟩),
          dif_pos (show 2 * p2.1 ^ 2 + p2.2 ^ 2 = n ∧ p2.1.Coprime p2.2
            from ⟨hp2'.2.2.1, hp2'.2.2.2⟩)] at heq
      rcases canon_eq_or heq with h | h
      · obtain ⟨h1, h2⟩ :=
          rootOf_inj hp1'.2.2.1 hp1'.2.2.2 hp2'.2.2.1 hp2'.2.2.2 _ _ hp1'.1 hp2'.1 h
        exact Prod.ext h1 h2
      · obtain ⟨h1, h2⟩ :=
          rootOf_inj_neg hp1'.2.2.1 hp2'.2.2.1 _ _ hn8 hp1'.1 hp2'.1 hp1'.2.1 hp2'.2.1 h
        exact Prod.ext h1 h2
  -- the root count
  have h2 : (rootSet n).card = 2 * (rootReps n).card := card_rootSet_eq_two_mul hn8
  have h3 : (rootSet n).card ≤ 2 ^ n.primeFactors.card := card_rootSet_le hn0 hn2
  -- `n ≥ 3` has at least one prime factor
  have homega : 1 ≤ n.primeFactors.card := by
    obtain ⟨q, hq, hqdvd⟩ := Nat.exists_prime_and_dvd (by omega : n ≠ 1)
    exact Finset.card_pos.mpr ⟨q, Nat.mem_primeFactors.mpr ⟨hq, hqdvd, hn0⟩⟩
  have hpow : 2 ^ n.primeFactors.card = 2 * 2 ^ (n.primeFactors.card - 1) := by
    obtain ⟨m, hm⟩ : ∃ m, n.primeFactors.card = m + 1 := ⟨n.primeFactors.card - 1, by omega⟩
    rw [hm, show m + 1 - 1 = m by omega, pow_succ, Nat.mul_comm]
  have h4 : 2 * (rootReps n).card ≤ 2 * 2 ^ (n.primeFactors.card - 1) := by
    rw [← h2, ← hpow]
    exact h3
  refine le_trans hinj ?_
  exact Nat.le_of_mul_le_mul_left (c := 2) h4 (by norm_num)

/-- The proposition `RootPairCountBound` of the structural interface
(`.ultramath/smx1bfw0y/m1/Structural.lean`), restated for the verbatim copy of
the counting function. -/
def RootPairCountBound :=
  ∀ n : ℕ, n % 8 = 3 → nCountM n ≤ 2 ^ (n.primeFactors.card - 1)

/-- The structural interface input `RootPairCountBound`, discharged. -/
theorem rootPairCountBound : RootPairCountBound := rootPairCountBoundM

/-! ## Sanity checks of the copied counting function -/

set_option maxRecDepth 100000 in
example : nCountM 11 = 1 := by decide
set_option maxRecDepth 100000 in
example : nCountM 27 = 1 := by decide
set_option maxRecDepth 100000 in
example : nCountM 51 = 2 := by decide
-- kernel checks of the counting function
example : nCountM 3 = 1 := by decide
example : nCountM 11 = 1 := by decide

/-- info: 2 -/ #guard_msgs in
#eval nCountM 187

/-- info: 4 -/ #guard_msgs in
#eval nCountM 627

end A343099.Root

#print axioms A343099.Root.rootPairCountBoundM
#print axioms A343099.Root.rootPairCountBound
#print axioms A343099.Root.card_rootSet_le
#print axioms A343099.Root.card_roots_mod_prime_pow_le
#print axioms A343099.Root.rootOf_inj_neg
#print axioms A343099.Root.card_rootSet_eq_two_mul
