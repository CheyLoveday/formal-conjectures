import Mathlib

/-! Unique ordered minimum-volume cuboids of surface 6n², OEIS A375786. -/

namespace CuboidMinimum

abbrev Edges := ℕ × ℕ × ℕ

def feasible (n : ℕ) (p : Edges) : Prop :=
  1 ≤ p.1 ∧ p.1 ≤ p.2.1 ∧ p.2.1 ≤ p.2.2 ∧
    p.1*p.2.1 + p.2.1*p.2.2 + p.1*p.2.2 = 3*n^2

def volume (p : Edges) : ℕ := p.1*p.2.1*p.2.2

def StrictMinimum (n : ℕ) (p : Edges) : Prop :=
  feasible n p ∧ ∀ q, feasible n q → q ≠ p → volume p < volume q

def minimizer (n : ℕ) : Edges :=
  let s := 3*n^2
  let m := s+1
  if m.Prime then (2, 2, s/4-1)
  else (1, m.minFac-1, m/m.minFac-1)

private theorem sum_factors {u t v w : ℕ} (huv : u < v) (hvw : v ≤ w)
    (h : u*t = v*w) : v+w < u+t := by
  zify at *
  by_contra! hle
  nlinarith [mul_pos (sub_pos.mpr huv) (sub_pos.mpr (lt_of_lt_of_le huv hvw)),
    mul_nonneg (Int.natCast_nonneg u) (sub_nonneg.mpr hle)]

private theorem large_first {x y z : ℕ} (hx : 3 ≤ x) (hy : x ≤ y) (hz : y ≤ z) :
    x*y + y*z + x*z ≤ x*y*z := by
  nlinarith only [Nat.mul_le_mul_left (x*y) (hx.trans (hy.trans hz)),
    Nat.mul_le_mul_left (y*z) hx, Nat.mul_le_mul_left (x*z) (hx.trans hy)]

private theorem two_first {y z : ℕ} (hy : 2 ≤ y) (hz : y ≤ z) :
    2*y+y*z+2*z ≤ 2*y*z+4 := by
  zify at *
  nlinarith [mul_nonneg (sub_nonneg.mpr hy) (sub_nonneg.mpr (hy.trans hz))]

private theorem two_first_strict {y z : ℕ} (hy : 2 < y) (hz : y ≤ z) :
    2*y+y*z+2*z < 2*y*z+4 := by
  zify at *
  nlinarith [mul_pos (sub_pos.mpr hy) (sub_pos.mpr (hy.trans_le hz))]

private theorem one_gap {a b : ℕ} (ha : 1 ≤ a) (hab : a ≤ b)
    (h : 12 ≤ a + a*b + b) : a*b+4 < a + a*b+b := by
  by_contra! hle
  have : a+b ≤ 4 := by omega
  have ha4 : a ≤ 4 := by omega
  have hb4 : b ≤ 4 := by omega
  interval_cases a <;> interval_cases b <;> omega

private theorem first_two_threshold {x y z : ℕ} (hx : 2 ≤ x) (hy : x ≤ y) (hz : y ≤ z) :
    12 ≤ x*y+y*z+x*z := by
  nlinarith only [Nat.mul_le_mul hx (hx.trans hy),
    Nat.mul_le_mul (hx.trans hy) (hx.trans (hy.trans hz)),
    Nat.mul_le_mul hx (hx.trans (hy.trans hz))]

private theorem one_min {n a b : ℕ} (hp : feasible n (1,a,b))
    (least : ∀ y z, feasible n (1,y,z) → a ≤ y) : StrictMinimum n (1,a,b) := by
  refine ⟨hp, ?_⟩
  rintro ⟨x,y,z⟩ hq hne
  obtain ⟨_, ha, hab, hpS⟩ := hp
  obtain ⟨hx, hxy, hyz, hqS⟩ := hq
  change 1 ≤ a at ha
  change a ≤ b at hab
  change 1*a+a*b+1*b = 3*n^2 at hpS
  change 1 ≤ x at hx
  change x ≤ y at hxy
  change y ≤ z at hyz
  change x*y+y*z+x*z = 3*n^2 at hqS
  change 1*a*b < x*y*z
  by_cases h1 : x = 1
  · subst x
    have hay := least y z ⟨le_rfl, hxy, hyz, hqS⟩
    rcases hay.eq_or_lt with h | h
    · subst y
      have he : (a+1)*(b+1) = (a+1)*(z+1) := by nlinarith only [hpS, hqS]
      have hbz : b = z := by
        have := Nat.eq_of_mul_eq_mul_left (by omega : 0 < a+1) he
        omega
      exact False.elim (hne (by simp [hbz]))
    · have he : (a+1)*(b+1) = (y+1)*(z+1) := by nlinarith only [hpS, hqS]
      have hs := sum_factors (Nat.add_lt_add_right h 1) (Nat.add_le_add_right hyz 1) he
      nlinarith only [hs, hpS, hqS]
  · have hx2 : 2 ≤ x := by omega
    have ht := first_two_threshold hx2 hxy hyz
    have hg := one_gap ha hab (by nlinarith only [ht, hpS, hqS])
    rcases hx2.eq_or_lt with h | h
    · subst x
      have hh := two_first hxy hyz
      nlinarith only [hh, hg, hpS, hqS]
    · have hh := large_first h hxy hyz
      nlinarith only [hh, hg, hpS, hqS]

