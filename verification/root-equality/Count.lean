import RhoPow
import Mathlib.NumberTheory.ArithmeticFunction.Defs

namespace A343099.Recover
open scoped BigOperators
open A343099.JacobiCharacter (chi)

/-! ## basic values of `rho` and `chi` -/

lemma rho_one (d : ℕ) : rho d 1 = 1 := by
  unfold rho
  rw [residues_eq]
  simp

lemma chi_zero_of_dvd {d p : ℕ} (hp : p.Prime) (hd0 : d ≠ 0) (hpd : p ∣ d) : chi d p = 0 := by
  haveI : NeZero d := ⟨hd0⟩
  rw [A343099.JacobiCharacter.chi, jacobiSym.eq_zero_iff_not_coprime, Int.gcd_natCast_natCast,
    Nat.gcd_eq_left hpd]
  exact fun h => hp.ne_one (by exact_mod_cast h)

lemma chi_two {d : ℕ} (hd : d % 8 = 3) : chi d 2 = -1 := by
  have h : chi d 2 = jacobiSym (2:ℤ) d := by simp [A343099.JacobiCharacter.chi]
  rw [h, jacobiSym.at_two (Nat.odd_iff.mpr (d_odd hd))]
  rw [ZMod.χ₈_nat_eq_if_mod_eight]
  rw [if_neg (by omega), if_neg (by omega)]

lemma chi_sq_one {d p : ℕ} (hp : p.Prime) (hpd : ¬ p ∣ d) : chi d p * chi d p = 1 := by
  have hd0 : d ≠ 0 := by rintro rfl; exact hpd (dvd_zero p)
  haveI : NeZero d := ⟨hd0⟩
  have hne : chi d p ≠ 0 := by
    intro h0
    rw [A343099.JacobiCharacter.chi, jacobiSym.eq_zero_iff_not_coprime,
      Int.gcd_natCast_natCast] at h0
    apply h0
    have hg : Nat.gcd p d = 1 := by
      rcases (Nat.dvd_prime hp).mp (Nat.gcd_dvd_left p d) with h1 | h1
      · exact h1
      · exact absurd (h1 ▸ Nat.gcd_dvd_right p d) hpd
    rw [hg]
  have hb := A343099.JacobiCharacter.chi_bounded d p
  rcases Int.abs_le_one_iff.mp hb with h | h | h
  · exact absurd h hne
  · rw [h]; norm_num
  · rw [h]; norm_num

/-! ## ramified primes -/

lemma rho_ramified {d p : ℕ} (hsf : Squarefree d) (hd : d % 8 = 3) (hp : p.Prime)
    (hpd : p ∣ d) : rho d p = 1 := by
  have hodd : p % 2 = 1 := by
    rcases hp.eq_two_or_odd with h | h
    · rw [h] at hpd; omega
    · exact h
  unfold rho
  rw [A343099.RootDensity.ramified_residues hd hp hodd hpd]
  simp

lemma rho_ramified_pow {d p k : ℕ} (hsf : Squarefree d) (hd : d % 8 = 3) (hp : p.Prime)
    (hpd : p ∣ d) (hk : 2 ≤ k) : rho d (p^k) = 0 := by
  unfold rho
  rw [residues_eq, Finset.card_eq_zero, ← Finset.not_nonempty_iff_eq_empty]
  rintro ⟨r, hr⟩
  rw [Finset.mem_filter] at hr
  exact A343099.RootDensity.no_root_at_ramified_square hsf hd hp hpd r
    ((pow_dvd_pow p hk).trans hr.2)

lemma rho_prime_pow_any {d p k : ℕ} (hd : d % 8 = 3) (hp : p.Prime) (hpd : ¬ p ∣ d)
    (hk : 0 < k) : (rho d (p^k) : ℤ) = 1 + chi d p := by
  rcases hp.eq_two_or_odd with h2 | hodd
  · subst h2
    rw [rho_two_pow hd hk, chi_two hd]
    norm_num
  · have hp2 : p ≠ 2 := by omega
    exact rho_prime_pow hd hp hp2 hpd hk

lemma chi_pow (d p i : ℕ) : chi d (p^i) = (chi d p)^i := by
  induction i with
  | zero => simp [A343099.JacobiCharacter.chi_one]
  | succ k ih => rw [pow_succ, pow_succ, A343099.JacobiCharacter.chi_mul, ih]

/-! ## the arithmetic functions `phi` and `psi` -/

def phi (d N : ℕ) : ℤ :=
  ∑ g ∈ (Finset.Icc 1 N).filter (fun g => g^2 ∣ N), (rho d (N / g^2) : ℤ)

def psi (d N : ℕ) : ℤ := ∑ m ∈ N.divisors, chi d m

