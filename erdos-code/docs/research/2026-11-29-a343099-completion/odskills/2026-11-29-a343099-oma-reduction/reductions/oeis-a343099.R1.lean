import OMAStatements.S_oeis_a343099
import Mathlib.Algebra.Field.ZMod
import Mathlib.Algebra.Squarefree.Basic
import Mathlib.Data.Finset.Basic
import Mathlib.Data.Fintype.Basic
import Mathlib.Data.Fintype.Pigeonhole
import Mathlib.Data.Nat.ModEq
import Mathlib.Data.Nat.Prime.Defs
import Mathlib.Data.Nat.Sqrt
import Mathlib.Data.Nat.Squarefree
import Mathlib.Data.ZMod.Basic
import Mathlib.NumberTheory.SumFourSquares
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! A343099 reduced to two obligations on its squarefree counterexamples.
The finite sieve and the odd square multiplier argument are proved below. -/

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
  rcases hcases with h | h | h | h <;> rw [h]

/-- A bad number descends to its squarefree part with an odd square multiplier. -/
theorem bad_squarefree_core {n : ℕ} (h : (n % 8 = 3 ∧ ¬ IsSumThreeDistinctOddSquares n)) :
    ∃ d f : ℕ, n = d * f ^ 2 ∧ Squarefree d ∧ f % 2 = 1 ∧ d % 8 = 3 ∧ ¬ IsSumThreeDistinctOddSquares d := by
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
    (hbad : ((d * f ^ 2) % 8 = 3 ∧ ¬ IsSumThreeDistinctOddSquares (d * f ^ 2))) (hm : m ∣ f) : ((d * m ^ 2) % 8 = 3 ∧ ¬ IsSumThreeDistinctOddSquares (d * m ^ 2)) := by
  obtain ⟨k, hk⟩ := hm
  have hodd_prod : (m * k) % 2 = 1 := by simpa only [hk] using hf
  obtain ⟨hmod_m, hmod_k⟩ := odd_factors hodd_prod
  have hmod : (d * m ^ 2) % 8 = 3 := by
    rw [Nat.mul_mod, hd, odd_square_mod_eight hmod_m]
  refine ⟨hmod, ?_⟩
  intro hrep
  have hprod : d * f ^ 2 = d * m ^ 2 * k ^ 2 := by rw [hk]; ring
  apply hbad.2
  rw [hprod]
  exact representable_mul_odd_square hmod_k hrep

private theorem finiteNegative :
    ∀ a b c : Fin 13, a.val < b.val → b.val < c.val →
      (2 * a.val + 1)^2 + (2 * b.val + 1)^2 + (2 * c.val + 1)^2 ∉ exceptions := by
  decide +kernel

/-- The negative direction is unconditional for every listed exception. -/
theorem listed_exception_has_no_representation {n : ℕ} (hn : n ∈ exceptions) :
    ¬ IsSumThreeDistinctOddSquares n := by
  intro h
  rcases h with ⟨a, b, c, hab, hbc, hsum⟩
  have hnBound : n < 628 := by
    simp only [exceptions, Finset.mem_insert, Finset.mem_singleton] at hn
    omega
  have hc : c < 13 := by
    by_contra! hlarge
    have hroot : 27 ≤ 2 * c + 1 := by omega
    have hsquare := Nat.pow_le_pow_left hroot 2
    norm_num at hsquare
    omega
  have ha : a < 13 := by omega
  have hb : b < 13 := by omega
  have hchecked := finiteNegative ⟨a, ha⟩ ⟨b, hb⟩ ⟨c, hc⟩ hab hbc
  exact hchecked (by simpa only [hsum] using hn)

end A343099

namespace A343099.H3Coverage

