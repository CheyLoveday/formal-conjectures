import A22373x.FieldData
import A22373x.FiniteCounts

namespace A22373x

private theorem knownField (watkins : WatkinsFieldBounds) {d : ℕ}
    (hd : IsFundamentalAbs d) (hsmall : classNumber d ≤ 16) :
    ∃ h, (d, h) ∈ fieldRows := by
  let known := fieldDiscriminants.toFinset
  have hsub : known ⊆ smallFundamentalFields := by
    intro q hq
    obtain ⟨row, hr, rfl⟩ := List.mem_map.mp (List.mem_toFinset.mp hq)
    obtain ⟨fund, bound, heq, _, hle⟩ := fieldRow_valid hr
    apply Finset.mem_filter.mpr
    exact ⟨Finset.mem_range.mpr (by omega), fund, by simpa only [heq] using hle⟩
  have hall : known = smallFundamentalFields := by
    refine Finset.eq_of_subset_of_card_le hsub ?_
    rw [watkins.total]
    change 1225 ≤ fieldDiscriminants.toFinset.card
    rw [fieldDiscriminants_card]
  have hdmem : d ∈ known := by
    have hlim := watkins.bound d hd hsmall
    rw [hall]
    exact Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (by omega), hd, hsmall⟩
  obtain ⟨⟨q, h⟩, hr, heq⟩ := List.mem_map.mp (List.mem_toFinset.mp hdmem)
  change q = d at heq
  subst q
  exact ⟨h, hr⟩

/-- A large positive multiplicity at most three forces a field and conductor
in the checked finite catalogue. The ring formula then excludes the order. -/
theorem cutoff (input : PublishedInputs) {n : ℕ} (positive : 0 < count n)
    (small : count n ≤ 3) : n ≤ 4075 := by
  by_contra hn
  let q := DiscriminantAbs n
  have casesQ : (q = n ∧ n % 8 = 3 ∧ classNumber q ≤ 6) ∨
      (q = 4 * n ∧ OtherResidue n ∧ classNumber q ≤ 16) := by
    rcases lowMultiplicity_class_bounds input.gauss input.zeroOrbits (n := n) (by omega) positive small with
      ⟨h3, h6⟩ | ⟨hother, h16⟩
    · have hq : q = n := by simp [q, DiscriminantAbs, h3]
      exact Or.inl ⟨hq, h3, by simpa only [hq] using h6⟩
    · have hnot : n % 8 ≠ 3 := by
        unfold OtherResidue at hother
        omega
      have hq : q = 4 * n := by simp [q, DiscriminantAbs, hnot]
      exact Or.inr ⟨hq, hother, by simpa only [hq] using h16⟩
  have horder : IsOrderDiscriminantAbs q := by
    unfold IsOrderDiscriminantAbs
    rcases casesQ with ⟨hq, hm, _⟩ | ⟨hq, _, _⟩
    · rw [hq]
      omega
    · rw [hq]
      omega
  have h16 : classNumber q ≤ 16 := by
    rcases casesQ with ⟨_, _, h⟩ | ⟨_, _, h⟩ <;> omega
  obtain ⟨d, f, hfund, hf, heq⟩ := input.ringClass.decompose q horder
  have hD : classNumber (d * f ^ 2) ≤ 16 := by simpa only [← heq] using h16
  have hsmall : classNumber d ≤ 16 :=
    (input.ringClass.base_le d f hfund hf).trans hD
  obtain ⟨h, hrow⟩ := knownField input.watkins hfund hsmall
  obtain ⟨_, _, hh, hpos, _⟩ := fieldRow_valid hrow
  have hposD : 0 < classNumber d := by simpa only [hh] using hpos
  obtain ⟨hphi, h48, hfbound⟩ := conductor_data input.ringClass hfund hf hposD hD
  rw [hh] at hphi
  have hc := coveredConductor (n := f) (by omega : f < 4609) hf h48
  have checked := fieldOrder_checked hrow hc
  have hnum := input.ringClass.formula d f hfund hf
  rw [← heq, hh] at hnum
  rcases casesQ with ⟨hq, hm, h6⟩ | ⟨hq, ho, h16⟩
  · have he := heq.symm.trans hq
    have excluded := orderCheck_three checked hphi (by rwa [he]) (by rw [he]; omega)
    have leNum := Nat.mul_le_mul_right (orderDenominator d f) h6
    rw [hnum] at leNum
    exact (not_lt_of_ge leNum) excluded
  · have he := heq.symm.trans hq
    have hdiv : d * f ^ 2 / 4 = n := by rw [he]; omega
    have excluded := orderCheck_other checked hphi (by rw [he]; omega)
      (by rwa [hdiv]) (by rw [hdiv]; omega)
    have leNum := Nat.mul_le_mul_right (orderDenominator d f) h16
    rw [hnum] at leNum
    exact (not_lt_of_ge leNum) excluded

