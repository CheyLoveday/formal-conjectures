/-
A343099.RootDensity core: the native root-density definitions and the roster
identity, extracted verbatim (line-for-line) from
  erdos-code/docs/research/2026-11-29-a343099-completion/odproof-handoff/candidate/RootDensity.lean
Only the import header was narrowed: the native file imports `CutoffJoin`, which pulls in the
`Closure`/`StatementAudit`/`Assembly` chain (`A343099.Arithmetic`) needed only for
`roster_bound`/`count_pos`.  Everything kept here is independent of that chain.
-/
import Mathlib

namespace A343099.RootDensity

open scoped BigOperators

abbrev Vector := ℤ × ℤ
abbrev RootData := ℕ × ℕ × ℕ
abbrev SignedRoot := RootData × Bool

private def polynomial (d r : ℕ) : ℕ := r^2 + r + (d+1)/4

def roots (d X : ℕ) : Finset RootData :=
  ((Finset.Icc 1 X) ×ˢ (Finset.Icc 1 X ×ˢ Finset.range X)).filter
    (fun t => t.1^2 * t.2.1 ≤ X ∧ t.2.2 < t.2.1 ∧ t.2.1 ∣ polynomial d t.2.2)

private theorem root_mem {d X : ℕ} {t : RootData} (ht : t ∈ roots d X) :
    0 < t.1 ∧ 0 < t.2.1 ∧ t.1^2 * t.2.1 ≤ X ∧
      t.2.2 < t.2.1 ∧ t.2.1 ∣ polynomial d t.2.2 := by
  obtain ⟨hbox, hdata⟩ := Finset.mem_filter.mp ht
  obtain ⟨hg, hm⟩ := Finset.mem_product.mp hbox
  exact ⟨(Finset.mem_Icc.mp hg).1, (Finset.mem_Icc.mp (Finset.mem_product.mp hm).1).1,
    hdata⟩


def residues (d m : ℕ) : Finset ℕ :=
  (Finset.range m).filter (fun r => m ∣ polynomial d r)

/-- Arithmetic can count the actual roster one primitive norm at a time. -/
theorem roots_card_eq (d X : ℕ) :
    (roots d X).card =
      ∑ g ∈ Finset.Icc 1 X, ∑ m ∈ Finset.Icc 1 (X/g^2), (residues d m).card := by
  let row (g : ℕ) :=
    (Finset.Icc 1 (X/g^2) ×ˢ Finset.range X).filter
      (fun mr => mr.2 < mr.1 ∧ mr.1 ∣ polynomial d mr.2)
  have houter :
      (∑ t ∈ roots d X, (1 : ℕ)) =
        ∑ g ∈ Finset.Icc 1 X, ∑ _ ∈ row g, (1 : ℕ) := by
    apply Finset.sum_finset_product
    intro t
    simp only [roots, row, Finset.mem_filter, Finset.mem_product, Finset.mem_Icc,
      Finset.mem_range]
    constructor
    · intro ⟨⟨hg, ⟨hm,hr⟩⟩, hgm, hlt, hdiv⟩
      have hg0 : 0 < t.1^2 := pow_pos hg.1 2
      have hm' : t.2.1 ≤ X/t.1^2 :=
        (Nat.le_div_iff_mul_le hg0).mpr (by simpa only [mul_comm] using hgm)
      exact ⟨hg, ⟨⟨hm.1, hm'⟩, hr⟩, hlt, hdiv⟩
    · intro ⟨hg, ⟨⟨hm,hr⟩,hlt,hdiv⟩⟩
      have hg0 : 0 < t.1^2 := pow_pos hg.1 2
      have hgm := (Nat.le_div_iff_mul_le hg0).mp hm.2
      exact ⟨⟨hg, ⟨⟨hm.1,hm.2.trans (Nat.div_le_self _ _)⟩,hr⟩⟩,
        by simpa only [mul_comm] using hgm, hlt, hdiv⟩
  have hinner (g : ℕ) :
      (∑ _ ∈ row g, (1 : ℕ)) =
        ∑ m ∈ Finset.Icc 1 (X/g^2), ∑ _ ∈ residues d m, (1 : ℕ) := by
    apply Finset.sum_finset_product
    intro mr
    simp only [row, residues, Finset.mem_filter, Finset.mem_product, Finset.mem_Icc,
      Finset.mem_range]
    constructor
    · exact fun ⟨⟨hm,_⟩,hr,hdiv⟩ => ⟨hm,hr,hdiv⟩
    · intro ⟨hm,hr,hdiv⟩
      exact ⟨⟨hm,hr.trans_le (hm.2.trans (Nat.div_le_self _ _))⟩,hr,hdiv⟩
  simp_rw [hinner] at houter
  simpa using houter