set_option maxHeartbeats 0 in
set_option maxRecDepth 4096 in
private theorem h3 :
    ∀ d : ℕ, Squarefree d → d % 8 = 3 → d < 100000000 →
    (∀ p : ℕ, Nat.Prime p → p ∣ d → p % 8 = 1 ∨ p % 8 = 3) →
    (∀ q : ℕ, Nat.Prime q → q % 2 = 1 → 4 * q^2 < d →
      ∀ r : ℕ, 0 < r → r < q → (r^2 + d) % q ≠ 0) →
    d ∈ ({3, 11, 19, 43, 51, 67, 123, 163, 187, 267, 627} : Finset ℕ) := by
  let cutoff : ℕ := 100000000
  let threshold : ℕ := 37636
  let cores : Finset ℕ := {3, 11, 19, 43, 51, 67, 123, 163, 187, 267, 627}

  let Support (d : ℕ) : Prop :=
    ∀ p : ℕ, p.Prime → p ∣ d → p % 8 = 1 ∨ p % 8 = 3

  let NoSmallSplit (d : ℕ) : Prop :=
    ∀ q : ℕ, q.Prime → q % 2 = 1 → 4 * q^2 < d →
      ∀ r : ℕ, 0 < r → r < q → (r^2 + d) % q ≠ 0

  let Gate := ℕ × ℕ

  /- A bit set at residue `r` records that the gate keeps `r`. -/
  let passes (g : Gate) (d : ℕ) : Bool := g.2.testBit (d % g.1)

  let primeGates : List Gate :=
    [(3, 3), (5, 12), (7, 22), (11, 571), (13, 2532), (17, 23785),
      (19, 199411), (23, 340830), (29, 204397836), (31, 303908790),
      (37, 41370444132), (41, 328519579849), (43, 3678700564051),
      (47, 4626135339998), (53, 3697175711994156), (59, 156326468341437115),
      (61, 642916798280633796), (67, 61808106872519771731),
      (71, 20052041432995567486), (73, 384875580742593342625),
      (79, 89932533647391829339958), (83, 2911111237809585785085595),
      (89, 92163013807473543562719433), (97, 6380052750319376475725948065)]

  let SupportedZero (q r : ℕ) : Prop := r = 0 → q % 8 = 1 ∨ q % 8 = 3

  let validGate (g : Gate) : Prop :=
    g.1.Prime ∧ g.1 % 2 = 1 ∧ 4 * g.1^2 ≤ threshold ∧
      ∀ s : Fin g.1, SupportedZero g.1 s.val →
        (∀ r : Fin g.1, 0 < r.val → (r.val^2 + s.val) % g.1 ≠ 0) →
        g.2.testBit s.val = true

  have primeGatesValid : ∀ g ∈ primeGates, validGate g := by
    have checked : primeGates.all (fun g => decide (validGate g)) = true := by decide +kernel
    intro g h
    exact of_decide_eq_true (List.all_eq_true.mp checked g h)

  have supportedZero {q d : ℕ} (hprime : q.Prime) (hs : Support d) :
      SupportedZero q (d % q) := by
    intro h
    exact hs q hprime (Nat.dvd_of_mod_eq_zero h)

  have passes_of_hypotheses {d : ℕ} {g : Gate} (hg : validGate g)
      (hs : Support d) (hn : NoSmallSplit d) (hsize : 4 * g.1^2 < d) : passes g d = true := by
    obtain ⟨hprime, hodd, _, hmask⟩ := hg
    apply hmask ⟨d % g.1, Nat.mod_lt _ hprime.pos⟩ (supportedZero hprime hs)
    intro r hr
    have h := hn g.1 hprime hodd hsize r.val hr r.isLt
    simpa only [Nat.add_mod_mod] using h

  let lowGate (d : ℕ) (g : Gate) : Bool :=
    decide (SupportedZero g.1 (d % g.1)) && (decide (d ≤ 4 * g.1^2) || passes g d)

  have lowGateTrue {d : ℕ} {g : Gate} (hg : validGate g)
      (hs : Support d) (hn : NoSmallSplit d) : lowGate d g = true := by
    unfold lowGate
    rw [decide_eq_true (supportedZero hg.1 hs), Bool.true_and]
    by_cases hd : d ≤ 4 * g.1^2
    · simp [hd]
    · simp [hd, passes_of_hypotheses hg hs hn (Nat.lt_of_not_ge hd)]

  let lowOK (d : ℕ) : Bool :=
    decide (d ≤ threshold) && decide (d % 9 ≠ 0) && primeGates.all (lowGate d)

  have checkLow : ∀ i : Fin 37, ∀ j : Fin 128,
      let d := 8 * (128 * i.val + j.val) + 3
      lowOK d = true → d ∈ cores := by decide +kernel

  have belowThreshold {d : ℕ} (hmod : d % 8 = 3) (hd : d ≤ threshold)
      (h9 : ¬ 9 ∣ d) (hs : Support d) (hn : NoSmallSplit d) : d ∈ cores := by
    have hi : d / 8 / 128 < 37 := by unfold threshold at hd; omega
    have hj : d / 8 % 128 < 128 := by omega
    have hrepr : 8 * (128 * (d / 8 / 128) + d / 8 % 128) + 3 = d := by omega
    have hd9 : d % 9 ≠ 0 := fun h => h9 (Nat.dvd_of_mod_eq_zero h)
    have hfilters : primeGates.all (lowGate d) = true :=
      List.all_eq_true.mpr (fun g hg => lowGateTrue (primeGatesValid g hg) hs hn)
    have hchecked := checkLow ⟨d / 8 / 128, hi⟩ ⟨d / 8 % 128, hj⟩
    dsimp only at hchecked
    rw [hrepr] at hchecked
    exact hchecked (by simp [lowOK, hd, hd9, hfilters])

  let wheelGates : List Gate := (primeGates.take 7).drop 1
  let finalGates : List Gate := primeGates.drop 7

  let leavesExcluded (r : ℕ) : Bool :=
    decide (r ≤ threshold) || !(finalGates.all (fun g => passes g r))

  /- Splitting one residue modulo `m` into all lifts modulo `m * g.1`. -/
  let checkWheel (gates : List Gate) (m r : ℕ) : Bool :=
    gates.foldr (fun g next (mr : ℕ × ℕ) => (List.range g.1).all fun k =>
      let s := mr.2 + mr.1 * k
      decide (cutoff ≤ s) || !(passes g s) || next (mr.1 * g.1, s))
      (fun mr => leavesExcluded mr.2) (m, r)

  let expandedModulus (gates : List Gate) (m : ℕ) : ℕ :=
    gates.foldl (fun v g => v * g.1) m

  have wheelSound (gates : List Gate) {d m r : ℕ}
      (hm : d % m = r) (hd : d < cutoff) (hlarge : cutoff ≤ expandedModulus gates m)
      (hpassed : ∀ g ∈ gates, 0 < g.1 ∧ passes g d = true)
      (hchecked : checkWheel gates m r = true) : leavesExcluded d = true := by
    induction gates generalizing m r with
    | nil =>
        have hlt : d < m := Nat.lt_of_lt_of_le hd hlarge
        have heq : d = r := (Nat.mod_eq_of_lt hlt).symm.trans hm
        change leavesExcluded r = true at hchecked
        simpa only [heq] using hchecked
    | cons g rest ih =>
        obtain ⟨hg, hgood⟩ := hpassed g (by simp)
        let k := d / m % g.1
        have hk : k ∈ List.range g.1 := List.mem_range.mpr (Nat.mod_lt _ hg)
        have hs : d % (m * g.1) = r + m * k := by rw [Nat.mod_mul, hm]
        have hsmall : ¬ cutoff ≤ r + m * k := by
          rw [← hs]
          exact Nat.not_le.mpr (Nat.lt_of_le_of_lt (Nat.mod_le _ _) hd)
        have hnextPass : passes g (r + m * k) = true := by
          change g.2.testBit ((r + m * k) % g.1) = true
          rw [← hs, Nat.mod_mul_left_mod]
          exact hgood
        have hnext := List.all_eq_true.mp hchecked k hk
        simp only [hsmall, decide_false, hnextPass, Bool.not_true, Bool.false_or] at hnext
        exact ih hs hlarge (fun f hf => hpassed f (List.mem_cons_of_mem _ hf)) hnext

  have passNine {d : ℕ} (h9 : ¬ 9 ∣ d) (h3 : passes (3, 3) d = true) :
      passes (9, 218) d = true := by
    have checked : ∀ r : Fin 9, r.val ≠ 0 → passes (3, 3) r.val = true →
        (218 : ℕ).testBit r.val = true := by decide +kernel
    apply checked ⟨d % 9, by omega⟩ (fun h => h9 (Nat.dvd_of_mod_eq_zero h))
    have hmod : d % 9 % 3 = d % 3 := Nat.mod_mod_of_dvd d (by decide)
    simpa [passes, hmod] using h3

  have checkHigh : ∀ k : Fin 9, let r := 3 + 8 * k.val
      passes (9, 218) r = true → checkWheel wheelGates 72 r = true := by decide +kernel

  have aboveThreshold {d : ℕ} (hmod : d % 8 = 3) (hd : d < cutoff)
      (hl : threshold < d) (h9 : ¬ 9 ∣ d) (hs : Support d) (hn : NoSmallSplit d) : False := by
    have highPass (g : Gate) (hg : g ∈ primeGates) : 0 < g.1 ∧ passes g d = true := by
      have valid := primeGatesValid g hg
      exact ⟨valid.1.pos, passes_of_hypotheses valid hs hn (Nat.lt_of_le_of_lt valid.2.2.1 hl)⟩
    have hk : d / 8 % 9 < 9 := by omega
    have hr : d % 72 = 3 + 8 * (d / 8 % 9) := by
      change d % (8 * 9) = 3 + 8 * (d / 8 % 9)
      rw [Nat.mod_mul, hmod]
    have h3 : passes (3, 3) d = true := (highPass _ (by simp [primeGates])).2
    have hpass : passes (9, 218) (3 + 8 * (d / 8 % 9)) = true := by
      rw [← hr]
      have hmod9 : d % 72 % 9 = d % 9 := Nat.mod_mod_of_dvd d (by decide)
      simpa [passes, hmod9] using passNine h9 h3
    have hchecked := checkHigh ⟨d / 8 % 9, hk⟩ hpass
    have hwhole := wheelSound wheelGates hr hd (by decide : cutoff ≤ expandedModulus wheelGates 72)
      (fun g hg => highPass g (List.mem_of_mem_take (List.mem_of_mem_drop hg))) hchecked
    have hfinal : finalGates.all (fun g => passes g d) = true :=
      List.all_eq_true.mpr (fun g hg => (highPass g (List.mem_of_mem_drop hg)).2)
    simp [leavesExcluded, Nat.not_le_of_gt hl, hfinal] at hwhole

  /- The entire bounded sieve needs only the `3^2` obstruction from squarefreeness. -/
  have h3_of_nine_not_dvd :
      ∀ d : ℕ, ¬ 9 ∣ d → d % 8 = 3 → d < 100000000 →
        Support d → NoSmallSplit d →
        d ∈ ({3, 11, 19, 43, 51, 67, 123, 163, 187, 267, 627} : Finset ℕ) := by
    intro d h9 hmod hd hs hn
    by_cases hl : d ≤ threshold
    · exact belowThreshold hmod hl h9 hs hn
    · exact (aboveThreshold hmod hd (Nat.lt_of_not_ge hl) h9 hs hn).elim

  /- The exact unfolded H3 proposition from erdos-code issue #339. -/
  intro d hsf hmod hd hs hn
  have h9 : ¬ 9 ∣ d := by
    intro hdvd
    have hu : IsUnit (3 : ℕ) := hsf 3 (show 3 * 3 ∣ d from hdvd)
    have heq := Nat.isUnit_iff.mp hu
    omega
  exact h3_of_nine_not_dvd d h9 hmod hd hs hn
