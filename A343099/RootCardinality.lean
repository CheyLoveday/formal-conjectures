import A343099.RootLift
import A343099.ThreeSquares

/-!
# A343099: root tracking and the exact cardinality of `nCount`

`A343099/RootLift.lean` shows that every root `r` of `-2` modulo `n` (`r ^ 2 + 2 = n * m`,
`n % 8 = 3`) produces a positive coprime solution of `2 a ^ 2 + b ^ 2 = n`; it does *not*
record which solution that is.  `A343099/RootPair.lean` shows the converse: a solution
determines a root `b * a⁻¹`, and two solutions with the same or opposite roots coincide.

This file proves the **cardinality transfer** left open in both:

* `root_tracking`: the change of variables `M` carrying the discriminant `-8` form
  `(n, 2 r, m)` to the principal form `(1,0,2)` satisfies `M.s ≡ ± r * M.r (mod n)`,
  so the representation `n = M.s ^ 2 + 2 * M.r ^ 2` it produces *remembers* the root
  `r` up to sign.  This is pure algebra (`q_act`-bookkeeping), no class-number input.
* `exists_rep_with_root`: consequently every root of `-2` modulo `n` comes from a
  positive coprime solution of `2 a ^ 2 + b ^ 2 = n`.
* `card_rootReps_eq_nCount`: the two constructions are mutually inverse, so

  `nCount n = #(canonical representatives of the root pairs)` and
  `2 * nCount n = #(roots of X ^ 2 + 2 in ZMod n)`.

So `nCount` *is* the root-pair count, and `A343099.Root.rootPairCountBound` is the
resulting inequality `nCount n ≤ 2 ^ (ω n - 1)`.  Nothing here touches `hPrim`; see
the module `CardinalityBridgeGap` for the precise remaining bridge.
-/

namespace A343099Track

open A343099Red

/-! ## §1. Root tracking through the reduction -/

/-- **Root tracking.**  Let `n > 0`, `r ^ 2 + 2 = n * m`, and let `M` carry the
form `(n, 2 r, m)` (discriminant `-8`) to the principal form `(1, 0, 2)`:
`act M (n, 2 r, m) = (1, 0, 2)` with `det M = 1`.  Then the representation
`n = M.s ^ 2 + 2 * M.r ^ 2` obtained from `M` has attached root `r` up to sign:
`M.s ≡ ± r * M.r (mod n)`.

Both facts come from `A343099Red.q_act`, `q (act M F) x y = q F (M·(x,y))`:

* at `(1, 0)` it gives `n * M.p ^ 2 + 2 r M.p M.r + m M.r ^ 2 = 1`; multiplying by `n`
  and using `r ^ 2 + 2 = n * m` yields `(n M.p + r M.r) ^ 2 + 2 M.r ^ 2 = n`;
* at `(M.s, -M.r)` it gives `M.s ^ 2 + 2 M.r ^ 2 = n * det M ^ 2 = n`.

Hence `(n M.p + r M.r) ^ 2 = M.s ^ 2` and the claim follows. -/
theorem root_tracking {n : ℕ} {r m : ℤ} (hF : r ^ 2 + 2 = (n : ℤ) * m)
    {M : Mat} (hM : M.det = 1) (hact : act M ((n : ℤ), 2 * r, m) = (1, 0, 2)) :
    (n : ℤ) ∣ (M.s - r * M.r) ∨ (n : ℤ) ∣ (M.s + r * M.r) := by
  set F : ℤ × ℤ × ℤ := ((n : ℤ), 2 * r, m) with hFdef
  -- (i) value at `(1,0)`
  have h1 : (n : ℤ) * M.p ^ 2 + 2 * r * M.p * M.r + m * M.r ^ 2 = 1 := by
    have hq := q_act M F 1 0
    rw [hact, hFdef] at hq
    simpa only [q, mul_one, mul_zero, add_zero, one_pow, zero_pow (by norm_num : (2:ℕ) ≠ 0),
      zero_mul, one_mul] using hq.symm
  -- (ii) value at `(M.s, -M.r)`
  have h2 : M.s ^ 2 + 2 * M.r ^ 2 = (n : ℤ) := by
    have hq := q_act M F M.s (-M.r)
    rw [hact, hFdef] at hq
    have hdet : M.p * M.s + M.q * -M.r = M.det := by
      simp only [Mat.det]; ring
    have hz : M.r * M.s + M.s * -M.r = 0 := by ring
    rw [hdet, hz, hM] at hq
    simp only [q, one_mul, zero_mul, mul_zero, zero_pow (by norm_num : (2:ℕ) ≠ 0),
      add_zero, one_pow, mul_one, neg_sq] at hq
    linarith [hq]
  -- (iii) the same value, read as the norm of `n M.p + (r + √-2) M.r`
  have h3 : (n * M.p + r * M.r) ^ 2 + 2 * M.r ^ 2 = (n : ℤ) := by
    have h1n : (n : ℤ) * ((n : ℤ) * M.p ^ 2 + 2 * r * M.p * M.r + m * M.r ^ 2) = n := by
      rw [h1]; ring
    have hFr : (r ^ 2 + 2) * M.r ^ 2 = (n : ℤ) * m * M.r ^ 2 := by rw [hF]
    nlinarith [h1n, hFr]
  have h4 : (n * M.p + r * M.r) ^ 2 = M.s ^ 2 := by linarith [h2, h3]
  rcases (sq_eq_sq_iff_eq_or_eq_neg.mp h4) with h | h
  · left
    exact ⟨M.p, by linarith⟩
  · right
    exact ⟨-M.p, by linarith⟩