private theorem composite_min {n : ℕ} (hn : 0 < n) (hc : ¬ (3*n^2+1).Prime) :
    StrictMinimum n (1,(3*n^2+1).minFac-1,(3*n^2+1)/(3*n^2+1).minFac-1) := by
  let m := 3*n^2+1
  let d := m.minFac
  let e := m/d
  have hm : 1 < m := by dsimp [m]; nlinarith only [Nat.one_le_pow 2 n hn]
  have hd : 2 ≤ d := (Nat.minFac_prime (by omega : m ≠ 1)).two_le
  have hde : d ≤ e := Nat.minFac_le_div (by omega) hc
  have heq : d*e = m := Nat.mul_div_cancel' (Nat.minFac_dvd m)
  change StrictMinimum n (1,d-1,e-1)
  apply one_min
  · refine ⟨le_rfl, ?_, ?_, ?_⟩
    · change 1 ≤ d-1; omega
    · change d-1 ≤ e-1; omega
    · change 1*(d-1)+(d-1)*(e-1)+1*(e-1) = 3*n^2
      have hd' : d = (d-1)+1 := by omega
      have he' : e = (e-1)+1 := by omega
      rw [hd', he'] at heq
      change (d-1+1)*(e-1+1) = 3*n^2+1 at heq
      nlinarith only [heq]
  · intro y z h
    obtain ⟨_, hy, _, hS⟩ := h
    change 1 ≤ y at hy
    change 1*y+y*z+1*z = 3*n^2 at hS
    have hj : y+1 ∣ m := ⟨z+1, by dsimp [m]; nlinarith only [hS]⟩
    have := Nat.minFac_le_of_dvd (by omega : 2 ≤ y+1) hj
    change d ≤ y+1 at this
    omega

private theorem two_dvd_if_odd {n : ℕ} (ho : Odd n) : 2 ∣ 3*n^2+1 := by
  obtain ⟨k, rfl⟩ := ho
  exact ⟨6*k^2+6*k+2, by ring⟩

private theorem prime_min {n : ℕ} (hn : 0 < n) (hp : (3*n^2+1).Prime) :
    StrictMinimum n (2,2,(3*n^2)/4-1) := by
  have hm : 2 < 3*n^2+1 := by nlinarith [Nat.one_le_pow 2 n (by omega)]
  have he : Even n := by
    rcases Nat.even_or_odd n with h | h
    · exact h
    · have := (Nat.prime_dvd_prime_iff_eq Nat.prime_two hp).mp (two_dvd_if_odd h)
      omega
  obtain ⟨k, hk⟩ := he
  let b := 3*k^2-1
  have hkpos : 0 < k := by omega
  have hk2 := Nat.one_le_pow 2 k hkpos
  have hb : 2 ≤ b := by dsimp [b]; omega
  have hbp : 3*k^2 = b+1 := by dsimp [b]; omega
  have hs : 3*n^2 = 4+4*b := by rw [hk]; nlinarith only [hbp]
  have hdiv : (3*n^2)/4-1 = b := by omega
  rw [hdiv]
  refine ⟨⟨by norm_num, le_rfl, hb, ?_⟩, ?_⟩
  · change 2*2+2*b+2*b = 3*n^2
    omega
  · rintro ⟨x,y,z⟩ hq hne
    change 1 ≤ x ∧ x ≤ y ∧ y ≤ z ∧ x*y+y*z+x*z = 3*n^2 at hq
    obtain ⟨hx,hxy,hyz,hqS⟩ := hq
    change 2*2*b < x*y*z
    by_cases h1 : x=1
    · subst x
      have hd : y+1 ∣ 3*n^2+1 := ⟨z+1, by nlinarith only [hqS]⟩
      have hy1 : 2 ≤ y+1 := by omega
      have heq := (Nat.dvd_prime_two_le hp hy1).mp hd
      nlinarith only [hqS, heq, hxy, hyz, Nat.zero_le (y*z)]
    · by_cases h2 : x=2
      · subst x
        by_cases hy2 : y=2
        · subst y
          have : z=b := by omega
          exact False.elim (hne (by simp [this]))
        · have hh := two_first_strict (by omega : 2 < y) hyz
          nlinarith only [hh, hs, hqS]
      · have hh := large_first (by omega : 3 ≤ x) hxy hyz
        nlinarith only [hh, hs, hqS]