end A343099.H3Coverage

namespace A343099.Consolidated

open OMA.S_oeis_a343099

private theorem odd_coordinates {a b c : ℕ}
    (h : (a^2 + b^2 + c^2) % 8 = 3) :
    a % 2 = 1 ∧ b % 2 = 1 ∧ c % 2 = 1 := by
  have checked : ∀ x y z : Fin 8,
      (x.val^2 + y.val^2 + z.val^2) % 8 = 3 →
      x.val % 2 = 1 ∧ y.val % 2 = 1 ∧ z.val % 2 = 1 := by decide +kernel
  have modEight (n : ℕ) : Nat.ModEq 8 (n % 8) n := by simp [Nat.ModEq]
  have sumMod := (((modEight a).pow 2).add ((modEight b).pow 2)).add ((modEight c).pow 2)
  have hsum : ((a % 8)^2 + (b % 8)^2 + (c % 8)^2) % 8 = 3 :=
    (show ((a % 8)^2 + (b % 8)^2 + (c % 8)^2) % 8 = (a^2 + b^2 + c^2) % 8 from sumMod).trans h
  have hresult := checked ⟨a % 8, by omega⟩ ⟨b % 8, by omega⟩ ⟨c % 8, by omega⟩ hsum
  exact (by simpa only [Nat.mod_mod_of_dvd _ (by decide : 2 ∣ 8)] using hresult)