/-! ## §2. Sign bookkeeping for `Int.natAbs` and `ZMod` -/

/-- An integer and its absolute value agree in `ZMod n` up to sign. -/
lemma abs_intCast_zmod {n : ℕ} (A : ℤ) :
    (((|A| : ℤ)) : ZMod n) = (A : ZMod n) ∨ (((|A| : ℤ)) : ZMod n) = -(A : ZMod n) := by
  rcases abs_choice A with h | h
  · left; rw [h]
  · right; rw [h]; push_cast; ring

/-- The same, in multiplicative form, ready to be combined. -/
lemma abs_intCast_zmod_sign {n : ℕ} (A : ℤ) :
    ∃ s : ZMod n, (s = 1 ∨ s = -1) ∧ (((|A| : ℤ)) : ZMod n) = s * (A : ZMod n) := by
  rcases abs_choice A with h | h
  · exact ⟨1, Or.inl rfl, by rw [h]; ring⟩
  · exact ⟨-1, Or.inr rfl, by rw [h]; push_cast; ring⟩

lemma natAbs_cast_zmod {n : ℕ} (A : ℤ) :
    ((A.natAbs : ℕ) : ZMod n) = ((|A| : ℤ) : ZMod n) := by
  rw [← Int.cast_natCast (A.natAbs), Int.natCast_natAbs]

/-- A product of three signs is a sign. -/
lemma sign_mul_closed {R : Type*} [Ring R] {a b c : R}
    (ha : a = 1 ∨ a = -1) (hb : b = 1 ∨ b = -1) (hc : c = 1 ∨ c = -1) :
    a * b * c = 1 ∨ a * b * c = -1 := by
  rcases ha with rfl | rfl <;> rcases hb with rfl | rfl <;> rcases hc with rfl | rfl <;> simp

/-- An integer divisible by `n` vanishes in `ZMod n`. -/
lemma intCast_eq_zero_of_dvd {n : ℕ} {a : ℤ} (h : (n : ℤ) ∣ a) :
    ((a : ℤ) : ZMod n) = 0 := by
  obtain ⟨k, hk⟩ := h
  rw [hk, Int.cast_mul]
  have hz : (((n : ℤ)) : ZMod n) = 0 := by push_cast; exact ZMod.natCast_self n
  rw [hz, zero_mul]

/-- `|A| ≡ ± A` turns a congruence `A ≡ (± x) * B` into `|A| ≡ (± x) * |B|`. -/
lemma abs_eq_or_neg_mul {n : ℕ} {A B : ℤ} {x : ZMod n}
    (h : ∃ e : ZMod n, (e = 1 ∨ e = -1) ∧ (A : ZMod n) = e * (x * (B : ZMod n))) :
    (((|A| : ℤ)) : ZMod n) = x * (((|B| : ℤ)) : ZMod n) ∨
      (((|A| : ℤ)) : ZMod n) = -x * (((|B| : ℤ)) : ZMod n) := by
  obtain ⟨e, he, hA⟩ := h
  obtain ⟨s, hs, hsa⟩ := abs_intCast_zmod_sign (n := n) A
  obtain ⟨t, ht, htb⟩ := abs_intCast_zmod_sign (n := n) B
  have hBt : (B : ZMod n) = t * (((|B| : ℤ)) : ZMod n) := by
    rw [htb]
    rcases ht with rfl | rfl <;> ring
  have hprod : ((|A| : ℤ) : ZMod n) = (s * e * t) * (x * (((|B| : ℤ)) : ZMod n)) := by
    rw [hsa, hA, hBt]; ring
  obtain ⟨u, hu, hpu⟩ : ∃ u : ZMod n, (u = 1 ∨ u = -1) ∧ s * e * t = u :=
    ⟨s * e * t, sign_mul_closed hs he ht, rfl⟩
  rw [hpu] at hprod
  rw [hprod]
  rcases hu with rfl | rfl
  · left; ring
  · right; ring

/-! ## §3. Every root produces a representation with that root -/

/-- **Cardinality transfer, pointwise form.**  For `n % 8 = 3` and a root
`x` of `-2` in `ZMod n` there is a positive coprime solution of `2 a ^ 2 + b ^ 2 = n`
whose attached root `b * a⁻¹` is `x` or `-x`.

