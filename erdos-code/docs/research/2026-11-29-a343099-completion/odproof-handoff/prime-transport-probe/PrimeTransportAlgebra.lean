import Mathlib

/-! Independent coordinate-algebra implementation draft.
    UNCOMPILED: no Lean runtime was available in the authoring session.
    These are auxiliary algebra leaves, not H1 or the registered theorem. -/
namespace A343099.PrimeTransport

@[ext] structure Q (R : Type*) where
  re : R
  i : R
  j : R
  k : R

section Ring
variable {R : Type*} [CommRing R]

def scalar (r : R) : Q R := ⟨r,0,0,0⟩
def pure (x y z : R) : Q R := ⟨0,x,y,z⟩
def neg (a : Q R) : Q R := ⟨-a.re,-a.i,-a.j,-a.k⟩
def conj (a : Q R) : Q R := ⟨a.re,-a.i,-a.j,-a.k⟩
def mul (a b : Q R) : Q R :=
  ⟨a.re*b.re-a.i*b.i-a.j*b.j-a.k*b.k,
   a.re*b.i+a.i*b.re+a.j*b.k-a.k*b.j,
   a.re*b.j-a.i*b.k+a.j*b.re+a.k*b.i,
   a.re*b.k+a.i*b.j-a.j*b.i+a.k*b.re⟩
def normSq (a : Q R) : R := a.re^2+a.i^2+a.j^2+a.k^2

theorem mul_assoc (a b c : Q R) : mul (mul a b) c = mul a (mul b c) := by
  ext <;> simp [mul] <;> ring

theorem normSq_mul (a b : Q R) : normSq (mul a b) = normSq a * normSq b := by
  simp [normSq,mul]
  ring

theorem normSq_conj (a : Q R) : normSq (conj a) = normSq a := by
  simp [normSq,conj]

theorem mul_conj (a : Q R) : mul a (conj a) = scalar (normSq a) := by
  ext <;> simp [mul,conj,scalar,normSq] <;> ring

theorem conj_mul_self (a : Q R) : mul (conj a) a = scalar (normSq a) := by
  ext <;> simp [mul,conj,scalar,normSq] <;> ring

theorem conj_mul (a b : Q R) : conj (mul a b) = mul (conj b) (conj a) := by
  ext <;> simp [mul,conj] <;> ring

theorem mul_neg (a b : Q R) : mul a (neg b) = neg (mul a b) := by
  ext <;> simp [mul,neg] <;> ring

theorem neg_mul (a b : Q R) : mul (neg a) b = neg (mul a b) := by
  ext <;> simp [mul,neg] <;> ring

theorem neg_neg (a : Q R) : neg (neg a) = a := by
  ext <;> simp [neg]

theorem pure_sq (a b c : R) :
    mul (pure a b c) (pure a b c) = scalar (-(a^2+b^2+c^2)) := by
  ext <;> simp [mul,pure,scalar] <;> ring

theorem repeated_axis (a b : R) :
    mul (pure a a b) (pure 1 (-1) 0) = neg (mul (pure 1 (-1) 0) (pure a a b)) := by
  ext <;> simp [mul,pure,neg] <;> ring

