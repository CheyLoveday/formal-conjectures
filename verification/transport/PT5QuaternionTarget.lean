/-
A343099: independent quaternion transport and the exact native Pintz assembly.
No external wall equation or Gauss correspondence is assumed.  Only the actual
quantitative `LOneLower` remains as an analytic premise.
-/
import PT2Normalize
import PT4NonzeroCentralizer
import Transport
import PT5Arith
import TransportBoundaryCount
import PrimeTransportSeed
import PintzJoin
import RootLowerBridge

namespace A343099.QuaternionTarget

open scoped Quaternion
open Quaternion

/-- Native badness, used through the already proved native integer-to-signed
representation bridge rather than a new sorting argument. -/
theorem not_distinct_of_bad {d : ℕ} (hb : A343099.Bad d) :
    A343099.Transport.NotThreeDistinctOddSquares (d : ℤ) := by
  rintro ⟨x, y, z, hx, hy, hz, _hxo, _hyo, _hzo, hxy, hyz, hxz, h⟩
  apply hb.2
  apply A343099.Consolidated.representation_of_signed_squares hb.1 h.symm
  · intro he
    apply hxy
    nlinarith
  · intro he
    apply hxz
    nlinarith
  · intro he
    apply hyz
    nlinarith

lemma exists_eight_mul_add_three {d : ℕ} (hb : A343099.Bad d) :
    ∃ m : ℤ, (d : ℤ) = 8 * m + 3 := by
  refine ⟨((d : ℤ) - 3) / 8, ?_⟩
  have hm : (d : ℤ) % 8 = 3 := by exact_mod_cast hb.1
  omega