This is `A343099Red.exists_coprime_solution` upgraded by `root_tracking`, and it is
what makes the constructions of `A343099/RootLift.lean` and `A343099/RootPair.lean`
mutually inverse. -/
theorem exists_rep_with_root {n : ℕ} (hn8 : n % 8 = 3) {x : ZMod n} (hx : x ^ 2 = -2) :
    ∃ a b : ℕ, 0 < a ∧ 0 < b ∧ 2 * a ^ 2 + b ^ 2 = n ∧ a.Coprime b ∧
      ((b : ZMod n) = x * (a : ZMod n) ∨ (b : ZMod n) = -x * (a : ZMod n)) := by
  have hn0 : n ≠ 0 := by omega
  haveI : NeZero n := ⟨hn0⟩
  have hn : 0 < n := by omega
  have hxn : ((x.val : ℕ) : ZMod n) = x := ZMod.natCast_zmod_val x
  -- the root as an integer, and its multiplier
  have hxdvd : n ∣ x.val ^ 2 + 2 := by
    refine (ZMod.natCast_eq_zero_iff (x.val ^ 2 + 2) n).mp ?_
    have h2 : ((x.val : ℕ) : ZMod n) = x := ZMod.natCast_zmod_val x
    have h3 : (((x.val : ℕ) : ZMod n)) ^ 2 + 2 = 0 := by
      rw [h2]; linear_combination hx
    push_cast
    exact h3
  obtain ⟨mm, hmm⟩ : ∃ mm : ℕ, n * mm = x.val ^ 2 + 2 :=
    ⟨(x.val ^ 2 + 2) / n, by
      have h := Nat.div_mul_cancel hxdvd
      rw [Nat.mul_comm]; exact h⟩
  have hF : ((x.val : ℤ)) ^ 2 + 2 = (n : ℤ) * (mm : ℤ) := by
    have hcast : ((x.val ^ 2 + 2 : ℕ) : ℤ) = ((n * mm : ℕ) : ℤ) := by rw [hmm]
    push_cast at hcast ⊢
    linarith
  obtain ⟨M, hM, hact, heq⟩ := A343099Red.root_form_reduces hn hF
  have htrack : (n : ℤ) ∣ (M.s - (x.val : ℤ) * M.r) ∨ (n : ℤ) ∣ (M.s + (x.val : ℤ) * M.r) :=
    root_tracking hF hM hact
  -- the representation `n = 2 * M.r.natAbs ^ 2 + M.s.natAbs ^ 2`
  have hrepr : ((2 * M.r.natAbs ^ 2 + M.s.natAbs ^ 2 : ℕ) : ℤ) = (n : ℤ) := by
    have h1 : ((M.s.natAbs * M.s.natAbs : ℕ) : ℤ) = (M.s : ℤ) * M.s := Int.natAbs_mul_self
    have h2 : ((M.r.natAbs * M.r.natAbs : ℕ) : ℤ) = (M.r : ℤ) * M.r := Int.natAbs_mul_self
    have h3 : ((2 * M.r.natAbs ^ 2 + M.s.natAbs ^ 2 : ℕ) : ℤ)
        = 2 * ((M.r.natAbs * M.r.natAbs : ℕ) : ℤ)
          + ((M.s.natAbs * M.s.natAbs : ℕ) : ℤ) := by
      push_cast
      ring
    rw [h3, h1, h2]
    linarith [heq]
  -- both coordinates are nonzero
  have hnos : M.s ≠ 0 := by
    rintro h
    rw [h] at heq
    have h2 : ((n : ℤ)) = 2 * M.r ^ 2 := by linarith
    have hmod : ((n : ℤ)) % 2 = 0 := by rw [h2]; omega
    omega
  have hnor : M.r ≠ 0 := by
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
  -- coprimality of the two coordinates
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
  have hcop : M.r.natAbs.Coprime M.s.natAbs := by
    refine Nat.coprime_iff_gcd_eq_one.mpr ?_
    show Nat.gcd M.r.natAbs M.s.natAbs = 1
    rw [Nat.gcd_comm]
    have h : Int.gcd M.s M.r = Nat.gcd M.s.natAbs M.r.natAbs := rfl
    rw [← h]; exact hgcd
  -- the congruence `M.s ≡ ± x * M.r`
  have hmain : ∃ e : ZMod n, (e = 1 ∨ e = -1) ∧
      (M.s : ZMod n) = e * (x * (M.r : ZMod n)) := by
    rcases htrack with hd | hd
    · refine ⟨1, Or.inl rfl, ?_⟩
      have h0 : (((M.s - (x.val : ℤ) * M.r : ℤ)) : ZMod n) = 0 := intCast_eq_zero_of_dvd hd
      push_cast at h0
      have h1' : (M.s : ZMod n) = ((x.val : ℕ) : ZMod n) * (M.r : ZMod n) := by
        linear_combination h0
      have h1 : (M.s : ZMod n) = x * (M.r : ZMod n) := by
        rw [← hxn]; exact h1'
      rw [h1]; ring
    · refine ⟨-1, Or.inr rfl, ?_⟩
      have h0 : (((M.s + (x.val : ℤ) * M.r : ℤ)) : ZMod n) = 0 := intCast_eq_zero_of_dvd hd
      push_cast at h0
      have h1' : (M.s : ZMod n) = -(((x.val : ℕ) : ZMod n) * (M.r : ZMod n)) := by
        linear_combination h0
      have h1 : (M.s : ZMod n) = -(x * (M.r : ZMod n)) := by
        rw [← hxn]; exact h1'
      rw [h1]; ring
  have htarget : (((M.s.natAbs : ℕ) : ZMod n) = x * ((M.r.natAbs : ℕ) : ZMod n)) ∨
      (((M.s.natAbs : ℕ) : ZMod n) = -x * ((M.r.natAbs : ℕ) : ZMod n)) := by
    rw [natAbs_cast_zmod M.s, natAbs_cast_zmod M.r]
    exact abs_eq_or_neg_mul hmain
  refine ⟨M.r.natAbs, M.s.natAbs, Int.natAbs_pos.mpr hnor, Int.natAbs_pos.mpr hnos,
    ?_, hcop, htarget⟩
  exact_mod_cast hrepr

end A343099Track

/-! ## §4. The exact cardinality transfer -/

namespace A343099Track

open A343099.Root