private theorem representation_of_sorted_odds {n a b c : ℕ}
    (ha : a % 2 = 1) (hb : b % 2 = 1) (hc : c % 2 = 1)
    (hab : a < b) (hbc : b < c) (hn : n = a^2 + b^2 + c^2) :
    IsSumThreeDistinctOddSquares n := by
  have ha' : a = 2 * (a / 2) + 1 := by omega
  have hb' : b = 2 * (b / 2) + 1 := by omega
  have hc' : c = 2 * (c / 2) + 1 := by omega
  refine ⟨a / 2, b / 2, c / 2, by omega, by omega, ?_⟩
  rwa [← ha', ← hb', ← hc']

/-- Integer witnesses with unequal squares give the exact registered predicate. -/
theorem representation_of_signed_squares {n : ℕ} {u v w : ℤ}
    (hmod : n % 8 = 3) (hn : (n : ℤ) = u^2 + v^2 + w^2)
    (huv : u^2 ≠ v^2) (huw : u^2 ≠ w^2) (hvw : v^2 ≠ w^2) :
    IsSumThreeDistinctOddSquares n := by
  set a := u.natAbs
  set b := v.natAbs
  set c := w.natAbs
  have square_cast (x : ℤ) : ((x.natAbs^2 : ℕ) : ℤ) = x^2 := by
    simp [sq_abs]
  have aSq : ((a^2 : ℕ) : ℤ) = u^2 := square_cast u
  have bSq : ((b^2 : ℕ) : ℤ) = v^2 := square_cast v
  have cSq : ((c^2 : ℕ) : ℤ) = w^2 := square_cast w
  have hnNat : n = a^2 + b^2 + c^2 := by
    exact_mod_cast (show (n : ℤ) = ((a^2 : ℕ) : ℤ) + ((b^2 : ℕ) : ℤ) + ((c^2 : ℕ) : ℤ) by
      rw [aSq, bSq, cSq, hn])
  obtain ⟨ha, hb, hc⟩ := odd_coordinates (hnNat ▸ hmod)
  have hab : a ≠ b := fun he => huv (by rw [← aSq, ← bSq, he])
  have hac : a ≠ c := fun he => huw (by rw [← aSq, ← cSq, he])
  have hbc : b ≠ c := fun he => hvw (by rw [← bSq, ← cSq, he])
  rcases lt_or_gt_of_ne hab with hab' | hba
  · rcases lt_or_gt_of_ne hbc with hbc' | hcb
    · exact representation_of_sorted_odds ha hb hc hab' hbc' hnNat
    · rcases lt_or_gt_of_ne hac with hac' | hca
      · exact representation_of_sorted_odds ha hc hb hac' hcb (by omega)
      · exact representation_of_sorted_odds hc ha hb hca hab' (by omega)
  · rcases lt_or_gt_of_ne hac with hac' | hca
    · exact representation_of_sorted_odds hb ha hc hba hac' (by omega)
    · rcases lt_or_gt_of_ne hbc with hbc' | hcb
      · exact representation_of_sorted_odds hb hc ha hbc' hca (by omega)
      · exact representation_of_sorted_odds hc hb ha hcb hba (by omega)


end A343099.Consolidated

namespace A343099.Consolidated.PrimeNormTwo

private theorem no_prime_square {p : ℕ} (hp : p.Prime) (x : ℕ) : x^2 ≠ p := by
  intro he
  have hd : x ∣ p := by rw [← he, pow_two]; exact dvd_mul_right _ _
  rcases (Nat.dvd_prime hp).1 hd with h | h
  · rw [h] at he
    exact hp.ne_one (by omega)
  · rw [h] at he
    nlinarith only [he, hp.two_le]

private theorem natAbs_sub_bound {a b m : ℕ} (ha : a ≤ m) (hb : b ≤ m) :
    ((a : ℤ) - (b : ℤ)).natAbs ≤ m := by
  have h : |(a : ℤ) - (b : ℤ)| ≤ (m : ℤ) := by
    rw [abs_le]
    omega
  rw [← Int.natCast_natAbs] at h
  exact_mod_cast h

/-- The norm-two supplier in the split prime lifting branch. -/
theorem prime_eq_sq_add_two_sq {p : ℕ} (hp : p.Prime) (hpodd : p % 2 = 1)
    (t : ZMod p) (ht : t^2 = -2) :
    ∃ x y : ℕ, 0 < x ∧ 0 < y ∧ p = x^2 + 2*y^2 := by
  have : NeZero p := ⟨hp.ne_zero⟩
  let m := p.sqrt
  let code : Fin (m+1) × Fin (m+1) → ZMod p :=
    fun u => (u.1.val : ZMod p) - t * (u.2.val : ZMod p)
  have hcard : Fintype.card (ZMod p) < Fintype.card (Fin (m+1) × Fin (m+1)) := by
    simpa only [ZMod.card, Fintype.card_prod, Fintype.card_fin] using Nat.lt_succ_sqrt p
  obtain ⟨u, v, huv, hcode⟩ := Fintype.exists_ne_map_eq_of_card_lt code hcard
  let X : ℤ := (u.1.val : ℤ) - (v.1.val : ℤ)
  let Y : ℤ := (u.2.val : ℤ) - (v.2.val : ℤ)
  let x := X.natAbs
  let y := Y.natAbs
  have hx : x ≤ m := natAbs_sub_bound (by omega) (by omega)
  have hy : y ≤ m := natAbs_sub_bound (by omega) (by omega)
  have msmall : m^2 < p :=
    lt_of_le_of_ne (Nat.sqrt_le' p) (no_prime_square hp m)
  have hsumSmall : x^2 + 2*y^2 < 3*p := by
    have hx2 := Nat.pow_le_pow_left hx 2
    have hy2 := Nat.pow_le_pow_left hy 2
    omega
  have hsumPos : 0 < x^2 + 2*y^2 := by
    by_contra! h
    have hzeroX : x = 0 := by
      by_contra! hx
      have : 0 < x^2 := by positivity
      omega
    have hzeroY : y = 0 := by
      by_contra! hy
      have : 0 < y^2 := by positivity
      omega
    change X.natAbs = 0 at hzeroX
    change Y.natAbs = 0 at hzeroY
    have heX := Int.natAbs_eq_zero.mp hzeroX
    have heY := Int.natAbs_eq_zero.mp hzeroY
    apply huv
    apply Prod.ext
    · apply Fin.ext
      dsimp [X] at heX
      omega
    · apply Fin.ext
      dsimp [Y] at heY
      omega
  have relation : (X : ZMod p) = t * (Y : ZMod p) := by
    dsimp [code] at hcode
    simp only [X, Y, Int.cast_sub, Int.cast_natCast]
    linear_combination hcode
  have hzero : ((X^2 + 2*Y^2 : ℤ) : ZMod p) = 0 := by
    push_cast
    rw [relation, mul_pow, ht]
    ring
  have hdivInt : (p : ℤ) ∣ X^2 + 2*Y^2 := (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).1 hzero
  have hnorm : ((x^2 + 2*y^2 : ℕ) : ℤ) = X^2 + 2*Y^2 := by
    simp [x, y, sq_abs]
  have hdiv : p ∣ x^2 + 2*y^2 := by
    rw [← hnorm] at hdivInt
    exact_mod_cast hdivInt
  obtain ⟨k, hk⟩ := hdiv
  have kpos : 0 < k := by
    by_contra! hn
    have hk0 : k = 0 := by omega
    rw [hk, hk0, Nat.mul_zero] at hsumPos
    exact (Nat.lt_irrefl 0) hsumPos
  have ksmall : k < 3 := by
    by_contra! hk3
    have hle : 3*p ≤ x^2 + 2*y^2 := by
      rw [hk, Nat.mul_comm 3 p]
      exact Nat.mul_le_mul_left p hk3
    exact (not_le_of_gt hsumSmall) hle
  have hchoose (x y : ℕ) (he : p = x^2 + 2*y^2) : 0 < x ∧ 0 < y := by
    constructor
    · by_contra! h
      have hx0 : x = 0 := by omega
      simp [hx0] at he
      omega
    · by_contra! h
      have hy0 : y = 0 := by omega
      simp [hy0] at he
      exact no_prime_square hp x he.symm
  have kcases : k = 1 ∨ k = 2 := by omega
  rcases kcases with hk1 | hk2
  · have he : p = x^2 + 2*y^2 := by simpa [hk1] using hk.symm
    exact ⟨x, y, (hchoose x y he).1, (hchoose x y he).2, he⟩
  · have twoP : x^2 + 2*y^2 = p * 2 := by simpa [hk2] using hk
    have xsqEven : x^2 % 2 = 0 := by omega
    have xEven : x % 2 = 0 := by
      by_contra! hx
      have hx1 : x % 2 = 1 := by omega
      rw [Nat.pow_mod, hx1] at xsqEven
      omega
    let j := x / 2
    have hex : x = 2*j := by dsimp [j]; omega
    have he : p = y^2 + 2*j^2 := by
      rw [hex] at twoP
      nlinarith only [twoP]
    exact ⟨y, j, (hchoose y j he).1, (hchoose y j he).2, he⟩


end A343099.Consolidated.PrimeNormTwo

namespace A343099.Consolidated.SplitLift

open OMA.S_oeis_a343099

set_option maxHeartbeats 0 in
private theorem prime_lift_when_split {d p : ℕ} (hd : d ∈ ({3, 11, 19, 43, 51, 67, 123, 163, 187, 267, 627} : Finset ℕ))
    (hp : p.Prime) (hpodd : p % 2 = 1) (t : ZMod p) (ht : t^2 = -2)
    (hnot : ¬ (p = 3 ∧ (d = 3 ∨ d = 11))) :
    IsSumThreeDistinctOddSquares (d*p^2) := by
  let U {R : Type} [CommRing R] (a b x y : R) : R :=
    (x^2 + 2*y^2)*a + 2*x*y*b

  let V {R : Type} [CommRing R] (a b x y : R) : R :=
    (x^2 + 2*y^2)*a - 2*x*y*b

  let W {R : Type} [CommRing R] (b x y : R) : R :=
    (x^2 - 2*y^2)*b

  let Row := ℕ × ℕ × ℕ × ℕ

  let rows : List Row :=
    [⟨19,3,1,7⟩, ⟨43,3,5,5⟩, ⟨51,5,1,5⟩, ⟨67,3,7,7⟩, ⟨123,7,5,5⟩,
     ⟨163,9,1,11⟩, ⟨187,9,5,5⟩, ⟨267,11,5,5⟩, ⟨627,17,7,7⟩]

  let valid (row : Row) : Prop :=
    0 < row.2.1 ∧ 0 < row.2.2.1 ∧ 1 < row.2.2.2 ∧ row.1 = 2*row.2.1^2 + row.2.2.1^2 ∧
      ∀ x y : Fin row.2.2.2,
        let a : ZMod row.2.2.2 := row.2.1
        let b : ZMod row.2.2.2 := row.2.2.1
        let X : ZMod row.2.2.2 := x.val
        let Y : ZMod row.2.2.2 := y.val
        (U a b X Y ^ 2 = W b X Y ^ 2 ∨ V a b X Y ^ 2 = W b X Y ^ 2) →
        x.val = 0 ∧ y.val = 0

  have all_valid : ∀ row ∈ rows, valid row := by
    have checked : rows.all (fun row => decide (valid row)) = true := by decide +kernel
    intro row h
    exact of_decide_eq_true (List.all_eq_true.mp checked row h)

  have rows_cover : ∀ d ∈ ({3, 11, 19, 43, 51, 67, 123, 163, 187, 267, 627} : Finset ℕ), d ≠ 3 → d ≠ 11 →
      ∃ row ∈ rows, row.1 = d := by decide +kernel

  have prime_eq_three {p : ℕ} (hp : p.Prime) (h : 3 ∣ p) : p = 3 := by
    rcases (Nat.dvd_prime hp).1 h with h1 | h3
    · omega
    · exact h3.symm

  have modulus_square_impossible {p q x y : ℕ} (hp : p.Prime)
      (hq : 1 < q) (hpxy : p = x^2 + 2*y^2) (hqx : q ∣ x) (hqy : q ∣ y) : False := by
    obtain ⟨k, hk⟩ := hqx
    obtain ⟨l, hl⟩ := hqy
    have hbig : q*q ∣ p := ⟨k^2 + 2*l^2, by rw [hpxy, hk, hl]; ring⟩
    have hqp : q ∣ p := dvd_trans (dvd_mul_right q q) hbig
    rcases (Nat.dvd_prime hp).1 hqp with h | h
    · omega
    · have bound := Nat.le_of_dvd hp.pos hbig
      nlinarith only [bound, h, hq]

  have row_forbids_collision {p x y : ℕ} (hp : p.Prime)
      (hpxy : p = x^2 + 2*y^2) {row : Row} (hrow : valid row) :
      ¬ (U (row.2.1 : ℤ) row.2.2.1 x y ^ 2 = W (row.2.2.1 : ℤ) x y ^ 2 ∨
         V (row.2.1 : ℤ) row.2.2.1 x y ^ 2 = W (row.2.2.1 : ℤ) x y ^ 2) := by
    intro collision
    obtain ⟨_, _, hq, _, hchecked⟩ := hrow
    have hqpos : 0 < row.2.2.2 := by omega
    have hx : ((x % row.2.2.2 : ℕ) : ZMod row.2.2.2) = (x : ZMod row.2.2.2) :=
      (ZMod.natCast_eq_natCast_iff' _ _ _).2 (Nat.mod_mod _ _)
    have hy : ((y % row.2.2.2 : ℕ) : ZMod row.2.2.2) = (y : ZMod row.2.2.2) :=
      (ZMod.natCast_eq_natCast_iff' _ _ _).2 (Nat.mod_mod _ _)
    have hsmall := hchecked ⟨x % row.2.2.2, Nat.mod_lt _ hqpos⟩ ⟨y % row.2.2.2, Nat.mod_lt _ hqpos⟩
    have rootsZero : x % row.2.2.2 = 0 ∧ y % row.2.2.2 = 0 := by
      apply hsmall
      dsimp only
      rw [hx, hy]
      rcases collision with h | h
      · left
        simpa [U, W] using congrArg (fun z : ℤ => (z : ZMod row.2.2.2)) h
      · right
        simpa [V, W] using congrArg (fun z : ℤ => (z : ZMod row.2.2.2)) h
    exact modulus_square_impossible hp hq hpxy
      (Nat.dvd_of_mod_eq_zero rootsZero.1) (Nat.dvd_of_mod_eq_zero rootsZero.2)

  have special_three {p x y : ℕ} (hp : p.Prime) (hx : 0 < x) (hy : 0 < y)
      (hpxy : p = x^2 + 2*y^2) (collision :
        U (1 : ℤ) 1 x y ^ 2 = W (1 : ℤ) x y ^ 2 ∨
        V (1 : ℤ) 1 x y ^ 2 = W (1 : ℤ) x y ^ 2) : p = 3 := by
    have hx' : (0 : ℤ) < x := by exact_mod_cast hx
    have hy' : (0 : ℤ) < y := by exact_mod_cast hy
    rcases collision with he | he
    · rcases sq_eq_sq_iff_eq_or_eq_neg.mp he with h | h
      · unfold U W at h
        nlinarith only [h, mul_pos hx' hy', pow_pos hy' 2]
      · unfold U W at h
        nlinarith only [h, mul_pos hx' hy', pow_pos hx' 2]
    · apply prime_eq_three hp
      rcases sq_eq_sq_iff_eq_or_eq_neg.mp he with h | h
      · unfold V W at h
        have hfac : (2 * (y : ℤ)) * (2*y-x) = 0 := by linear_combination h
        have hrel : (2 : ℤ)*y - x = 0 := (mul_eq_zero.mp hfac).resolve_left (by positivity)
        have hxy : x = 2*y := by omega
        exact ⟨2*y^2, by rw [hpxy, hxy]; ring⟩
      · unfold V W at h
        have hfac : (2 * (x : ℤ)) * (x-y) = 0 := by linear_combination h
        have hrel : (x : ℤ)-y = 0 := (mul_eq_zero.mp hfac).resolve_left (by positivity)
        have hxy : x = y := by omega
        exact ⟨y^2, by rw [hpxy, hxy]; ring⟩

  have special_eleven {p x y : ℕ} (hp : p.Prime) (hpxy : p = x^2 + 2*y^2)
      (collision :
        U (1 : ℤ) 3 x y ^ 2 = W (3 : ℤ) x y ^ 2 ∨
        V (1 : ℤ) 3 x y ^ 2 = W (3 : ℤ) x y ^ 2) : p = 3 := by
    apply prime_eq_three hp
    have hP : (p : ℤ) = (x : ℤ)^2 + 2*(y : ℤ)^2 := by exact_mod_cast hpxy
    have hW : (3 : ℤ) ∣ W (3 : ℤ) x y := ⟨(x : ℤ)^2 - 2*(y : ℤ)^2, by unfold W; ring⟩
    have hshift : (3 : ℤ) ∣ 2*(x : ℤ)*y*3 := ⟨2*(x : ℤ)*y, by ring⟩
    have divisibility (v : ℤ) (h : v^2 = W (3 : ℤ) x y ^ 2) : (3 : ℤ) ∣ v := by
      rcases sq_eq_sq_iff_eq_or_eq_neg.mp h with he | he
      · rw [he]
        exact hW
      · rw [he]
        exact dvd_neg.mpr hW
    have hdvd : (3 : ℤ) ∣ (p : ℤ) := by
      rcases collision with h | h
      · have hdiff := dvd_sub (divisibility _ h) hshift
        have heq : (p : ℤ) = U (1 : ℤ) 3 x y - 2*(x : ℤ)*y*3 := by
          rw [hP]
          unfold U
          ring
        rw [heq]
        exact hdiff
      · have hsum := dvd_add (divisibility _ h) hshift
        have heq : (p : ℤ) = V (1 : ℤ) 3 x y + 2*(x : ℤ)*y*3 := by
          rw [hP]
          unfold V
          ring
        rw [heq]
        exact hsum
    exact_mod_cast hdvd

  have build_representation {d p a b x y : ℕ}
      (hd : d % 8 = 3) (ha : 0 < a) (hb : 0 < b) (hx : 0 < x) (hy : 0 < y)
      (hpodd : p % 2 = 1) (hpxy : p = x^2 + 2*y^2) (hcore : d = 2*a^2+b^2)
      (avoid : ¬ (U (a : ℤ) b x y ^ 2 = W (b : ℤ) x y ^ 2 ∨
                  V (a : ℤ) b x y ^ 2 = W (b : ℤ) x y ^ 2)) :
      IsSumThreeDistinctOddSquares (d*p^2) := by
    have modEight : p^2 % 8 = 1 := by
      have h : p % 8 = 1 ∨ p % 8 = 3 ∨ p % 8 = 5 ∨ p % 8 = 7 := by omega
      rw [Nat.pow_mod]
      rcases h with h | h | h | h <;> rw [h]
    have hmod : (d*p^2) % 8 = 3 := by rw [Nat.mul_mod, hd, modEight]
    have norm : ((d*p^2 : ℕ) : ℤ) =
        U (a : ℤ) b x y ^ 2 + V (a : ℤ) b x y ^ 2 + W (b : ℤ) x y ^ 2 := by
      rw [hpxy, hcore]
      push_cast
      unfold U V W
      ring
    have aPos : (0 : ℤ) < a := by exact_mod_cast ha
    have bPos : (0 : ℤ) < b := by exact_mod_cast hb
    have xPos : (0 : ℤ) < x := by exact_mod_cast hx
    have yPos : (0 : ℤ) < y := by exact_mod_cast hy
    have diff : U (a : ℤ) b x y ^ 2 - V (a : ℤ) b x y ^ 2 =
        8*((x : ℤ)^2+2*(y : ℤ)^2)*a*x*y*b := by unfold U V; ring
    have positive : 0 < 8*((x : ℤ)^2+2*(y : ℤ)^2)*a*x*y*b := by positivity
    have huv : U (a : ℤ) b x y ^ 2 ≠ V (a : ℤ) b x y ^ 2 := by
      intro h
      rw [h, sub_self] at diff
      omega
    exact representation_of_signed_squares hmod norm huv
      (fun h => avoid (Or.inl h)) (fun h => avoid (Or.inr h))

  /- Exact split prime lifting for every core, except the two stated pairs. -/
  obtain ⟨x, y, hx, hy, hpxy⟩ := PrimeNormTwo.prime_eq_sq_add_two_sq hp hpodd t ht
  have coreMod : ∀ d ∈ ({3, 11, 19, 43, 51, 67, 123, 163, 187, 267, 627} : Finset ℕ), d % 8 = 3 := by decide +kernel
  have hmod := coreMod d hd
  by_cases d3 : d = 3
  · subst d
    exact build_representation hmod (by decide) (by decide) hx hy hpodd hpxy
      (show 3 = 2*1^2+1^2 by decide)
      (fun h => hnot ⟨special_three hp hx hy hpxy h, Or.inl rfl⟩)
  by_cases d11 : d = 11
  · subst d
    exact build_representation hmod (by decide) (by decide) hx hy hpodd hpxy
      (show 11 = 2*1^2+3^2 by decide)
      (fun h => hnot ⟨special_eleven hp hpxy h, Or.inr rfl⟩)
  obtain ⟨row, hrow, he⟩ := rows_cover d hd d3 d11
  obtain ⟨ha, hb, _, hcore, _⟩ := all_valid row hrow
  exact build_representation hmod ha hb hx hy hpodd hpxy (he ▸ hcore)
    (row_forbids_collision hp hpxy (all_valid row hrow))
end A343099.Consolidated.SplitLift

namespace A343099.Consolidated.NonsplitLift

open OMA.S_oeis_a343099

set_option maxHeartbeats 0 in
private theorem prime_lift_when_nonsplit {d p : ℕ} (hd : d ∈ ({3, 11, 19, 43, 51, 67, 123, 163, 187, 267, 627} : Finset ℕ))
    (hp : p.Prime) (hpodd : p % 2 = 1) (hnonsplit : ∀ t : ZMod p, t^2 ≠ -2) :
    IsSumThreeDistinctOddSquares (d*p^2) := by
  let diagOne {R : Type} [CommRing R] (w x y z : R) := w^2+x^2-y^2-z^2
  let diagTwo {R : Type} [CommRing R] (w x y z : R) := w^2-x^2+y^2-z^2
  let diagThree {R : Type} [CommRing R] (w x y z : R) := w^2-x^2-y^2+z^2

  let rotate {R : Type} [CommRing R] (w x y z a b c : R) : R × R × R :=
    (diagOne w x y z*a + 2*(x*y-w*z)*b + 2*(x*z+w*y)*c,
     2*(x*y+w*z)*a + diagTwo w x y z*b + 2*(y*z-w*x)*c,
     2*(x*z-w*y)*a + 2*(y*z+w*x)*b + diagThree w x y z*c)

  have rotation_norm {R : Type} [CommRing R] (w x y z a b c : R) :
      let v := rotate w x y z a b c
      v.1^2 + v.2.1^2 + v.2.2^2 = (w^2+x^2+y^2+z^2)^2 * (a^2+b^2+c^2) := by
    dsimp [rotate, diagOne, diagTwo, diagThree]
    ring

  have isotropic_collision {K : Type} [Field K]
      (hnonsplit : ∀ r : K, r^2 ≠ -2) {a b c : K}
      (hnorm : a^2+b^2+c^2 = 0) (heq : a^2 = b^2) :
      a = 0 ∧ b = 0 ∧ c = 0 := by
    by_cases ha : a = 0
    · have hb : b = 0 := sq_eq_zero_iff.mp (by simpa [ha] using heq.symm)
      have hc : c = 0 := sq_eq_zero_iff.mp (by simpa [ha, hb] using hnorm)
      exact ⟨ha, hb, hc⟩
    · exfalso
      apply hnonsplit (c/a)
      rw [div_pow]
      apply (div_eq_iff (pow_ne_zero 2 ha)).2
      linear_combination hnorm + heq

  have diagonals_identify_zero {K : Type} [Field K] (htwo : (2 : K) ≠ 0)
      {w x y z : K} (hnorm : w^2+x^2+y^2+z^2 = 0)
      (h1 : diagOne w x y z = 0) (h2 : diagTwo w x y z = 0) (h3 : diagThree w x y z = 0) :
      w = 0 ∧ x = 0 ∧ y = 0 ∧ z = 0 := by
    unfold diagOne at h1
    unfold diagTwo at h2
    unfold diagThree at h3
    have hw4 : (2 : K)^2*w^2 = 0 := by linear_combination h1 + h2 + h3 + hnorm
    have hw : w = 0 := sq_eq_zero_iff.mp ((mul_eq_zero.mp hw4).resolve_left (pow_ne_zero 2 htwo))
    have hx2 : (2 : K)*x^2 = 0 := by rw [hw] at h1 hnorm; linear_combination h1 + hnorm
    have hy2 : (2 : K)*y^2 = 0 := by rw [hw] at h2 hnorm; linear_combination h2 + hnorm
    have hz2 : (2 : K)*z^2 = 0 := by rw [hw] at h3 hnorm; linear_combination h3 + hnorm
    exact ⟨hw, sq_eq_zero_iff.mp ((mul_eq_zero.mp hx2).resolve_left htwo),
      sq_eq_zero_iff.mp ((mul_eq_zero.mp hy2).resolve_left htwo),
      sq_eq_zero_iff.mp ((mul_eq_zero.mp hz2).resolve_left htwo)⟩

  let seed : ℕ → ℕ × ℕ := fun
    | 3 => (1,1)
    | 11 => (1,3)
    | 19 => (3,1)
    | 43 => (3,5)
    | 51 => (5,1)
    | 67 => (3,7)
    | 123 => (7,5)
    | 163 => (9,1)
    | 187 => (9,5)
    | 267 => (11,5)
    | 627 => (17,7)
    | _ => (0,0)

  have seed_ok : ∀ d ∈ ({3, 11, 19, 43, 51, 67, 123, 163, 187, 267, 627} : Finset ℕ),
      d % 8 = 3 ∧ d = 2*(seed d).1^2+(seed d).2^2 ∧ (seed d).1.Coprime (seed d).2 := by
    decide +kernel

  /- The four-square rotation supplies a witness at every nonsplit odd prime. -/
  have : Fact p.Prime := ⟨hp⟩
  have : NeZero p := ⟨hp.ne_zero⟩
  have htwo : (2 : ZMod p) ≠ 0 := by
    intro h
    have hdvd := (ZMod.natCast_eq_zero_iff 2 p).mp h
    have hle := Nat.le_of_dvd (by decide : 0 < 2) hdvd
    have hpge := hp.two_le
    omega
  obtain ⟨hdmod, hdSeed, hcop⟩ := seed_ok d hd
  let a := (seed d).1
  let b := (seed d).2
  have seedNorm : (a : ℤ)^2 + (a : ℤ)^2 + (b : ℤ)^2 = (d : ℤ) := by
    change d = 2*a^2+b^2 at hdSeed
    have h : a^2 + a^2 + b^2 = d := by omega
    exact_mod_cast h
  have nonzeroSeed : (a : ZMod p) ≠ 0 ∨ (b : ZMod p) ≠ 0 := by
    by_contra! h
    have hdiv := Nat.dvd_gcd ((ZMod.natCast_eq_zero_iff a p).mp h.1)
      ((ZMod.natCast_eq_zero_iff b p).mp h.2)
    change Nat.Coprime a b at hcop
    rw [hcop.gcd_eq_one] at hdiv
    exact hp.not_dvd_one hdiv
  obtain ⟨w, x, y, z, hprimeNorm⟩ := Nat.sum_four_squares p
  have normInt : (w : ℤ)^2 + (x : ℤ)^2 + (y : ℤ)^2 + (z : ℤ)^2 = p := by
    exact_mod_cast hprimeNorm
  have normMod : (w : ZMod p)^2 + (x : ZMod p)^2 + (y : ZMod p)^2 + (z : ZMod p)^2 = 0 := by
    simpa only [Nat.cast_pow, Nat.cast_add, ZMod.natCast_self] using congrArg (fun n : ℕ => (n : ZMod p)) hprimeNorm
  have hmod : (d*p^2) % 8 = 3 := by
    have h : p % 8 = 1 ∨ p % 8 = 3 ∨ p % 8 = 5 ∨ p % 8 = 7 := by omega
    rw [Nat.mul_mod, hdmod, Nat.pow_mod]
    rcases h with h | h | h | h <;> rw [h]
  by_contra bad
  have everyZero (r s t : ℤ) (he : r^2+s^2+t^2 = d) :
      rotate (w : ZMod p) x y z (r : ZMod p) s t = (0,0,0) := by
    have eqInt := rotation_norm (w : ℤ) x y z r s t
    dsimp only at eqInt
    rw [normInt, he] at eqInt
    let v := rotate (w : ℤ) x y z r s t
    have hiNorm : ((d*p^2 : ℕ) : ℤ) = v.1^2 + v.2.1^2 + v.2.2^2 := by
      push_cast
      rw [mul_comm]
      exact eqInt.symm
    have collide : v.1^2 = v.2.1^2 ∨ v.1^2 = v.2.2^2 ∨ v.2.1^2 = v.2.2^2 := by
      by_contra! h
      exact bad (representation_of_signed_squares hmod hiNorm h.1 h.2.1 h.2.2)
    let vf := rotate (w : ZMod p) x y z (r : ZMod p) s t
    have coe1 : (v.1 : ZMod p) = vf.1 := by simp [v, vf, rotate, diagOne]
    have coe2 : (v.2.1 : ZMod p) = vf.2.1 := by simp [v, vf, rotate, diagTwo]
    have coe3 : (v.2.2 : ZMod p) = vf.2.2 := by simp [v, vf, rotate, diagThree]
    have hfNorm : vf.1^2 + vf.2.1^2 + vf.2.2^2 = 0 := by
      have h := congrArg (fun u : ℤ => (u : ZMod p)) hiNorm
      push_cast at h
      rw [coe1, coe2, coe3, ZMod.natCast_self, zero_pow (by decide : 2 ≠ 0), mul_zero] at h
      exact h.symm
    have zeros : vf.1 = 0 ∧ vf.2.1 = 0 ∧ vf.2.2 = 0 := by
      rcases collide with h | h | h
      · have hi := congrArg (fun u : ℤ => (u : ZMod p)) h
        push_cast at hi
        rw [coe1, coe2] at hi
        exact isotropic_collision hnonsplit hfNorm hi
      · have hi := congrArg (fun u : ℤ => (u : ZMod p)) h
        push_cast at hi
        rw [coe1, coe3] at hi
        have result := isotropic_collision hnonsplit (by linear_combination hfNorm :
          vf.1^2 + vf.2.2^2 + vf.2.1^2 = 0) hi
        exact ⟨result.1, result.2.2, result.2.1⟩
      · have hi := congrArg (fun u : ℤ => (u : ZMod p)) h
        push_cast at hi
        rw [coe2, coe3] at hi
        have result := isotropic_collision hnonsplit (by linear_combination hfNorm :
          vf.2.1^2 + vf.2.2^2 + vf.1^2 = 0) hi
        exact ⟨result.2.2, result.1, result.2.1⟩
    exact Prod.ext zeros.1 (Prod.ext zeros.2.1 zeros.2.2)
  have coefficient_zero {c r : ZMod p} (hr : r ≠ 0) (h : 2*r*c = 0) : c = 0 :=
    (mul_eq_zero.mp h).resolve_left (mul_ne_zero htwo hr)
  have diagonalOne (r s t : ℤ) (h : r^2+s^2+t^2 = d)
      (hr : (r : ZMod p) ≠ 0) : diagOne (w : ZMod p) x y z = 0 := by
    have pos := congrArg Prod.fst (everyZero r s t h)
    have neg := congrArg Prod.fst (everyZero (-r) s t (by simpa only [neg_sq] using h))
    apply coefficient_zero hr
    dsimp [rotate] at pos neg
    push_cast at neg
    linear_combination pos - neg
  have diagonalTwo (r s t : ℤ) (h : r^2+s^2+t^2 = d)
      (hs : (s : ZMod p) ≠ 0) : diagTwo (w : ZMod p) x y z = 0 := by
    have pos := congrArg (fun v : ZMod p × ZMod p × ZMod p => v.2.1) (everyZero r s t h)
    have neg := congrArg (fun v : ZMod p × ZMod p × ZMod p => v.2.1)
      (everyZero r (-s) t (by simpa only [neg_sq] using h))
    apply coefficient_zero hs
    dsimp [rotate] at pos neg
    push_cast at neg
    linear_combination pos - neg
  have diagonalThree (r s t : ℤ) (h : r^2+s^2+t^2 = d)
      (ht : (t : ZMod p) ≠ 0) : diagThree (w : ZMod p) x y z = 0 := by
    have pos := congrArg (fun v : ZMod p × ZMod p × ZMod p => v.2.2) (everyZero r s t h)
    have neg := congrArg (fun v : ZMod p × ZMod p × ZMod p => v.2.2)
      (everyZero r s (-t) (by simpa only [neg_sq] using h))
    apply coefficient_zero ht
    dsimp [rotate] at pos neg
    push_cast at neg
    linear_combination pos - neg
  have diagonalZeros : diagOne (w : ZMod p) x y z = 0 ∧
      diagTwo (w : ZMod p) x y z = 0 ∧ diagThree (w : ZMod p) x y z = 0 := by
    rcases nonzeroSeed with ha | hb
    · have h : ((a : ℤ) : ZMod p) ≠ 0 := by exact_mod_cast ha
      exact ⟨diagonalOne a a b seedNorm h, diagonalTwo a a b seedNorm h,
        diagonalThree b a a (by linarith only [seedNorm]) h⟩
    · have h : ((b : ℤ) : ZMod p) ≠ 0 := by exact_mod_cast hb
      exact ⟨diagonalOne b a a (by linarith only [seedNorm]) h,
        diagonalTwo a b a (by linarith only [seedNorm]) h,
        diagonalThree a a b seedNorm h⟩
  obtain ⟨hw0, hx0, hy0, hz0⟩ :=
    diagonals_identify_zero htwo normMod diagonalZeros.1 diagonalZeros.2.1 diagonalZeros.2.2
  have zero_of_component (k : ℕ) (hk : k^2 ≤ p) (hzero : (k : ZMod p) = 0) : k = 0 := by
    by_contra! hk0
    have hdiv := (ZMod.natCast_eq_zero_iff k p).mp hzero
    have hle := Nat.le_of_dvd (by omega : 0 < k) hdiv
    have bound := Nat.pow_le_pow_left hle 2
    nlinarith only [hk, bound, hp.two_le]
  have hw := zero_of_component w (by omega) hw0
  have hx := zero_of_component x (by omega) hx0
  have hy := zero_of_component y (by omega) hy0
  have hz := zero_of_component z (by omega) hz0
  rw [hw, hx, hy, hz] at hprimeNorm
  have hp0 := hp.ne_zero
  norm_num at hprimeNorm
  exact hp0 hprimeNorm.symm
end A343099.Consolidated.NonsplitLift

namespace A343099.Consolidated

open OMA.S_oeis_a343099

theorem direct_prime_lift :
    ∀ d ∈ ({3, 11, 19, 43, 51, 67, 123, 163, 187, 267, 627} : Finset ℕ), ∀ p : ℕ, p.Prime → p % 2 = 1 →
    ¬ (p = 3 ∧ (d = 3 ∨ d = 11)) → IsSumThreeDistinctOddSquares (d * p^2) := by
  intro d hd p hp hpodd hpair
  by_cases split : ∃ t : ZMod p, t^2 = -2
  · obtain ⟨t, ht⟩ := split
    exact SplitLift.prime_lift_when_split hd hp hpodd t ht hpair
  · exact NonsplitLift.prime_lift_when_nonsplit hd hp hpodd (fun t ht => split ⟨t, ht⟩)

private theorem cores_mod_eight : ∀ d ∈ ({3, 11, 19, 43, 51, 67, 123, 163, 187, 267, 627} : Finset ℕ), d % 8 = 3 := by
  decide +kernel

private theorem cores_in_exceptions : ∀ d ∈ ({3, 11, 19, 43, 51, 67, 123, 163, 187, 267, 627} : Finset ℕ), d ∈ exceptions := by
  decide +kernel

/-- Prime lifting plus the two explicit 9-multiplier witnesses suffices for every odd multiplier. -/
theorem bad_odd_multipliers {d f : ℕ} (hd : d ∈ ({3, 11, 19, 43, 51, 67, 123, 163, 187, 267, 627} : Finset ℕ))
    (hf : f % 2 = 1) (hbad : ¬ IsSumThreeDistinctOddSquares (d * f^2)) :
    d * f^2 ∈ exceptions := by
  have modEight : d % 8 = 3 := cores_mod_eight d hd
  have modScale : f^2 % 8 = 1 := by
    have h : f % 8 = 1 ∨ f % 8 = 3 ∨ f % 8 = 5 ∨ f % 8 = 7 := by omega
    rw [Nat.pow_mod]
    rcases h with h | h | h | h <;> rw [h]
  have badScale : ((d * f^2) % 8 = 3 ∧ ¬ IsSumThreeDistinctOddSquares (d * f^2)) := ⟨by rw [Nat.mul_mod, modEight, modScale], hbad⟩
  have onlyThree (p : ℕ) (hp : p.Prime) (hpf : p ∣ f) : p = 3 ∧ (d = 3 ∨ d = 11) := by
    have hpodd : p % 2 = 1 := by
      by_contra! h
      have evenP : 2 ∣ p := Nat.dvd_of_mod_eq_zero (by omega)
      have evenF := Nat.mod_eq_zero_of_dvd (dvd_trans evenP hpf)
      omega
    by_contra h
    exact (bad_intermediate modEight hf badScale hpf).2 (direct_prime_lift d hd p hp hpodd h)
  by_cases hfOne : f = 1
  · simpa [hfOne] using cores_in_exceptions d hd
  obtain ⟨p, hp, hpf⟩ := Nat.exists_prime_and_dvd hfOne
  obtain ⟨hpThree, hdEither⟩ := onlyThree p hp hpf
  have hthree : 3 ∣ f := hpThree ▸ hpf
  have fnine : ¬ 9 ∣ f := by
    intro h9
    have hbadNine := (bad_intermediate modEight hf badScale h9).2
    rcases hdEither with rfl | rfl
    · exact hbadNine ⟨2, 3, 6, by decide, by decide, by decide⟩
    · exact hbadNine ⟨0, 3, 14, by decide, by decide, by decide⟩
  have hfThree : f = 3 := by
    obtain ⟨g, hg⟩ := hthree
    by_cases hgOne : g = 1
    · simpa [hgOne] using hg
    obtain ⟨q, hq, hqg⟩ := Nat.exists_prime_and_dvd hgOne
    have hqf : q ∣ f := hg ▸ dvd_mul_of_dvd_right hqg 3
    have hq3 := (onlyThree q hq hqf).1
    have h3g : 3 ∣ g := hq3 ▸ hqg
    obtain ⟨t, ht⟩ := h3g
    exact (fnine ⟨t, by rw [hg, ht]; omega⟩).elim
  rcases hdEither with rfl | rfl <;> rw [hfThree] <;> decide

end A343099.Consolidated

namespace OMA.R_oeis_a343099_R1

open OMA.S_oeis_a343099

/-- Prime support and absence of small split primes for squarefree counterexamples. -/
def H1 : Prop :=
  ∀ d : ℕ, Squarefree d → d % 8 = 3 → ¬ IsSumThreeDistinctOddSquares d →
    (∀ p : ℕ, p.Prime → p ∣ d → p % 8 = 1 ∨ p % 8 = 3) ∧
    (∀ q : ℕ, q.Prime → q % 2 = 1 → 4 * q^2 < d →
      ∀ r : ℕ, 0 < r → r < q → (r^2 + d) % q ≠ 0)

/-- The effective cutoff for squarefree counterexamples with permitted prime support. -/
def H2 : Prop :=
  ∀ d : ℕ, Squarefree d → d % 8 = 3 → ¬ IsSumThreeDistinctOddSquares d →
    (∀ p : ℕ, p.Prime → p ∣ d → p % 8 = 1 ∨ p % 8 = 3) → d < 100000000

theorem main : H1 → H2 → type_of% @OMA.S_oeis_a343099.main := by
  intro obstructions cutoff n hn
  constructor
  · intro hrep hex
    exact A343099.listed_exception_has_no_representation hex hrep
  · intro hex
    by_contra hnBad
    obtain ⟨d, f, he, hsf, hodd, hdMod, hdBad⟩ := A343099.bad_squarefree_core ⟨hn, hnBad⟩
    obtain ⟨hsupport, hsplit⟩ := obstructions d hsf hdMod hdBad
    have hbound := cutoff d hsf hdMod hdBad hsupport
    have hc := A343099.H3Coverage.h3 d hsf hdMod hbound hsupport hsplit
    rw [he] at hex hnBad
    exact hex (A343099.Consolidated.bad_odd_multipliers hc hodd hnBad)

end OMA.R_oeis_a343099_R1
