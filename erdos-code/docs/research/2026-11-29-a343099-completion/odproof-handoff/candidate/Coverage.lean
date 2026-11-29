import Mathlib.Algebra.Squarefree.Basic
import Mathlib.Data.Finset.Basic
import Mathlib.Data.Fintype.Basic
import Mathlib.Data.Nat.Prime.Defs
import Mathlib.Tactic.NormNum

namespace A343099.H3Coverage

private def cutoff : ℕ := 100000000
private def threshold : ℕ := 37636
private def cores : Finset ℕ := {3, 11, 19, 43, 51, 67, 123, 163, 187, 267, 627}

abbrev Support (d : ℕ) : Prop :=
  ∀ p : ℕ, p.Prime → p ∣ d → p % 8 = 1 ∨ p % 8 = 3

abbrev NoSmallSplit (d : ℕ) : Prop :=
  ∀ q : ℕ, q.Prime → q % 2 = 1 → 4 * q^2 < d →
    ∀ r : ℕ, 0 < r → r < q → (r^2 + d) % q ≠ 0

private abbrev Gate := ℕ × ℕ

/-- A bit set at residue `r` records that the gate keeps `r`. -/
private def passes (g : Gate) (d : ℕ) : Bool := g.2.testBit (d % g.1)

private def primeGates : List Gate :=
  [(3, 3), (5, 12), (7, 22), (11, 571), (13, 2532), (17, 23785),
    (19, 199411), (23, 340830), (29, 204397836), (31, 303908790),
    (37, 41370444132), (41, 328519579849), (43, 3678700564051),
    (47, 4626135339998), (53, 3697175711994156), (59, 156326468341437115),
    (61, 642916798280633796), (67, 61808106872519771731),
    (71, 20052041432995567486), (73, 384875580742593342625),
    (79, 89932533647391829339958), (83, 2911111237809585785085595),
    (89, 92163013807473543562719433), (97, 6380052750319376475725948065)]

private abbrev SupportedZero (q r : ℕ) : Prop := r = 0 → q % 8 = 1 ∨ q % 8 = 3

private abbrev validGate (g : Gate) : Prop :=
  g.1.Prime ∧ g.1 % 2 = 1 ∧ 4 * g.1^2 ≤ threshold ∧
    ∀ s : Fin g.1, SupportedZero g.1 s.val →
      (∀ r : Fin g.1, 0 < r.val → (r.val^2 + s.val) % g.1 ≠ 0) →
      g.2.testBit s.val = true

private theorem primeGatesValid : ∀ g ∈ primeGates, validGate g := by
  have checked : primeGates.all (fun g => decide (validGate g)) = true := by decide +kernel
  intro g h
  exact of_decide_eq_true (List.all_eq_true.mp checked g h)

private theorem supportedZero {q d : ℕ} (hprime : q.Prime) (hs : Support d) :
    SupportedZero q (d % q) := by
  intro h
  exact hs q hprime (Nat.dvd_of_mod_eq_zero h)

private theorem passes_of_hypotheses {d : ℕ} {g : Gate} (hg : validGate g)
    (hs : Support d) (hn : NoSmallSplit d) (hsize : 4 * g.1^2 < d) : passes g d = true := by
  obtain ⟨hprime, hodd, _, hmask⟩ := hg
  apply hmask ⟨d % g.1, Nat.mod_lt _ hprime.pos⟩ (supportedZero hprime hs)
  intro r hr
  have h := hn g.1 hprime hodd hsize r.val hr r.isLt
  simpa only [Nat.add_mod_mod] using h

private def lowGate (d : ℕ) (g : Gate) : Bool :=
  decide (SupportedZero g.1 (d % g.1)) && (decide (d ≤ 4 * g.1^2) || passes g d)

private theorem lowGateTrue {d : ℕ} {g : Gate} (hg : validGate g)
    (hs : Support d) (hn : NoSmallSplit d) : lowGate d g = true := by
  unfold lowGate
  rw [decide_eq_true (supportedZero hg.1 hs), Bool.true_and]
  by_cases hd : d ≤ 4 * g.1^2
  · simp [hd]
  · simp [hd, passes_of_hypotheses hg hs hn (Nat.lt_of_not_ge hd)]

private def lowOK (d : ℕ) : Bool :=
  decide (d ≤ threshold) && decide (d % 9 ≠ 0) && primeGates.all (lowGate d)

set_option maxHeartbeats 0 in
set_option maxRecDepth 4096 in
private theorem checkLow : ∀ i : Fin 37, ∀ j : Fin 128,
    let d := 8 * (128 * i.val + j.val) + 3
    lowOK d = true → d ∈ cores := by decide +kernel

private theorem belowThreshold {d : ℕ} (hmod : d % 8 = 3) (hd : d ≤ threshold)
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