/-- The `A343099/RootPair.lean` direction: a solution of `2a² + b² = n` gives the
canonical representative of a root pair, injectively. -/
theorem nCount_le_card_rootReps (n : ℕ) [NeZero n] (hn8 : n % 8 = 3) :
    A343099.Root.nCountM n ≤ (A343099.Root.rootReps n).card := by
  rw [A343099.Root.nCountM]
  refine Finset.card_le_card_of_injOn
    (fun p : ℕ × ℕ => if h : 2 * p.1 ^ 2 + p.2 ^ 2 = n ∧ p.1.Coprime p.2
      then A343099.Root.canon n (A343099.Root.rootOf n p.1 p.2 (A343099.Root.coprime_right_of_solution h.1 h.2))
      else 0) ?_ ?_
  · intro p hp
    have hp : p ∈ A343099.Root.repeatedCoordSolutionsM n := Finset.mem_coe.mp hp
    rw [A343099.Root.mem_repeatedCoordSolutionsM] at hp
    simp only [dif_pos (show 2 * p.1 ^ 2 + p.2 ^ 2 = n ∧ p.1.Coprime p.2
      from ⟨hp.2.2.1, hp.2.2.2⟩)]
    exact A343099.Root.canon_mem_rootReps (A343099.Root.rootOf_sq hp.2.2.1 _)
  · intro p1 hp1 p2 hp2 heq
    have hp1 : p1 ∈ A343099.Root.repeatedCoordSolutionsM n := Finset.mem_coe.mp hp1
    have hp2 : p2 ∈ A343099.Root.repeatedCoordSolutionsM n := Finset.mem_coe.mp hp2
    rw [A343099.Root.mem_repeatedCoordSolutionsM] at hp1 hp2
    simp only [dif_pos (show 2 * p1.1 ^ 2 + p1.2 ^ 2 = n ∧ p1.1.Coprime p1.2
          from ⟨hp1.2.2.1, hp1.2.2.2⟩),
        dif_pos (show 2 * p2.1 ^ 2 + p2.2 ^ 2 = n ∧ p2.1.Coprime p2.2
          from ⟨hp2.2.2.1, hp2.2.2.2⟩)] at heq
    rcases A343099.Root.canon_eq_or heq with h | h
    · obtain ⟨h1, h2⟩ :=
        A343099.Root.rootOf_inj hp1.2.2.1 hp1.2.2.2 hp2.2.2.1 hp2.2.2.2 _ _ hp1.1 hp2.1 h
      exact Prod.ext h1 h2
    · obtain ⟨h1, h2⟩ :=
        A343099.Root.rootOf_inj_neg hp1.2.2.1 hp2.2.2.1 _ _ hn8 hp1.1 hp2.1 hp1.2.1 hp2.2.1 h
      exact Prod.ext h1 h2

/-- **New direction.**  Every canonical root pair comes from a solution of
`2a² + b² = n`: the construction of §3, applied to a canonical representative. -/
theorem card_rootReps_le_nCount (n : ℕ) [NeZero n] (hn8 : n % 8 = 3) :
    (A343099.Root.rootReps n).card ≤ A343099.Root.nCountM n := by
  have key : ∀ x : ZMod n, x ^ 2 = -2 → ∃ p : ℕ × ℕ,
      p ∈ A343099.Root.repeatedCoordSolutionsM n ∧
        (((p.2 : ZMod n) = x * (p.1 : ZMod n)) ∨ ((p.2 : ZMod n) = -x * (p.1 : ZMod n))) := by
    intro x hx
    obtain ⟨a, b, h1, h2, h3, h4, h5⟩ := exists_rep_with_root hn8 hx
    exact ⟨(a, b), A343099.Root.mem_repeatedCoordSolutionsM.mpr ⟨h1, h2, h3, h4⟩, h5⟩
  set f : ZMod n → ℕ × ℕ := fun x =>
    if h : x ^ 2 = -2 then Classical.choose (key x h) else (0, 0) with hf
  have hfval : ∀ x (hx : x ^ 2 = -2), f x = Classical.choose (key x hx) := by
    intro x hx
    rw [hf]
    exact dif_pos hx
  have hfspec : ∀ x (hx : x ^ 2 = -2),
      f x ∈ A343099.Root.repeatedCoordSolutionsM n ∧
        ((((f x).2 : ZMod n) = x * ((f x).1 : ZMod n)) ∨
          (((f x).2 : ZMod n) = -x * ((f x).1 : ZMod n))) := by
    intro x hx
    rw [hfval x hx]
    exact Classical.choose_spec (key x hx)
  rw [A343099.Root.nCountM]
  refine Finset.card_le_card_of_injOn f ?_ ?_
  · intro x hx
    have hx2 : x ^ 2 = -2 := (A343099.Root.mem_rootReps.mp hx).1
    have hmem := (hfspec x hx2).1
    exact hmem
  · intro x hxmem y hymem heq
    have hx2 : x ^ 2 = -2 := (A343099.Root.mem_rootReps.mp hxmem).1
    have hy2 : y ^ 2 = -2 := (A343099.Root.mem_rootReps.mp hymem).1
    have hfm : f x ∈ A343099.Root.repeatedCoordSolutionsM n := (hfspec x hx2).1
    have hfx := (hfspec x hx2).2
    have hfy := (hfspec y hy2).2
    rw [← heq] at hfy
    -- `A = (f x).1` is a unit modulo `n`
    have hparith : 0 < (f x).1 ∧ 0 < (f x).2 ∧ 2 * (f x).1 ^ 2 + (f x).2 ^ 2 = n ∧
        (f x).1.Coprime (f x).2 := A343099.Root.mem_repeatedCoordSolutionsM.mp hfm
    have hunit : IsUnit (((f x).1 : ℕ) : ZMod n) :=
      (ZMod.isUnit_iff_coprime _ _).mpr (A343099.Root.coprime_right_of_solution hparith.2.2.1 hparith.2.2.2)
    have hcancel : ∀ z : ZMod n, z * (((f x).1 : ℕ) : ZMod n) = 0 → z = 0 := by
      intro z hz
      have h' : (((f x).1 : ℕ) : ZMod n) * z = 0 := by rw [mul_comm]; exact hz
      exact (IsUnit.mul_right_eq_zero hunit).mp h'
    have hxA : x * (((f x).1 : ℕ) : ZMod n) = ((f x).2 : ZMod n) ∨
        x * (((f x).1 : ℕ) : ZMod n) = -(((f x).2 : ℕ) : ZMod n) := by
      rcases hfx with h | h
      · exact Or.inl h.symm
      · exact Or.inr (by rw [h]; ring)
    have hyA : y * (((f x).1 : ℕ) : ZMod n) = ((f x).2 : ZMod n) ∨
        y * (((f x).1 : ℕ) : ZMod n) = -(((f x).2 : ℕ) : ZMod n) := by
      rcases hfy with h | h
      · exact Or.inl h.symm
      · exact Or.inr (by rw [h]; ring)
    obtain ⟨-, hxl⟩ := A343099.Root.mem_rootReps.mp hxmem
    obtain ⟨-, hyl⟩ := A343099.Root.mem_rootReps.mp hymem
    have hxz : x - y = 0 ∨ x + y = 0 := by
      rcases hxA with hx' | hx' <;> rcases hyA with hy' | hy'
      · left; refine hcancel _ ?_; rw [sub_mul, hx', hy', sub_self]
      · right; refine hcancel _ ?_; rw [add_mul, hx', hy']; ring
      · right; refine hcancel _ ?_; rw [add_mul, hx', hy']; ring
      · left; refine hcancel _ ?_; rw [sub_mul, hx', hy']; ring
    rcases hxz with hz | hz
    · rw [sub_eq_zero] at hz; exact hz
    · have hyx : y = -x := by rw [eq_neg_iff_add_eq_zero, add_comm]; exact hz
      have hval : x.val = y.val := by
        have h1 : x.val ≤ (-x).val := hxl
        have h2 : y.val ≤ (-y).val := hyl
        rw [hyx] at h2 ⊢
        rw [neg_neg] at h2
        omega
      exact ZMod.val_injective n hval