/-- PT1→PT4.  The prime support and Bad premises are used only through the
already checked primitive seed and repeated-square lemmas. -/
theorem transport_at_root {d : ℕ} (hsf : Squarefree d) (hb : A343099.Bad d)
    (q r : ℕ) (hq : q.Prime) (hqodd : q % 2 = 1)
    (hr : ¬ q ∣ r) (hroot : q ∣ r ^ 2 + d) :
    ∃ t k : ℤ, k ≠ 0 ∧ t ^ 2 + k ^ 2 * (d : ℤ) = 4 * (q : ℤ) ^ 2 := by
  letI : Fact q.Prime := ⟨hq⟩
  obtain ⟨a, b, _haodd, _hbodd, hcop, hdsum⟩ := A343099.PrimeTransport.repeated_seed hsf hb
  have hdZ : (d : ℤ) = 2 * (a : ℤ) ^ 2 + (b : ℤ) ^ 2 := by exact_mod_cast hdsum
  have hq0 : (q : ℤ) ≠ 0 := by exact_mod_cast hq.ne_zero
  have hq2 : q ≠ 2 := by omega
  have hr0 : ((r : ℤ) : ZMod q) ≠ 0 := by
    intro h
    have hd : (q : ℤ) ∣ (r : ℤ) := (ZMod.intCast_zmod_eq_zero_iff_dvd (r : ℤ) q).mp h
    exact hr (Int.natCast_dvd_natCast.mp hd)
  have hzero : ((r : ℤ) ^ 2 + ((d : ℤ)) : ZMod q) = 0 := by
    have hz : (((r ^ 2 + d : ℕ)) : ZMod q) = 0 :=
      (ZMod.natCast_eq_zero_iff _ q).mpr hroot
    exact_mod_cast hz
  rw [hdZ] at hzero
  push_cast at hzero
  have hroot' : ((r : ℤ) : ZMod q) * ((r : ℤ) : ZMod q) =
      -(((2 * (a : ℤ) ^ 2 + (b : ℤ) ^ 2 : ℤ)) : ZMod q) :=
    by simpa [pow_two] using eq_neg_of_add_eq_zero_left hzero
  obtain ⟨β, δ, hβnorm, hβe⟩ :=
    A343099.PT2Lift.exists_norm_p_eigen q (a : ℤ) (b : ℤ) (r : ℤ) hq2 hroot' hr0
  obtain ⟨m, hm⟩ := exists_eight_mul_add_three hb
  obtain ⟨hpure, hnorm', v, hvr, hNv, hv⟩ :=
    A343099.Transport.transport_bad' (α := A343099.PT22.seedZ (a : ℤ) (b : ℤ))
      (β := β) (δ := δ) (r := (r : ℤ)) (p := (q : ℤ)) rfl hβnorm hβe hq0
      (m := m) (by rw [A343099.PT22.seedZ, A343099.Transport.seed_normSq, ← hdZ, hm])
      (by simpa [hm] using not_distinct_of_bad hb)
  have hNu : Quaternion.normSq (A343099.u : Quaternion ℤ) = (2 : ℤ) := by
    rw [Quaternion.normSq_def', A343099.u]
    norm_num
  have hαu : A343099.u * A343099.PT22.seedZ (a : ℤ) (b : ℤ) +
      A343099.PT22.seedZ (a : ℤ) (b : ℤ) * A343099.u = 0 := by
    simpa [A343099.u, A343099.PT22.seedZ] using A343099.Transport.seed_anticommutes (a : ℤ) (b : ℤ)
  have hcomm : A343099.PT22.seedZ (a : ℤ) (b : ℤ) *
      (star (A343099.u : Quaternion ℤ) * β * v * star β) =
      (star (A343099.u : Quaternion ℤ) * β * v * star β) *
        A343099.PT22.seedZ (a : ℤ) (b : ℤ) :=
    A343099.Transport.pt4_element_commutes (r := (r : ℤ)) (p := (q : ℤ)) δ
      rfl hβnorm hβe hq0 hαu hv
  have hnormG : Quaternion.normSq (star (A343099.u : Quaternion ℤ) * β * v * star β) =
      4 * (q : ℤ) ^ 2 :=
    A343099.Transport.pt4_element_normSq (u := A343099.u) (v := v) (β := β)
      (p := (q : ℤ)) hNu hNv hβnorm
  have hcong : A343099.qmap q (A343099.alpha (a : ℤ) (b : ℤ)) * A343099.qmap q β =
      ((r : ℤ) : ZMod q) • A343099.qmap q β := by
    have hmap0 : A343099.qmap q ((q : ℤ) : Quaternion ℤ) = 0 := by
      ext <;> simp [A343099.qmap]
    have hmap := congrArg (A343099.qmap q) hβe
    have hzero : A343099.qmap q ((q : ℤ) • δ) = 0 := by
      ext <;> simp [A343099.qmap]
    rw [map_add, map_zsmul, hzero, add_zero, map_mul] at hmap
    simpa only [A343099.alpha, A343099.PT22.seedZ, Int.cast_smul_eq_zsmul] using hmap
  have hrZ : ¬ ((q : ℤ) ∣ (r : ℤ)) := fun h => hr (Int.natCast_dvd_natCast.mp h)
  obtain ⟨t, k, hk, hrel⟩ := A343099.pt4_relation_ne q hq2 (a : ℤ) (b : ℤ)
    (Nat.isCoprime_iff_coprime.mpr hcop)
    (star (A343099.u : Quaternion ℤ) * β * v * star β) hcomm.symm hnormG β v hβnorm rfl
    (r : ℤ) hrZ hcong
  exact ⟨t, k, hk, by simpa [hdZ] using hrel⟩

/-- Every squarefree bad core satisfies the exact transport predicate already
consumed by the PT5 arithmetic. -/
theorem transportInt_of_squarefree_bad {d : ℕ} (hsf : Squarefree d) (hb : A343099.Bad d) :
    A343099.PT5.TransportInt d := by
  intro q r hq hqodd hr hroot
  obtain ⟨t, k, hk, hrel⟩ := transport_at_root hsf hb q r hq hqodd hr hroot
  exact ⟨t, k, hk, hrel⟩

/-- The exact native factor-pair upper count, without an external wall equation. -/
theorem upperCount_of_squarefree_bad :
    A343099.Consolidated.Cutoff.UpperCount := by
  intro d hd
  apply A343099.PrimeTransport.upper_count_of_boundary hd.1 hd.2.1.1
  intro a b c hf
  have ha : 0 < a := by
    have hbox := (Finset.mem_product.mp (Finset.mem_filter.mp hf).1).1
    have ha' := (Finset.mem_Icc.mp hbox).1
    omega
  obtain ⟨_hbox, hab, hba, hac, _hsign, hD, _hgcd⟩ := Finset.mem_filter.mp hf
  rcases A343099.PT5.canonical_boundary hd.1 hd.2.1.1
    (A343099.PT5.transport_of_int (transportInt_of_squarefree_bad hd.1 hd.2.1))
    ha hab hba hac hD with h | h
  · exact Or.inl h.symm
  · exact Or.inr h

/-- Prime support comes independently from the seed lemma; no-small-split now
comes from the completed PT2–PT4 chain. -/
theorem squarefreeObstructions_of_squarefree_bad :
    A343099.Consolidated.SquarefreeObstructions := by
  intro d hsf hb
  exact ⟨A343099.PrimeTransport.support_of_bad hsf hb,
    A343099.PT5.noSmallSplit_of_transportInt (transportInt_of_squarefree_bad hsf hb)⟩

/-- The independent quaternion route reaches the exact native target from the
single missing quantitative analytic input. -/
theorem target_of_pintz_lower (lower : A343099.PintzCutoff.LOneLower) : A343099.Target := by
  exact A343099.PintzCutoff.target_from_pintz squarefreeObstructions_of_squarefree_bad
    upperCount_of_squarefree_bad A343099.RootConsumerCheck.rootLower lower

#print axioms A343099.QuaternionTarget.transport_at_root
#print axioms A343099.QuaternionTarget.transportInt_of_squarefree_bad
#print axioms A343099.QuaternionTarget.upperCount_of_squarefree_bad
#print axioms A343099.QuaternionTarget.squarefreeObstructions_of_squarefree_bad
#print axioms A343099.QuaternionTarget.target_of_pintz_lower

end A343099.QuaternionTarget
