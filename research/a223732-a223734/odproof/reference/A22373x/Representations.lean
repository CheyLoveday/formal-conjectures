import Mathlib.Data.Nat.Sqrt
import Mathlib.Data.Nat.ModEq
import Mathlib.Data.List.Nodup
import Mathlib.Data.Finset.Prod
import Mathlib.Order.Interval.Finset.Nat
import Lean.Elab.Tactic.Omega

namespace A22373x

abbrev Triple := ℕ × ℕ × ℕ

/-- The OEIS predicate, including repetitions and one common gcd. -/
def IsRepresentation (n : ℕ) (t : Triple) : Prop :=
  0 < t.1 ∧ t.1 ≤ t.2.1 ∧ t.2.1 ≤ t.2.2 ∧
    t.1 * t.1 + t.2.1 * t.2.1 + t.2.2 * t.2.2 = n ∧
    Nat.gcd (Nat.gcd t.1 t.2.1) t.2.2 = 1

instance (n : ℕ) (t : Triple) : Decidable (IsRepresentation n t) := by
  unfold IsRepresentation
  infer_instance

def lastRoot (n a b : ℕ) : Triple :=
  (a, b, Nat.sqrt (n - a * a - b * b))

def atFirstRoot (n a : ℕ) : List Triple :=
  ((List.range' a (Nat.sqrt ((n - a * a) / 2) + 1 - a)).filter
    (fun b => decide (IsRepresentation n (lastRoot n a b)))).map (lastRoot n a)

def representations (n : ℕ) : List Triple :=
  (List.range' 1 (Nat.sqrt (n / 3))).flatMap (atFirstRoot n)

def count (n : ℕ) : ℕ := (representations n).length

theorem mem_representations {n : ℕ} {t : Triple} :
    t ∈ representations n ↔ IsRepresentation n t := by
  constructor
  · intro ht
    obtain ⟨a, _, ha⟩ := List.mem_flatMap.mp ht
    obtain ⟨b, hb, rfl⟩ := List.mem_map.mp ha
    exact of_decide_eq_true (List.mem_filter.mp hb).2
  · rcases t with ⟨a, b, c⟩
    rintro ⟨ha, hab, hbc, hn, hgcd⟩
    change a * a + b * b + c * c = n at hn
    have hab₂ : a * a ≤ b * b := Nat.mul_le_mul hab hab
    have hbc₂ : b * b ≤ c * c := Nat.mul_le_mul hbc hbc
    have ha₃ : a ≤ Nat.sqrt (n / 3) := Nat.le_sqrt.mpr
      ((Nat.le_div_iff_mul_le (by decide : 0 < 3)).mpr (by omega))
    have hb₂ : b ≤ Nat.sqrt ((n - a * a) / 2) := Nat.le_sqrt.mpr
      ((Nat.le_div_iff_mul_le (by decide : 0 < 2)).mpr (by omega))
    have hlift : lastRoot n a b = (a, b, c) := by
      have hrem : n - a * a - b * b = c * c := by omega
      simp only [lastRoot, hrem, Nat.sqrt_eq]
    apply List.mem_flatMap.mpr
    refine ⟨a, List.mem_range'_1.mpr ⟨by omega, by omega⟩, ?_⟩
    apply List.mem_map.mpr
    refine ⟨b, List.mem_filter.mpr ⟨List.mem_range'_1.mpr ⟨hab, by omega⟩, ?_⟩, hlift⟩
    exact decide_eq_true (hlift.symm ▸ (show IsRepresentation n (a, b, c) from
      ⟨ha, hab, hbc, hn, hgcd⟩))

theorem representations_nodup (n : ℕ) : (representations n).Nodup := by
  unfold representations
  apply List.nodup_flatMap.mpr
  refine ⟨?_, ?_⟩
  · intro a _
    unfold atFirstRoot
    apply List.Nodup.map
    · intro b c h
      exact congrArg (fun t : Triple => t.2.1) h
    · exact List.Nodup.filter _ List.nodup_range'
  · have h : (List.range' 1 (Nat.sqrt (n / 3))).Nodup := List.nodup_range'
    refine h.imp ?_
    intro a b hab t hta htb
    obtain ⟨u, _, hu⟩ := List.mem_map.mp hta
    obtain ⟨v, _, hv⟩ := List.mem_map.mp htb
    exact hab (congrArg Prod.fst (hu.trans hv.symm))

def literalRepresentations (n : ℕ) : Finset Triple :=
  let roots := Finset.Icc 1 (Nat.sqrt n)
  (roots ×ˢ (roots ×ˢ roots)).filter (IsRepresentation n)

theorem mem_literalRepresentations {n : ℕ} {t : Triple} :
    t ∈ literalRepresentations n ↔ IsRepresentation n t := by
  change t ∈ _ ↔ _
  rw [literalRepresentations, Finset.mem_filter]
  refine ⟨And.right, fun ht => ⟨?_, ht⟩⟩
  obtain ⟨ha, hab, hbc, hn, _⟩ := ht
  simp only [Finset.mem_product, Finset.mem_Icc]
  have hc : t.2.2 ≤ Nat.sqrt n := Nat.le_sqrt.mpr (by omega)
  exact ⟨⟨ha, hab.trans (hbc.trans hc)⟩, ⟨ha.trans_le hab, hbc.trans hc⟩,
    ⟨ha.trans_le (hab.trans hbc), hc⟩⟩

/-- The fast enumeration counts the literal finite set with no duplicates. -/
theorem count_eq_literal_card (n : ℕ) : count n = (literalRepresentations n).card := by
  have hs : (representations n).toFinset = literalRepresentations n := by
    ext t
    rw [List.mem_toFinset, mem_representations, mem_literalRepresentations]
  rw [← hs, ← List.toFinset_eq (representations_nodup n)] <;> rfl

def ExactlyTwoEqual (t : Triple) : Prop :=
  (t.1 = t.2.1 ∧ t.2.1 < t.2.2) ∨ (t.1 < t.2.1 ∧ t.2.1 = t.2.2)

instance (t : Triple) : Decidable (ExactlyTwoEqual t) := by
  unfold ExactlyTwoEqual
  infer_instance

def repeatedCount (n : ℕ) : ℕ :=
  ((representations n).filter (fun t => decide (ExactlyTwoEqual t))).length

theorem repeated_le_count (n : ℕ) : repeatedCount n ≤ count n :=
  List.length_filter_le _ _

def IsZeroPair (n : ℕ) (t : ℕ × ℕ) : Prop :=
  0 < t.1 ∧ t.1 < t.2 ∧ t.1 * t.1 + t.2 * t.2 = n ∧ Nat.gcd t.1 t.2 = 1

instance (n : ℕ) (t : ℕ × ℕ) : Decidable (IsZeroPair n t) := by
  unfold IsZeroPair
  infer_instance

def zeroCount (n : ℕ) : ℕ :=
  let roots := Finset.Icc 1 (Nat.sqrt n)
  ((roots ×ˢ roots).filter (IsZeroPair n)).card

def OtherResidue (n : ℕ) : Prop :=
  n % 8 = 1 ∨ n % 8 = 2 ∨ n % 8 = 5 ∨ n % 8 = 6

instance (n : ℕ) : Decidable (OtherResidue n) := by
  unfold OtherResidue
  infer_instance

def Admissible (n : ℕ) : Prop := n % 8 = 3 ∨ OtherResidue n

instance (n : ℕ) : Decidable (Admissible n) := by
  unfold Admissible
  infer_instance

private theorem residue_certificate :
    ∀ a b c : Fin 8,
      Admissible (a.val * a.val + b.val * b.val + c.val * c.val) ∨
        (a.val % 2 = 0 ∧ b.val % 2 = 0 ∧ c.val % 2 = 0) := by
  decide +kernel

theorem admissible_of_positive_count {n : ℕ} (hn : 0 < count n) : Admissible n := by
  obtain ⟨t, ht⟩ : ∃ t, t ∈ representations n := by
    cases hr : representations n with
    | nil => simp [count, hr] at hn
    | cons t ts => exact ⟨t, by simp [hr]⟩
  rcases t with ⟨a, b, c⟩
  obtain ⟨_, _, _, hnorm, hgcd⟩ := mem_representations.mp ht
  change a * a + b * b + c * c = n at hnorm
  change Nat.gcd (Nat.gcd a b) c = 1 at hgcd
  have hmod : ((a % 8) * (a % 8) + (b % 8) * (b % 8) + (c % 8) * (c % 8)) % 8 = n % 8 := by
    have residue (x : ℕ) : Nat.ModEq 8 (x % 8) x := by
      change x % 8 % 8 = x % 8
      simp
    rw [← hnorm]
    exact (((residue a).mul (residue a)).add ((residue b).mul (residue b))).add
      ((residue c).mul (residue c))
  rcases residue_certificate ⟨a % 8, by omega⟩ ⟨b % 8, by omega⟩ ⟨c % 8, by omega⟩ with hr | he
  · simpa only [Admissible, OtherResidue, hmod] using hr
  · have even_part (x : ℕ) (hx : (x % 8) % 2 = 0) : 2 ∣ x :=
      Nat.dvd_of_mod_eq_zero (by simpa only [Nat.mod_mod_of_dvd x (by decide : 2 ∣ 8)] using hx)
    have hd : 2 ∣ Nat.gcd (Nat.gcd a b) c :=
      Nat.dvd_gcd (Nat.dvd_gcd (even_part a he.1) (even_part b he.2.1)) (even_part c he.2.2)
    rw [hgcd] at hd
    exact False.elim ((by decide : ¬ 2 ∣ (1 : ℕ)) hd)

end A22373x