/-- **The exact cardinality transfer.**  For `n % 8 = 3`, `n > 1`, the number of
positive coprime solutions of `2 a ^ 2 + b ^ 2 = n` equals the number of canonical
representatives of the root pairs of `X ^ 2 + 2` modulo `n`; hence it is exactly half
the number of roots.  Both directions are unconditional. -/
theorem card_rootReps_eq_nCount (n : ℕ) [NeZero n] (hn8 : n % 8 = 3) (hn1 : 1 < n) :
    (A343099.Root.rootReps n).card = A343099.Orbit.nCount n :=
  le_antisymm (card_rootReps_le_nCount n hn8) (nCount_le_card_rootReps n hn8)

/-- The same statement as a count of roots in `ZMod n`. -/
theorem two_mul_nCount_eq_card_rootSet (n : ℕ) [NeZero n] (hn8 : n % 8 = 3) (hn1 : 1 < n) :
    2 * A343099.Orbit.nCount n = (A343099.Root.rootSet n).card := by
  rw [A343099.Root.card_rootSet_eq_two_mul hn8, card_rootReps_eq_nCount n hn8 hn1]

/-- **Consequence: existence of a representation of `2a²+b² = n` is exactly the
existence of a root of `-2` modulo `n`.**  (No three-square theorem is used; both
directions are the two halves of the cardinality transfer.) -/
theorem nCount_pos_iff_exists_root (n : ℕ) [NeZero n] (hn8 : n % 8 = 3) (hn1 : 1 < n) :
    0 < A343099.Orbit.nCount n ↔ ∃ x : ZMod n, x ^ 2 = -2 := by
  constructor
  · intro h
    have h2 : 0 < (A343099.Root.rootReps n).card := by
      rw [card_rootReps_eq_nCount n hn8 hn1]; exact h
    obtain ⟨x, hx⟩ := Finset.card_pos.mp h2
    exact ⟨x, (A343099.Root.mem_rootReps.mp hx).1⟩
  · rintro ⟨x, hx⟩
    have hmem : x ∈ A343099.Root.rootSet n := A343099.Root.mem_rootSet.mpr hx
    have hpos : 0 < (A343099.Root.rootSet n).card := Finset.card_pos.mpr ⟨x, hmem⟩
    have h2 : 0 < 2 * A343099.Orbit.nCount n := by
      rw [two_mul_nCount_eq_card_rootSet n hn8 hn1]; exact hpos
    omega

end A343099Track

/-! ## §5. The exact remaining gap to `hPrim n ≤ 2 ^ (ω n - 1)`

The cardinality transfer above pins `nCount` completely: it is the root-pair count.
It says nothing about `hPrim`, the number of reduced primitive forms of discriminant
`-n`.  The target of this swarm,

`∀ n, Bad n → 3 < n → hPrim n ≤ 2 ^ (ω n - 1)`,

is *equivalent* to `hPrim n = 2 ^ (ω n - 1)` on bad `n > 3` (`target_iff_eq_pow`),
because the boundary forms already give `2 ^ (ω n - 1) ≤ hPrim n`
(`A343099.boundaryFormLowerBound`); and it follows from the strictly stronger
statements `hPrim n ≤ nCount n` (`target_of_bridge`, via `rootPairCountBound`) — the
bad-case half of Gauss's correspondence, equivalently
`∀ n, Bad n → 3 < n → 24 * hPrim n ≤ r3prim n` (`A343099.oneSidedGauss_bad_iff`).
What the root count does *not* give is any inequality in that direction: at `n = 35`
(where `n ≡ 3 (mod 8)` but `n` is representable, so `Bad` fails) one has
`hPrim 35 = 2 > 0 = nCount 35` (`bridge_fails_without_bad`), so `Bad` itself carries
all of the content and no purely root-theoretic count can replace it.
-/