lemma phi_zero (d : ℕ) : phi d 0 = 0 := by simp [phi]

lemma psi_zero (d : ℕ) : psi d 0 = 0 := by simp [psi]

lemma phi_one (d : ℕ) : phi d 1 = 1 := by
  unfold phi
  rw [show (Finset.Icc 1 1).filter (fun g => g^2 ∣ 1) = {1} from by decide]
  simp [rho_one]

lemma psi_one (d : ℕ) : psi d 1 = 1 := by
  unfold psi
  simp [A343099.JacobiCharacter.chi_one]

lemma gcd_reconstruct_dvd {m n g : ℕ} (h : m.Coprime n) (hg : g ∣ m*n) :
    g.gcd m * (g.gcd n) = g := by
  rw [← Nat.Coprime.gcd_mul g h]
  exact Nat.gcd_eq_left hg

lemma gcd_mul_eq_left' {m n a b : ℕ} (h : m.Coprime n) (ha : a ∣ m) (hb : b ∣ n) :
    (a*b).gcd m = a := by
  have h1 : a ∣ (a*b).gcd m := Nat.dvd_gcd (dvd_mul_right a b) ha
  have h2 : (a*b).gcd m ∣ a := by
    have hd1 : (a*b).gcd m ∣ a*b := Nat.gcd_dvd_left _ _
    have hd2 : (a*b).gcd m ∣ m := Nat.gcd_dvd_right _ _
    exact ((h.coprime_dvd_left hd2).coprime_dvd_right hb).dvd_of_dvd_mul_right hd1
  exact Nat.dvd_antisymm h2 h1

lemma gcd_mul_eq_right' {m n a b : ℕ} (h : m.Coprime n) (ha : a ∣ m) (hb : b ∣ n) :
    (a*b).gcd n = b := by
  rw [Nat.mul_comm a b]
  exact gcd_mul_eq_left' h.symm hb ha

lemma psi_mul {d m n : ℕ} (h : m.Coprime n) : psi d (m*n) = psi d m * psi d n := by
  rcases eq_or_ne m 0 with rfl | hm
  · have hn : n = 1 := by simpa using h
    subst hn
    simp [psi]
  rcases eq_or_ne n 0 with rfl | hn
  · have hm1 : m = 1 := by simpa using h
    subst hm1
    simp [psi]
  classical
  unfold psi
  have hmul : m*n ≠ 0 := Nat.mul_ne_zero hm hn
  refine Eq.trans (Finset.sum_bij (s := (m*n).divisors) (t := m.divisors ×ˢ n.divisors)
    (f := fun x => chi d x) (g := fun p : ℕ × ℕ => chi d p.1 * chi d p.2)
    (fun x (_ : x ∈ (m*n).divisors) => (x.gcd m, x.gcd n)) ?_ ?_ ?_ ?_) ?_
  · intro x hx
    rw [Nat.mem_divisors] at hx
    rw [Finset.mem_product, Nat.mem_divisors, Nat.mem_divisors]
    exact ⟨⟨Nat.gcd_dvd_right x m, hm⟩, ⟨Nat.gcd_dvd_right x n, hn⟩⟩
  · intro x1 hx1 x2 hx2 heq
    rw [Nat.mem_divisors] at hx1 hx2
    simp only [Prod.mk.injEq] at heq
    have h1 := gcd_reconstruct_dvd h hx1.1
    have h2 := gcd_reconstruct_dvd h hx2.1
    rw [heq.1, heq.2] at h1
    omega
  · intro p hp
    rw [Finset.mem_product, Nat.mem_divisors, Nat.mem_divisors] at hp
    obtain ⟨⟨ha, _⟩, ⟨hb, _⟩⟩ := hp
    exact ⟨p.1 * p.2, by rw [Nat.mem_divisors]; exact ⟨mul_dvd_mul ha hb, hmul⟩,
      by rw [gcd_mul_eq_left' h ha hb, gcd_mul_eq_right' h ha hb]⟩
  · intro x hx
    rw [Nat.mem_divisors] at hx
    conv_lhs => rw [← gcd_reconstruct_dvd h hx.1]
    exact A343099.JacobiCharacter.chi_mul d (x.gcd m) (x.gcd n)
  · rw [Finset.sum_product, Finset.sum_mul]
    refine Finset.sum_congr rfl (fun a _ => ?_)
    rw [Finset.mul_sum]

/-! ## multiplicativity of `phi` -/

lemma gcd_sq_dvd_left {m n g : ℕ} (h : m.Coprime n) (hg : g^2 ∣ m*n) : (g.gcd m)^2 ∣ m := by
  have h1 : (g.gcd m)^2 ∣ g^2 := pow_dvd_pow_of_dvd (Nat.gcd_dvd_left g m) 2
  have h2 : (g.gcd m)^2 ∣ m*n := h1.trans hg
  have hcop : ((g.gcd m)^2).Coprime n :=
    Nat.Coprime.pow_left 2 (h.coprime_dvd_left (Nat.gcd_dvd_right g m))
  exact hcop.dvd_of_dvd_mul_right h2