theorem ramified_residues {d p : ℕ} (hd : d % 8 = 3)
    (hp : p.Prime) (hodd : p % 2 = 1) (hpd : p ∣ d) :
    residues d p = {(p-1)/2} := by
  have hd4 : 4*((d+1)/4) = d+1 := by omega
  have he (r : ℕ) : (2*r+1)^2+d = 4*polynomial d r := by
    unfold polynomial
    nlinarith only [hd4]
  ext r
  simp only [residues, Finset.mem_filter, Finset.mem_range, Finset.mem_singleton]
  constructor
  · intro ⟨hr,hdiv⟩
    have hsum : p ∣ (2*r+1)^2+d := by rw [he]; exact dvd_mul_of_dvd_right hdiv _
    have hb : p ∣ 2*r+1 := hp.dvd_of_dvd_pow ((Nat.dvd_add_iff_left hpd).mpr hsum)
    obtain ⟨q,hq⟩ := hb
    have hq0 : 1 ≤ q := by
      by_contra! h
      have : q = 0 := by omega
      simp [this] at hq
    have hq1 : q ≤ 1 := by
      by_contra! h
      have hk := Nat.mul_le_mul_left p (show 2 ≤ q by omega)
      omega
    have hqeq : q = 1 := by omega
    rw [hqeq,mul_one] at hq
    omega
  · intro hr
    have hb : 2*r+1 = p := by omega
    have hsum : p ∣ 4*polynomial d r := by
      rw [← he, hb]
      exact dvd_add (dvd_pow_self p (by decide : 2 ≠ 0)) hpd
    have hn4 : ¬p ∣ 4 := by
      intro h
      have hp4 := Nat.le_of_dvd (by decide : 0 < 4) h
      have hp2 := hp.two_le
      have hp3 : p = 3 := by omega
      exact (by decide : ¬(3 : ℕ) ∣ 4) (hp3 ▸ h)
    exact ⟨by omega,(hp.dvd_mul.mp hsum).resolve_left hn4⟩

theorem no_root_at_two {d : ℕ} (hd : d % 8 = 3) (r : ℕ) :
    ¬ 2 ∣ polynomial d r := by
  have hconstant : ((d+1)/4) % 2 = 1 := by omega
  have hpol : polynomial d r % 2 = 1 := by
    unfold polynomial
    rw [Nat.add_mod (r^2+r), hconstant, Nat.add_mod (r^2), Nat.pow_mod]
    have hparity : r % 2 = 0 ∨ r % 2 = 1 := by omega
    rcases hparity with h | h <;> norm_num [h]
  exact fun h => by have hz := Nat.mod_eq_zero_of_dvd h; omega

theorem no_root_at_ramified_square {d p : ℕ} (hsf : Squarefree d) (hd : d % 8 = 3)
    (hp : p.Prime) (hpd : p ∣ d) (r : ℕ) : ¬ p^2 ∣ polynomial d r := by
  intro hdiv
  have hd4 : 4*((d+1)/4) = d+1 := by omega
  have he : (2*r+1)^2+d = 4*polynomial d r := by
    unfold polynomial
    nlinarith only [hd4]
  have hsq : p^2 ∣ (2*r+1)^2+d := by
    rw [he]
    exact dvd_mul_of_dvd_right hdiv _
  have hlin : p ∣ (2*r+1)^2 := by
    have hsum := (dvd_pow_self p (by decide : 2 ≠ 0)).trans hsq
    exact (Nat.dvd_add_iff_left hpd).mpr hsum
  have hr : p ∣ 2*r+1 := hp.dvd_of_dvd_pow hlin
  have hp2 : p^2 ∣ (2*r+1)^2 := pow_dvd_pow_of_dvd hr 2
  have hD : p^2 ∣ d := (Nat.dvd_add_iff_right hp2).mpr hsq
  exact hp.ne_one (Nat.isUnit_iff.mp (hsf p (by simpa only [pow_two] using hD)))


/-! ## Public access to the (native: `private`) shift polynomial

The native file declares the shift polynomial as `private def polynomial`.  A `private`
definition is still transparent to the kernel, so both `residues` and `roots` unfold to the
same public copy `poly` by `rfl`; nothing about the native statement changes. -/

/-- Public copy of the native (private) shift polynomial `r^2 + r + (d+1)/4`. -/
def poly (d r : ℕ) : ℕ := r^2 + r + (d+1)/4

theorem residues_eq_poly (d m : ℕ) :
    residues d m = (Finset.range m).filter (fun r => m ∣ poly d r) := rfl

theorem roots_eq_poly (d X : ℕ) :
    roots d X = ((Finset.Icc 1 X) ×ˢ (Finset.Icc 1 X ×ˢ Finset.range X)).filter
      (fun t => t.1^2 * t.2.1 ≤ X ∧ t.2.2 < t.2.1 ∧ t.2.1 ∣ poly d t.2.2) := rfl

theorem poly_eq_polynomial (d r : ℕ) : poly d r = polynomial d r := rfl

/-- `4c = d+1` when `d % 8 = 3`: the constant term `(d+1)/4` is an exact quarter of `d+1`. -/
theorem four_mul_div (d : ℕ) (hd : d % 8 = 3) : 4 * ((d+1)/4) = d + 1 := by omega

/-- Completing the square: `4 (r^2+r+c) = (2r+1)^2 + d`. -/
theorem four_mul_poly (d r : ℕ) (hd : d % 8 = 3) :
    4 * poly d r = (2*r+1)^2 + d := by
  unfold poly
  have h4 := four_mul_div d hd
  have : 4 * (r^2 + r + (d+1)/4) = 4*(r^2+r) + 4*((d+1)/4) := by ring
  rw [this, h4]; ring

/-- `(d+1)/4` is odd when `d % 8 = 3`. -/
theorem div_four_odd (d : ℕ) (hd : d % 8 = 3) : ((d+1)/4) % 2 = 1 := by omega

/-- The shift polynomial is always odd when `d % 8 = 3`. -/
theorem poly_odd (d : ℕ) (hd : d % 8 = 3) (r : ℕ) : poly d r % 2 = 1 := by
  obtain ⟨k, hk⟩ := Nat.even_mul_succ_self r
  have e : r^2 + r = k + k := by rw [show r^2 + r = r * (r+1) by ring, hk]
  have hc := div_four_odd d hd
  unfold poly
  rw [e]
  omega

#print axioms roots_card_eq
#print axioms ramified_residues
#print axioms no_root_at_two
#print axioms no_root_at_ramified_square

end A343099.RootDensity