namespace A343099Track

open A343099

/-- The bad-case half of the Gauss correspondence, in the exact form in which it is
the missing input for the target.  Equivalent to `OneSidedGauss` on bad `n`
(`A343099.oneSidedGauss_bad_iff`) — a statement about *forms*, not about roots. -/
def ReducedFormCountBridge : Prop :=
  ∀ n : ℕ, Bad n → 3 < n → hPrim n ≤ Orbit.nCount n

/-- The bridge implies the swarm target. -/
theorem target_of_bridge (h : ReducedFormCountBridge) :
    ∀ n : ℕ, Bad n → 3 < n → hPrim n ≤ 2 ^ (n.primeFactors.card - 1) := by
  intro n hb hn
  have h1 : hPrim n ≤ Orbit.nCount n := h n hb hn
  have h2 : Orbit.nCount n ≤ 2 ^ (n.primeFactors.card - 1) := rootPairCountBound n hb.1
  omega

/-- The target is exactly "the reduced-form count is minimal on bad `n`", i.e. the
class group of discriminant `-n` is as small as the genus count allows.  The forward
direction uses the proved boundary lower bound; no unproved input is used. -/
theorem target_iff_eq_pow :
    (∀ n : ℕ, Bad n → 3 < n → hPrim n ≤ 2 ^ (n.primeFactors.card - 1)) ↔
      (∀ n : ℕ, Bad n → 3 < n → hPrim n = 2 ^ (n.primeFactors.card - 1)) := by
  constructor
  · intro h n hb hn
    have h1 : 2 ^ (n.primeFactors.card - 1) ≤ hPrim n :=
      boundaryFormLowerBound n hb.1 (by omega)
    have h2 : hPrim n ≤ 2 ^ (n.primeFactors.card - 1) := h n hb hn
    omega
  · intro h n hb hn
    rw [h n hb hn]

set_option maxRecDepth 100000 in
/-- A kernel-checked witness that the bridge is *not* a general truth: `35 ≡ 3 (mod 8)`
has at least the `2 ^ (ω 35 - 1) = 2` boundary forms of discriminant `-35` but *no*
positive coprime solution of `2a² + b² = 35`, i.e. no root of `-2` modulo `35` at all.
So the `Bad` hypothesis is indispensable, and the exact root count cannot bound `hPrim`
on its own. -/
theorem bridge_fails_without_bad : 0 < hPrim 35 ∧ Orbit.nCount 35 = 0 := by
  refine ⟨?_, by decide⟩
  have h := boundaryFormLowerBound 35 (by decide) (by norm_num)
  have h2 : 1 ≤ 2 ^ ((35).primeFactors.card - 1) := Nat.one_le_two_pow
  omega

/-- Sanity check of the cardinality transfer at `n = 11`: one solution, one root pair. -/
theorem nCount_eleven : Orbit.nCount 11 = 1 ∧ (A343099.Root.rootReps 11).card = 1 := by
  constructor
  · decide
  · rw [card_rootReps_eq_nCount 11 (by decide) (by norm_num)]
    decide

end A343099Track

#print axioms A343099Track.root_tracking
#print axioms A343099Track.exists_rep_with_root
#print axioms A343099Track.card_rootReps_eq_nCount
#print axioms A343099Track.two_mul_nCount_eq_card_rootSet
#print axioms A343099Track.nCount_pos_iff_exists_root
#print axioms A343099Track.target_of_bridge
#print axioms A343099Track.target_iff_eq_pow

/-! ## §6. Prime support from a single root (replacing `OneSidedGauss` by existence)

The project's assembly uses `PrimeSupportObstruction` (`p ∣ n`, `Bad n ⊢ p ≡ 1 or 3 mod 8`)
as an input, derived there from `OneSidedGauss`.  By contrast, one *root* of `-2` modulo
`n` already suffices: the quadratic-reciprocity supplement
`ZMod.exists_sq_eq_neg_two_iff` computes `(-2 / p)`.  By §4 a root exists exactly when
`2a² + b² = n` is soluble, so the prime support follows from the existence of a single
representation, i.e. from Legendre's three-square theorem plus `Bad` — not from Gauss.
-/

namespace A343099Track

open A343099

/-- **Prime support from a root.**  If `X ^ 2 + 2` has a root modulo the odd `n`, then
every prime divisor of `n` is `≡ 1` or `3 (mod 8)`. -/
theorem prime_eight_of_exists_root {n p : ℕ} (hp : p.Prime) (hpn : p ∣ n)
    (hn2 : n % 2 = 1) {x : ZMod n} (hx : x ^ 2 = -2) : p % 8 = 1 ∨ p % 8 = 3 := by
  haveI : Fact p.Prime := ⟨hp⟩
  have hp2 : p ≠ 2 := by
    rintro rfl
    have h2 : (2 : ℕ) ∣ n := hpn
    omega
  have hy : ((ZMod.castHom hpn (ZMod p)) x) ^ 2 = -2 := by
    calc ((ZMod.castHom hpn (ZMod p)) x) ^ 2
        = (ZMod.castHom hpn (ZMod p)) (x ^ 2) := by rw [map_pow]
      _ = (ZMod.castHom hpn (ZMod p)) (-2) := by rw [hx]
      _ = -2 := by
          rw [map_neg]
          exact congrArg Neg.neg (map_ofNat (ZMod.castHom hpn (ZMod p)) 2)
  exact (ZMod.exists_sq_eq_neg_two_iff hp2).mp
    ⟨(ZMod.castHom hpn (ZMod p)) x, by simpa [pow_two] using hy.symm⟩