lemma gcd_sq_dvd_right {m n g : ℕ} (h : m.Coprime n) (hg : g^2 ∣ m*n) : (g.gcd n)^2 ∣ n := by
  have h1 : (g.gcd n)^2 ∣ g^2 := pow_dvd_pow_of_dvd (Nat.gcd_dvd_left g n) 2
  have h2 : (g.gcd n)^2 ∣ m*n := h1.trans hg
  have hcop : ((g.gcd n)^2).Coprime m :=
    Nat.Coprime.pow_left 2 (h.symm.coprime_dvd_left (Nat.gcd_dvd_right g n))
  rw [Nat.mul_comm m n] at h2
  exact hcop.dvd_of_dvd_mul_right h2

lemma gcd_reconstruct {m n g : ℕ} (h : m.Coprime n) (hg : g^2 ∣ m*n) :
    g.gcd m * (g.gcd n) = g := by
  have hg' : g * g ∣ m*n := by rwa [pow_two] at hg
  have hgd : g ∣ m*n := (dvd_mul_right g g).trans hg'
  rw [← Nat.Coprime.gcd_mul g h]
  exact Nat.gcd_eq_left hgd

lemma gcd_mul_eq_left {m n a b : ℕ} (h : m.Coprime n) (ha : a^2 ∣ m) (hb : b^2 ∣ n) :
    (a*b).gcd m = a := by
  have ha' : a * a ∣ m := by rwa [pow_two] at ha
  have hb' : b * b ∣ n := by rwa [pow_two] at hb
  have ham : a ∣ m := (dvd_mul_right a a).trans ha'
  have hbn : b ∣ n := (dvd_mul_right b b).trans hb'
  have h1 : a ∣ (a*b).gcd m := Nat.dvd_gcd (dvd_mul_right a b) ham
  have h2 : (a*b).gcd m ∣ a := by
    have hd1 : (a*b).gcd m ∣ a*b := Nat.gcd_dvd_left _ _
    have hd2 : (a*b).gcd m ∣ m := Nat.gcd_dvd_right _ _
    have hcop : ((a*b).gcd m).Coprime b :=
      (h.coprime_dvd_left hd2).coprime_dvd_right hbn
    exact hcop.dvd_of_dvd_mul_right hd1
  exact Nat.dvd_antisymm h2 h1

lemma gcd_mul_eq_right {m n a b : ℕ} (h : m.Coprime n) (ha : a^2 ∣ m) (hb : b^2 ∣ n) :
    (a*b).gcd n = b := by
  rw [Nat.mul_comm a b]
  exact gcd_mul_eq_left h.symm hb ha

lemma div_sq_prod {m n g : ℕ} (hm : m ≠ 0) (hn : n ≠ 0) (h : m.Coprime n)
    (hg : g^2 ∣ m*n) :
    m*n / g^2 = (m / (g.gcd m)^2) * (n / (g.gcd n)^2) := by
  set a := g.gcd m with ha
  set b := g.gcd n with hb
  have ha2 : a^2 ∣ m := gcd_sq_dvd_left h hg
  have hb2 : b^2 ∣ n := gcd_sq_dvd_right h hg
  have hgab : a * b = g := gcd_reconstruct h hg
  have ha0 : a^2 ≠ 0 := by
    rintro h0
    rw [h0] at ha2
    exact hm (by simpa using ha2)
  have hb0 : b^2 ≠ 0 := by
    rintro h0
    rw [h0] at hb2
    exact hn (by simpa using hb2)
  have hpos : 0 < a^2 * b^2 := Nat.pos_of_ne_zero (Nat.mul_ne_zero ha0 hb0)
  refine Nat.eq_of_mul_eq_mul_right hpos ?_
  have hg' : a^2 * b^2 ∣ m*n := by
    rwa [show a^2 * b^2 = g^2 from by rw [← hgab]; ring]
  have hR : m*n / g^2 * (a^2*b^2) = m*n := by
    rw [show g^2 = a^2 * b^2 from by rw [← hgab]; ring]
    exact Nat.div_mul_cancel hg'
  have hL : (m / a^2 * (n / b^2)) * (a^2*b^2) = m*n := by
    have hm1 : m / a^2 * a^2 = m := Nat.div_mul_cancel ha2
    have hn1 : n / b^2 * b^2 = n := Nat.div_mul_cancel hb2
    calc (m / a^2 * (n / b^2)) * (a^2*b^2)
        = (m / a^2 * a^2) * (n / b^2 * b^2) := by ring
      _ = m * n := by rw [hm1, hn1]
  exact hR.trans hL.symm