-- Algebraic transport: no ideal, order or class group is used.
theorem transport_commutes (a a' u b v : Q R)
    (hu : mul a (conj u) = neg (mul (conj u) a))
    (ht : mul a b = mul b a')
    (hv : mul a' v = neg (mul v a'))
    (hb : mul a' (conj b) = mul (conj b) a) :
    let G := mul (mul (mul (conj u) b) v) (conj b)
    mul a G = mul G a := by
  dsimp only
  calc
    mul a (mul (mul (mul (conj u) b) v) (conj b)) =
        mul (mul (mul (mul a (conj u)) b) v) (conj b) := by
          simp only [mul_assoc]
    _ = mul (mul (mul (neg (mul (conj u) a)) b) v) (conj b) := by rw [hu]
    _ = neg (mul (mul (mul (mul (conj u) a) b) v) (conj b)) := by
          simp only [neg_mul]
    _ = neg (mul (mul (mul (conj u) (mul a b)) v) (conj b)) := by
          simp only [mul_assoc]
    _ = neg (mul (mul (mul (conj u) (mul b a')) v) (conj b)) := by rw [ht]
    _ = neg (mul (mul (mul (conj u) b) (mul a' v)) (conj b)) := by
          simp only [mul_assoc]
    _ = neg (mul (mul (mul (conj u) b) (neg (mul v a'))) (conj b)) := by rw [hv]
    _ = mul (mul (mul (conj u) b) (mul v a')) (conj b) := by
          simp only [mul_neg,neg_mul,neg_neg]
    _ = mul (mul (mul (conj u) b) v) (mul a' (conj b)) := by
          simp only [mul_assoc]
    _ = mul (mul (mul (conj u) b) v) (mul (conj b) a) := by rw [hb]
    _ = mul (mul (mul (mul (conj u) b) v) (conj b)) a := by
          simp only [mul_assoc]

end Ring

-- The Bezout premise is supplied by the squarefree primitive seed bridge.
theorem primitive_centralizer {a b t x y z : ℤ} (ha : a ≠ 0)
    (hbez : ∃ m n : ℤ, m*a+n*b=1)
    (h : mul (pure a a b) (⟨t,x,y,z⟩ : Q ℤ) = mul ⟨t,x,y,z⟩ (pure a a b)) :
    ∃ k : ℤ, x=k*a ∧ y=k*a ∧ z=k*b := by
  have hz := congrArg Q.k h
  change 0*z+a*y-a*x+b*t=t*b+x*a-y*a+z*0 at hz
  have hzero : a*(y-x)=0 := by nlinarith only [hz]
  have hy : y=x := by
    rcases mul_eq_zero.mp hzero with h0 | h0
    · exact (ha h0).elim
    · exact sub_eq_zero.mp h0
  have hx := congrArg Q.i h
  change 0*x+a*t+a*z-b*y=t*a+x*0+y*b-z*a at hx
  rw [hy] at hx
  have hcross : a*z=b*x := by nlinarith only [hx]
  obtain ⟨m,n,hmn⟩ := hbez
  have hX : x=(m*x+n*z)*a := by
    calc
      x=(m*a+n*b)*x := by rw [hmn,one_mul]
      _=m*a*x+n*(b*x) := by ring
      _=(m*x+n*z)*a := by rw [← hcross]; ring
  have hZ : z=(m*x+n*z)*b := by
    calc
      z=(m*a+n*b)*z := by rw [hmn,one_mul]
      _=m*(a*z)+n*b*z := by ring
      _=(m*x+n*z)*b := by rw [hcross]; ring
  exact ⟨m*x+n*z,hX,hy.trans hX,hZ⟩

-- Sharp numerical consequence of the nonzero centralizer coordinate.
theorem sharp_norm_consequence {d p t k : ℤ} (hp : 0 < p) (hd : 3*p^2 ≤ d)
    (hk : k ≠ 0) (hn : t^2+k^2*d=4*p^2) :
    k^2=1 ∧ t^2+d=4*p^2 := by
  have hdpos : 0 < d := by nlinarith only [hd,sq_pos_of_pos hp]
  have hkone : 1 ≤ k^2 := by
    rcases le_or_gt k 0 with h | h
    · have h' : k ≤ -1 := by omega
      nlinarith only [sq_nonneg (k+1), h']
    · have h' : 1 ≤ k := by omega
      nlinarith only [sq_nonneg (k-1), h']
  have hkle : k^2 ≤ 1 := by
    by_contra! h
    have h2 : 2 ≤ k^2 := by omega
    have he := mul_le_mul_of_nonneg_right h2 hdpos.le
    nlinarith only [he,hd,hn,sq_nonneg t,sq_pos_of_pos hp]
  have hkq : k^2=1 := le_antisymm hkle hkone
  exact ⟨hkq,by simpa [hkq] using hn⟩

end A343099.PrimeTransport