/-- **Prime support from `nCount > 0`.**  A positive coprime solution of `2a² + b² = n`
forces every prime divisor of `n ≡ 3 (mod 8)` into the classes `1, 3 (mod 8)`. -/
theorem primeSupport_of_nCount_pos {n : ℕ} [NeZero n] (hn8 : n % 8 = 3)
    (h : 0 < A343099.Orbit.nCount n) :
    ∀ p ∈ n.primeFactors, p % 8 = 1 ∨ p % 8 = 3 := by
  obtain ⟨x, hx⟩ := (nCount_pos_iff_exists_root n hn8 (by omega)).mp h
  intro p hp
  obtain ⟨hpp, hpdvd, -⟩ := Nat.mem_primeFactors.mp hp
  exact prime_eight_of_exists_root hpp hpdvd (by omega) hx

/-- The precise input that the classification route needs and that this file does *not*
supply: for every bad `n` a positive coprime solution of `2a² + b² = n` exists.  By §4
this is equivalent to `-2` being a square modulo `n`.  Classically it follows from
Legendre's three-square theorem (every `n ≡ 3 (mod 8)` is a sum of three squares of odd
integers) together with `Bad`, which says that no such representation has three pairwise
distinct odd coordinates — so a repeated coordinate gives `n = x² + 2y²`. -/
def BadHasSolution : Prop := ∀ n : ℕ, Bad n → 0 < A343099.Orbit.nCount n

/-- **`PrimeSupportObstruction` from existence only.**  This replaces the project's
derivation of the prime support from `OneSidedGauss` (`A343099.primeSupport_of_interface`)
by the much weaker hypothesis `BadHasSolution`, which is a consequence of Legendre's
three-square theorem. -/
theorem primeSupport_of_badHasSolution (h : BadHasSolution) : PrimeSupportObstruction := by
  intro n p hb hp hpn
  have hn0 : n ≠ 0 := by have h3 := hb.1; omega
  haveI : NeZero n := ⟨hn0⟩
  exact primeSupport_of_nCount_pos hb.1 (h n hb) p (Nat.mem_primeFactors.mpr ⟨hp, hpn, hn0⟩)

end A343099Track

#print axioms A343099Track.prime_eight_of_exists_root
#print axioms A343099Track.primeSupport_of_nCount_pos
#print axioms A343099Track.primeSupport_of_badHasSolution

/-! ## §7. Legendre's three-square theorem is the only input `BadHasSolution` needs