/-- The displayed divisor formula always gives the unique minimum-volume cuboid. -/
theorem minimizer_strict {n : ℕ} (hn : 0 < n) : StrictMinimum n (minimizer n) := by
  by_cases hp : (3*n^2+1).Prime
  · simpa [minimizer,hp] using prime_min hn hp
  · simpa [minimizer,hp] using composite_min hn hp

/-- For odd n the minimizing cuboid has two edges of length one. -/
theorem odd_minimizer {n : ℕ} (hn : Odd n) :
    minimizer n = (1,1,(3*n^2-1)/2) := by
  have hpos : 0 < n := by obtain ⟨k, rfl⟩ := hn; omega
  have hm : 2 < 3*n^2+1 := by nlinarith [Nat.one_le_pow 2 n (by omega)]
  have hd := two_dvd_if_odd hn
  have hp : ¬ (3*n^2+1).Prime := fun h ↦ by
    have := (Nat.prime_dvd_prime_iff_eq Nat.prime_two h).mp hd
    omega
  have hmin := (Nat.minFac_eq_two_iff _).mpr hd
  simp only [minimizer, ite_eq_right hp, hmin]
  congr 2
  omega

/-- The bounded finset in the A375786 dossier. -/
def cuboids (n : ℕ) : Finset Edges :=
  let range := Finset.Icc 1 (3*n^2)
  (range ×ˢ (range ×ˢ range)).filter fun (x,y,z) ↦
    x ≤ y ∧ y ≤ z ∧ x*y+y*z+x*z = 3*n^2

theorem mem_cuboids {n : ℕ} {p : Edges} : p ∈ cuboids n ↔ feasible n p := by
  obtain ⟨x,y,z⟩ := p
  simp only [cuboids, Finset.mem_filter, Finset.mem_product, Finset.mem_Icc, feasible]
  constructor
  · rintro ⟨⟨⟨hx,_⟩,_⟩, horder⟩
    exact ⟨hx,horder⟩
  · rintro ⟨hx,hxy,hyz,hs⟩
    have hz : z ≤ 3*n^2 := by
      have h : z ≤ x*z := by simpa using Nat.mul_le_mul_right z hx
      omega
    exact ⟨⟨⟨hx,(hxy.trans hyz).trans hz⟩,⟨hx.trans hxy,hyz.trans hz⟩,
      ⟨(hx.trans hxy).trans hyz,hz⟩⟩,hxy,hyz,hs⟩

/-- Every positive surface parameter has exactly one ordered volume minimizer. -/
theorem unique_minimum {n : ℕ} (hn : 0 < n) :
    ∃! p, p ∈ cuboids n ∧ ∀ q ∈ cuboids n, volume p ≤ volume q := by
  obtain ⟨hm,hstrict⟩ := minimizer_strict hn
  refine ⟨minimizer n, ⟨mem_cuboids.mpr hm, ?_⟩, ?_⟩
  · intro q hq
    by_cases h : q = minimizer n
    · simp [h]
    · exact (hstrict q (mem_cuboids.mp hq) h).le
  · intro q hq
    by_contra h
    exact (hstrict q (mem_cuboids.mp hq.1) h).not_ge
      (hq.2 (minimizer n) (mem_cuboids.mpr hm))

/-- Closed form of the minimum volume itself, with the prime branch simplified. -/
theorem minimum_volume {n : ℕ} (hn : 0 < n) :
    volume (minimizer n) =
      if (3*n^2+1).Prime then 3*n^2-4
      else ((3*n^2+1).minFac-1)*((3*n^2+1)/(3*n^2+1).minFac-1) := by
  by_cases hp : (3*n^2+1).Prime
  · have hs := (prime_min hn hp).1.2.2.2
    change 2*2+2*(3*n^2/4-1)+2*(3*n^2/4-1) = 3*n^2 at hs
    simp only [minimizer, ite_eq_left hp, volume]
    apply Nat.eq_sub_of_add_eq
    nlinarith only [hs]
  · simp [minimizer,volume,hp]

#print axioms minimizer_strict
#print axioms odd_minimizer
#print axioms unique_minimum
#print axioms minimum_volume

end CuboidMinimum