private def wheelGates : List Gate := (primeGates.take 7).drop 1
private def finalGates : List Gate := primeGates.drop 7

private def leavesExcluded (r : ℕ) : Bool :=
  decide (r ≤ threshold) || !(finalGates.all (fun g => passes g r))

/-- Splitting one residue modulo `m` into all lifts modulo `m * g.1`. -/
private def checkWheel : List Gate → ℕ → ℕ → Bool
  | [], _, r => leavesExcluded r
  | g :: rest, m, r => (List.range g.1).all fun k =>
      let s := r + m * k
      decide (cutoff ≤ s) || !(passes g s) || checkWheel rest (m * g.1) s

private def expandedModulus (gates : List Gate) (m : ℕ) : ℕ :=
  gates.foldl (fun v g => v * g.1) m

private theorem wheelSound (gates : List Gate) {d m r : ℕ}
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
        rw [← hs, passes, Nat.mod_mul_left_mod]
        exact hgood
      have hnext := List.all_eq_true.mp hchecked k hk
      simp only [hsmall, decide_false, hnextPass, Bool.not_true, Bool.false_or] at hnext
      exact ih hs hlarge (fun f hf => hpassed f (List.mem_cons_of_mem _ hf)) hnext

private theorem passNine {d : ℕ} (h9 : ¬ 9 ∣ d) (h3 : passes (3, 3) d = true) :
    passes (9, 218) d = true := by
  have checked : ∀ r : Fin 9, r.val ≠ 0 → passes (3, 3) r.val = true →
      (218 : ℕ).testBit r.val = true := by decide +kernel
  apply checked ⟨d % 9, by omega⟩ (fun h => h9 (Nat.dvd_of_mod_eq_zero h))
  have hmod : d % 9 % 3 = d % 3 := Nat.mod_mod_of_dvd d (by decide)
  simpa [passes, hmod] using h3

set_option maxHeartbeats 0 in
set_option maxRecDepth 4096 in
private theorem checkHigh : ∀ k : Fin 9, let r := 3 + 8 * k.val
    passes (9, 218) r = true → checkWheel wheelGates 72 r = true := by decide +kernel

private theorem aboveThreshold {d : ℕ} (hmod : d % 8 = 3) (hd : d < cutoff)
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
    rw [← hr, passes]
    have hmod9 : d % 72 % 9 = d % 9 := Nat.mod_mod_of_dvd d (by decide)
    simpa [passes, hmod9] using passNine h9 h3
  have hchecked := checkHigh ⟨d / 8 % 9, hk⟩ hpass
  have hwhole := wheelSound wheelGates hr hd (by decide : cutoff ≤ expandedModulus wheelGates 72)
    (fun g hg => highPass g (List.mem_of_mem_take (List.mem_of_mem_drop hg))) hchecked
  have hfinal : finalGates.all (fun g => passes g d) = true :=
    List.all_eq_true.mpr (fun g hg => (highPass g (List.mem_of_mem_drop hg)).2)
  simp [leavesExcluded, Nat.not_le_of_gt hl, hfinal] at hwhole

/-- The entire bounded sieve needs only the `3^2` obstruction from squarefreeness. -/
theorem h3_of_nine_not_dvd :
    ∀ d : ℕ, ¬ 9 ∣ d → d % 8 = 3 → d < 100000000 →
      Support d → NoSmallSplit d →
      d ∈ ({3, 11, 19, 43, 51, 67, 123, 163, 187, 267, 627} : Finset ℕ) := by
  intro d h9 hmod hd hs hn
  by_cases hl : d ≤ threshold
  · exact belowThreshold hmod hl h9 hs hn
  · exact (aboveThreshold hmod hd (Nat.lt_of_not_ge hl) h9 hs hn).elim

/-- The exact unfolded H3 proposition from erdos-code issue #339. -/
theorem h3 :
    ∀ d : ℕ, Squarefree d → d % 8 = 3 → d < 100000000 →
    (∀ p : ℕ, Nat.Prime p → p ∣ d → p % 8 = 1 ∨ p % 8 = 3) →
    (∀ q : ℕ, Nat.Prime q → q % 2 = 1 → 4 * q^2 < d →
      ∀ r : ℕ, 0 < r → r < q → (r^2 + d) % q ≠ 0) →
    d ∈ ({3, 11, 19, 43, 51, 67, 123, 163, 187, 267, 627} : Finset ℕ) := by
  intro d hsf hmod hd hs hn
  have h9 : ¬ 9 ∣ d := by
    intro hdvd
    have hu : IsUnit (3 : ℕ) := hsf 3 (show 3 * 3 ∣ d from hdvd)
    have heq := Nat.isUnit_iff.mp hu
    omega
  exact h3_of_nine_not_dvd d h9 hmod hd hs hn

#print axioms h3_of_nine_not_dvd
#print axioms h3

end A343099.H3Coverage