`A343099.not_pairwise_distinct_squares_of_bad` says that a bad `n` has no three-square
representation with three distinct absolute values.  So a *single* primitive three-square
representation of a bad `n` (which Legendre's theorem supplies for every `n ≡ 3 (mod 8)`)
must have a repeated coordinate, i.e. `n = 2a² + b²`.  Hence
`BadHasSolution` follows from Legendre's three-square theorem, and by §6 so does the
project's `PrimeSupportObstruction`.  Nothing here assumes the representation exists.
-/

namespace A343099Track

open A343099

/-- `2a² + b² = n` in integers gives a positive count of solutions in `nCount`. -/
theorem nCount_pos_of_two_sq {n : ℕ} (hn8 : n % 8 = 3) {A B : ℤ}
    (h2 : 2 * A ^ 2 + B ^ 2 = (n : ℤ)) (hg : Int.gcd A B = 1) :
    0 < A343099.Orbit.nCount n := by
  have hrepr : ((2 * A.natAbs ^ 2 + B.natAbs ^ 2 : ℕ) : ℤ) = (n : ℤ) := by
    have h1 : ((A.natAbs * A.natAbs : ℕ) : ℤ) = A * A := Int.natAbs_mul_self
    have h3 : ((B.natAbs * B.natAbs : ℕ) : ℤ) = B * B := Int.natAbs_mul_self
    have h4 : ((2 * A.natAbs ^ 2 + B.natAbs ^ 2 : ℕ) : ℤ)
        = 2 * ((A.natAbs * A.natAbs : ℕ) : ℤ) + ((B.natAbs * B.natAbs : ℕ) : ℤ) := by
      push_cast; ring
    rw [h4, h1, h3]; linarith [h2]
  have heq : 2 * A.natAbs ^ 2 + B.natAbs ^ 2 = n := by exact_mod_cast hrepr
  have hAN : A.natAbs ≠ 0 := by
    intro hA
    have hA0 : A = 0 := by
      have : A.natAbs = 0 := hA
      exact Int.natAbs_eq_zero.mp this
    rw [hA0, Int.gcd_zero_left] at hg
    have hB : B.natAbs = 1 := hg
    have hn1 : n = 1 := by
      rw [Int.natAbs_eq_iff] at hB
      rcases hB with hB | hB <;> rw [hA0, hB] at h2 <;> nlinarith [h2]
    omega
  have hBN : B.natAbs ≠ 0 := by
    intro hB
    have hB0 : B = 0 := Int.natAbs_eq_zero.mp hB
    rw [hB0] at h2
    have : n % 2 = 0 := by
      have : ((n : ℤ)) % 2 = 0 := by rw [← h2]; omega
      omega
    omega
  have hcop : A.natAbs.Coprime B.natAbs := by
    refine Nat.coprime_iff_gcd_eq_one.mpr ?_
    have h : Int.gcd A B = Nat.gcd A.natAbs B.natAbs := rfl
    rw [← h]; exact hg
  have hmem : (A.natAbs, B.natAbs) ∈ A343099.Orbit.repeatedCoordSolutions n := by
    have : (A.natAbs, B.natAbs) ∈ A343099.Root.repeatedCoordSolutionsM n :=
      A343099.Root.mem_repeatedCoordSolutionsM.mpr
        ⟨Int.natAbs_pos.mpr (Int.natAbs_eq_zero.not.mp hAN), Int.natAbs_pos.mpr
          (Int.natAbs_eq_zero.not.mp hBN), heq, hcop⟩
    simpa [A343099.Root.repeatedCoordSolutionsM, A343099.Orbit.repeatedCoordSolutions] using this
  exact Finset.card_pos.mpr ⟨_, hmem⟩

/-- **`BadHasSolution` from Legendre's three-square theorem.**  The hypothesis is
exactly the classical statement that every `n ≡ 3 (mod 8)` is a sum of three squares
(automatically primitive for such `n`); the proof of `BadHasSolution` from it uses only
`A343099.not_pairwise_distinct_squares_of_bad`. -/
theorem badHasSolution_of_three_squares
    (hL : ∀ n : ℕ, n % 8 = 3 → ∃ p : ℤ × ℤ × ℤ,
      p.1 ^ 2 + p.2.1 ^ 2 + p.2.2 ^ 2 = (n : ℤ) ∧
        Int.gcd p.1 (Int.gcd p.2.1 p.2.2) = 1) :
    BadHasSolution := by
  intro n hb
  obtain ⟨p, hp, hgcd⟩ := hL n hb.1
  have hcoin := A343099.not_pairwise_distinct_squares_of_bad hb hp
  -- the triple gcd controls each of the three pair gcds
  have hgcd' : Nat.gcd p.1.natAbs (Nat.gcd p.2.1.natAbs p.2.2.natAbs) = 1 := hgcd
  have key : ∀ A B : ℤ, 2 * A ^ 2 + B ^ 2 = (n : ℤ) → Int.gcd A B = 1 →
      0 < A343099.Orbit.nCount n := fun A B h2 hg => nCount_pos_of_two_sq hb.1 h2 hg
  by_cases h12 : p.1 ^ 2 = p.2.1 ^ 2
  · refine key p.1 p.2.2 (by linarith [hp, h12]) ?_
    have hnat : p.2.1.natAbs = p.1.natAbs := by
      rcases sq_eq_sq_iff_eq_or_eq_neg.mp h12 with h | h
      · rw [h]
      · rw [h, Int.natAbs_neg]
    have h : Nat.gcd p.1.natAbs p.2.2.natAbs = 1 := by
      rw [hnat, ← Nat.gcd_assoc, Nat.gcd_self] at hgcd'
      exact hgcd'
    show Int.gcd p.1 p.2.2 = 1
    exact h
  · by_cases h23 : p.2.1 ^ 2 = p.2.2 ^ 2
    · refine key p.2.1 p.1 (by linarith [hp, h23]) ?_
      have hnat : p.2.2.natAbs = p.2.1.natAbs := by
        rcases sq_eq_sq_iff_eq_or_eq_neg.mp h23 with h | h
        · rw [h]
        · rw [h, Int.natAbs_neg]
      have h : Nat.gcd p.2.1.natAbs p.1.natAbs = 1 := by
        rw [hnat, Nat.gcd_self] at hgcd'
        exact Nat.gcd_comm _ _ ▸ hgcd'
      show Int.gcd p.2.1 p.1 = 1
      exact h
    · by_cases h13 : p.1 ^ 2 = p.2.2 ^ 2
      · refine key p.1 p.2.1 (by linarith [hp, h13]) ?_
        have hnat : p.2.2.natAbs = p.1.natAbs := by
          rcases sq_eq_sq_iff_eq_or_eq_neg.mp h13 with h | h
          · rw [h]
          · rw [h, Int.natAbs_neg]
        have h : Nat.gcd p.1.natAbs p.2.1.natAbs = 1 := by
          rw [hnat, Nat.gcd_comm p.2.1.natAbs p.1.natAbs, ← Nat.gcd_assoc,
            Nat.gcd_self] at hgcd'
          exact hgcd'
        show Int.gcd p.1 p.2.1 = 1
        exact h
      · exact absurd ⟨h12, h23, h13⟩ hcoin

end A343099Track

#print axioms A343099Track.nCount_pos_of_two_sq
#print axioms A343099Track.badHasSolution_of_three_squares

namespace A343099Track

open A343099

/-- **Composite reduction.**  Legendre's three-square theorem in the class
`n ≡ 3 (mod 8)` implies the project's `PrimeSupportObstruction` outright — no Gauss
correspondence, no `OneSidedGauss`, no exceptional list. -/
theorem primeSupport_of_three_squares
    (hL : ∀ n : ℕ, n % 8 = 3 → ∃ p : ℤ × ℤ × ℤ,
      p.1 ^ 2 + p.2.1 ^ 2 + p.2.2 ^ 2 = (n : ℤ) ∧
        Int.gcd p.1 (Int.gcd p.2.1 p.2.2) = 1) :
    PrimeSupportObstruction :=
  primeSupport_of_badHasSolution (badHasSolution_of_three_squares hL)

end A343099Track

#print axioms A343099Track.primeSupport_of_three_squares
