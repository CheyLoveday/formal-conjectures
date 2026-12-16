/-
Copyright 2026 Peilin Liu
SPDX-License-Identifier: Apache-2.0
-/
import JSP324.Direct.Pair

noncomputable section

open Filter Finset OAI.NumberTheory.ABC
open scoped Nat

namespace Erdos393

/-- Each common prime contributes to the gcd with an earlier factor. -/
private lemma overlap {a b : ℕ} (ha : 0 < a) (hb : 0 < b) :
    radical a * radical b ≤ radical (a*b) * Nat.gcd a b := by
  have hd : (∏ p ∈ a.primeFactors ∩ b.primeFactors, p) ∣ Nat.gcd a b :=
    Nat.dvd_gcd
      ((prod_dvd_prod_of_subset _ _ _ inter_subset_left).trans (Nat.prod_primeFactors_dvd a))
      ((prod_dvd_prod_of_subset _ _ _ inter_subset_right).trans (Nat.prod_primeFactors_dvd b))
  unfold radical
  rw [Nat.primeFactors_mul ha.ne' hb.ne',
    ← prod_union_inter]
  exact Nat.mul_le_mul_left _ (Nat.le_of_dvd (Nat.gcd_pos_of_pos_left _ ha) hd)

private lemma gcd_product (x : ℕ) (S : Finset ℕ) :
    Nat.gcd x (∏ i ∈ S, i) ∣ ∏ i ∈ S, Nat.gcd x i := by
  induction S using Finset.induction_on with
  | empty => simp
  | @insert a S ha ih =>
    rw [prod_insert ha, prod_insert ha]
    exact (Nat.gcd_mul_right_dvd_mul_gcd _ _ _).trans (mul_dvd_mul_left _ ih)

/-- A deliberately coarse bound. Only fixed-size subsets are needed. -/
theorem radical_product {n : ℕ} (hn : 0 < n) (S : Finset ℕ)
    (hpos : ∀ a ∈ S, 0 < a)
    (hclose : ∀ a ∈ S, ∀ b ∈ S, a < b → b-a ≤ n) :
    ∏ a ∈ S, radical a ≤ radical (∏ a ∈ S, a) * n^(S.card^2) := by
  induction S using Finset.induction_on with
  | empty => simp [radical]
  | @insert a S ha ih =>
    have hp : 0 < a := hpos a (mem_insert_self _ _)
    have hp' (b) (hb : b ∈ S) := hpos b (mem_insert_of_mem hb)
    have hq : 0 < ∏ b ∈ S, b := prod_pos hp'
    have hG : Nat.gcd a (∏ b ∈ S, b) ≤ n^S.card := by
      have hd (b) (hb : b ∈ S) : Nat.gcd a b ≤ n := by
        have hne : a ≠ b := fun h => ha (h.symm ▸ hb)
        rcases lt_or_gt_of_ne hne with hl|hl
        · exact (Nat.le_of_dvd (Nat.sub_pos_of_lt hl)
            (Nat.dvd_sub (Nat.gcd_dvd_right _ _) (Nat.gcd_dvd_left _ _))).trans
            (hclose a (mem_insert_self _ _) b (mem_insert_of_mem hb) hl)
        · exact (Nat.le_of_dvd (Nat.sub_pos_of_lt hl)
            (Nat.dvd_sub (Nat.gcd_dvd_left _ _) (Nat.gcd_dvd_right _ _))).trans
            (hclose b (mem_insert_of_mem hb) a (mem_insert_self _ _) hl)
      have hle := Nat.le_of_dvd
        (prod_pos (s := S) (fun b _ => Nat.gcd_pos_of_pos_left b hp)) (gcd_product a S)
      exact hle.trans ((Finset.prod_le_prod hd).trans_eq (prod_const _))
    have hrec := ih hp' (fun b hb c hc => hclose b (mem_insert_of_mem hb) c (mem_insert_of_mem hc))
    rw [prod_insert ha, prod_insert ha, card_insert_of_notMem ha]
    calc
      _ ≤ radical a * (radical (∏ b ∈ S, b) * n^(S.card^2)) := Nat.mul_le_mul_left _ hrec
      _ ≤ radical (a * ∏ b ∈ S, b) * n^S.card * n^(S.card^2) := by
        rw [← mul_assoc]
        exact Nat.mul_le_mul_right _ ((overlap hp hq).trans (Nat.mul_le_mul_left _ hG))
      _ ≤ _ := by
        rw [mul_assoc, ← pow_add]
        exact Nat.mul_le_mul_left _ (Nat.pow_le_pow_right hn (by nlinarith))

end Erdos393