private theorem lists_bounded (n : ℕ) :
    (n ∈ values1 → n ≤ 4075) ∧ (n ∈ values2 → n ≤ 4075) ∧
      (n ∈ values3 → n ≤ 4075) := by
  have a : values1.all (fun x => decide (x ≤ 4075)) = true := by decide +kernel
  have b : values2.all (fun x => decide (x ≤ 4075)) = true := by decide +kernel
  have c : values3.all (fun x => decide (x ≤ 4075)) = true := by decide +kernel
  exact ⟨fun h => of_decide_eq_true ((List.all_eq_true.mp a) n h),
    fun h => of_decide_eq_true ((List.all_eq_true.mp b) n h),
    fun h => of_decide_eq_true ((List.all_eq_true.mp c) n h)⟩

theorem matches_everywhere (input : PublishedInputs) (n : ℕ) : MatchesLists n := by
  by_cases h : n < 4076
  · exact finiteMatches h
  · have impossible (k : ℕ) (hk : 1 ≤ k ∧ k ≤ 3) : count n ≠ k := by
      intro eq
      have bound := cutoff input (n := n) (by omega) (by omega)
      omega
    obtain ⟨ha, hb, hc⟩ := lists_bounded n
    exact ⟨⟨fun e => (impossible 1 (by decide) e).elim, fun m => (h (by have := ha m; omega)).elim⟩,
      ⟨fun e => (impossible 2 (by decide) e).elim, fun m => (h (by have := hb m; omega)).elim⟩,
      ⟨fun e => (impossible 3 (by decide) e).elim, fun m => (h (by have := hc m; omega)).elim⟩⟩

private theorem finish {k size maximum : ℕ} {values : List ℕ}
    (exactList : ∀ n, count n = k ↔ n ∈ values)
    (checked : values.Nodup ∧ values.length = size ∧ maximum ∈ values ∧
      values.all (fun n => decide (n ≤ maximum)) = true) :
    MaxAt k maximum ∧ Classified k size values := by
  obtain ⟨hnodup, hsize, hmax, hupper⟩ := checked
  exact ⟨⟨(exactList maximum).mpr hmax, fun n h =>
    of_decide_eq_true ((List.all_eq_true.mp hupper) n ((exactList n).mp h))⟩,
    ⟨hnodup, hsize, exactList⟩⟩

theorem result_one (input : PublishedInputs) : MaxAt 1 793 ∧ Classified 1 60 values1 :=
  finish (fun n => (matches_everywhere input n).1) (by decide +kernel)

theorem result_two (input : PublishedInputs) : MaxAt 2 1885 ∧ Classified 2 147 values2 :=
  finish (fun n => (matches_everywhere input n).2.1) (by decide +kernel)

theorem result_three (input : PublishedInputs) : MaxAt 3 4075 ∧ Classified 3 185 values3 :=
  finish (fun n => (matches_everywhere input n).2.2) (by decide +kernel)

end A22373x