lemma phi_mul {d m n : ℕ} (h : m.Coprime n) : phi d (m*n) = phi d m * phi d n := by
  rcases eq_or_ne m 0 with rfl | hm
  · have hn : n = 1 := by simpa using h
    subst hn
    simp [phi]
  rcases eq_or_ne n 0 with rfl | hn
  · have hm1 : m = 1 := by simpa using h
    subst hm1
    simp [phi]
  classical
  unfold phi
  set B := (Finset.Icc 1 m).filter (fun a => a^2 ∣ m) with hB
  set C := (Finset.Icc 1 n).filter (fun b => b^2 ∣ n) with hC
  refine Eq.trans (Finset.sum_bij
    (s := (Finset.Icc 1 (m*n)).filter (fun g => g^2 ∣ m*n)) (t := B ×ˢ C)
    (f := fun g => (rho d (m*n / g^2) : ℤ))
    (g := fun p : ℕ × ℕ => (rho d (m / p.1^2) : ℤ) * (rho d (n / p.2^2) : ℤ))
    (fun g (_ : g ∈ (Finset.Icc 1 (m*n)).filter (fun g => g^2 ∣ m*n))
      => (g.gcd m, g.gcd n)) ?_ ?_ ?_ ?_) ?_
  · -- membership
    intro g hg
    rw [Finset.mem_filter, Finset.mem_Icc] at hg
    obtain ⟨⟨hg1, hg2⟩, hgd⟩ := hg
    rw [Finset.mem_product, hB, hC, Finset.mem_filter, Finset.mem_filter, Finset.mem_Icc,
      Finset.mem_Icc]
    have hpos : 0 < g := by omega
    refine ⟨⟨⟨Nat.pos_of_dvd_of_pos (Nat.gcd_dvd_left g m) hpos, ?_⟩,
      gcd_sq_dvd_left h hgd⟩,
      ⟨⟨Nat.pos_of_dvd_of_pos (Nat.gcd_dvd_left g n) hpos, ?_⟩,
      gcd_sq_dvd_right h hgd⟩⟩
    · exact Nat.le_of_dvd (Nat.pos_of_ne_zero hm) (Nat.gcd_dvd_right g m)
    · exact Nat.le_of_dvd (Nat.pos_of_ne_zero hn) (Nat.gcd_dvd_right g n)
  · -- injectivity
    intro g1 hg1 g2 hg2 heq
    simp only [Prod.mk.injEq] at heq
    rw [Finset.mem_filter] at hg1 hg2
    have h1 := gcd_reconstruct h hg1.2
    have h2 := gcd_reconstruct h hg2.2
    rw [heq.1, heq.2] at h1
    omega
  · -- surjectivity
    intro p hp
    rw [Finset.mem_product, hB, hC, Finset.mem_filter, Finset.mem_filter, Finset.mem_Icc,
      Finset.mem_Icc] at hp
    obtain ⟨⟨⟨ha1, ha2⟩, ha3⟩, ⟨⟨hb1, hb2⟩, hb3⟩⟩ := hp
    refine ⟨p.1 * p.2, ?_, ?_⟩
    · rw [Finset.mem_filter, Finset.mem_Icc]
      exact ⟨⟨by nlinarith, by nlinarith⟩, by rw [mul_pow]; exact mul_dvd_mul ha3 hb3⟩
    · rw [gcd_mul_eq_left h ha3 hb3, gcd_mul_eq_right h ha3 hb3]
  · -- the summands agree
    intro g hg
    rw [Finset.mem_filter] at hg
    rw [div_sq_prod hm hn h hg.2]
    have hcop : (m / (g.gcd m)^2).Coprime (n / (g.gcd n)^2) :=
      (h.coprime_dvd_left (Nat.div_dvd_of_dvd (gcd_sq_dvd_left h hg.2))).coprime_dvd_right
        (Nat.div_dvd_of_dvd (gcd_sq_dvd_right h hg.2))
    rw [rho_mul hcop]
    push_cast
    ring
  · -- the product of the two sums
    rw [Finset.sum_product, Finset.sum_mul]
    refine Finset.sum_congr rfl (fun a _ => ?_)
    rw [Finset.mul_sum]

lemma phi_isMult (d : ℕ) :
    ArithmeticFunction.IsMultiplicative ⟨phi d, phi_zero d⟩ :=
  ⟨phi_one d, fun {_ _} h => phi_mul h⟩

lemma psi_isMult (d : ℕ) :
    ArithmeticFunction.IsMultiplicative ⟨psi d, psi_zero d⟩ :=
  ⟨psi_one d, fun {_ _} h => psi_mul h⟩

end A343099.Recover
