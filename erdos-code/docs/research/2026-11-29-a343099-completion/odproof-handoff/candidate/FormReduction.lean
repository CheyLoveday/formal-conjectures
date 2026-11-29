import Mathlib.Data.Int.Interval
import Mathlib.Data.Nat.Squarefree
import Mathlib.Data.Finset.Prod
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! A343099.DENSITY.v2: integral form reduction with explicit oriented basis
pullback, no class-group quotient, no uniqueness-of-reduced-form theorem.
Adapted from the retained dependency bundle for the pinned Lean environment.
-/
namespace A343099FormReduction

abbrev Form := ℤ × ℤ × ℤ

def Q (a b c x y : ℤ) : ℤ := a*x^2+b*x*y+c*y^2

def polar (a b c x y z w : ℤ) : ℤ := 2*a*x*z+b*(x*w+y*z)+2*c*y*w

def D (a b c : ℤ) : ℤ := 4*a*c-b^2

def Canonical (a b c : ℤ) : Prop :=
  0<a ∧ -a<b ∧ b≤a ∧ a≤c ∧ (a=c→0≤b)

-- Match the existing H2 finite form count literally.
def reducedForms (d : ℕ) : Finset Form :=
  ((Finset.Icc (1 : ℤ) (d : ℤ)) ×ˢ
    ((Finset.Icc (-(d : ℤ)) (d : ℤ)) ×ˢ Finset.Icc (1 : ℤ) (d : ℤ))).filter
      (fun f =>
        let a := f.1
        let b := f.2.1
        let c := f.2.2
        (-a < b ∧ b ≤ a ∧ a ≤ c ∧ (a = c → 0 ≤ b) ∧
        4*a*c - b^2 = (d : ℤ) ∧
        Nat.gcd a.natAbs (Nat.gcd b.natAbs c.natAbs) = 1))

-- Columns of an oriented integral basis of the source, expressed in the
-- target coordinates. No equivalence class or chosen canonical quotient.
def Pullback (a b c A B C : ℤ) : Prop :=
  ∃ x y z w : ℤ, x*w-y*z=1 ∧
    ∀ u v : ℤ, Q a b c u v=Q A B C (x*u+z*v) (y*u+w*v)

theorem pullback_trans {a b c A B C α β γ : ℤ}
    (h1:Pullback a b c A B C) (h2:Pullback A B C α β γ) : Pullback a b c α β γ := by
  obtain ⟨x,y,z,w,hdet,heval⟩:=h1
  obtain ⟨r,s,t,u,hdet',heval'⟩:=h2
  refine ⟨r*x+t*y,s*x+u*y,r*z+t*w,s*z+u*w,?_,?_⟩
  · calc
      _ = (r*u-s*t)*(x*w-y*z) := by ring
      _ = 1 := by rw [hdet,hdet']; norm_num
  · intro j k
    calc
      _ = Q A B C (x*j+z*k) (y*j+w*k) := heval j k
      _ = Q α β γ (r*(x*j+z*k)+t*(y*j+w*k)) (s*(x*j+z*k)+u*(y*j+w*k)) := heval' _ _
      _ = _ := by congr 1 <;> ring

theorem shear (a b c t:ℤ) : Pullback a b c a (b+2*a*t) (a*t^2+b*t+c) := by
  refine ⟨1,0,-t,1,by norm_num,?_⟩
  intro x y; unfold Q; ring

theorem swap (a b c:ℤ) : Pullback a b c c (-b) a := by
  refine ⟨0,-1,1,0,by norm_num,?_⟩
  intro x y; unfold Q; ring

theorem centered (a b:ℤ) (ha:0<a) :
    -a < b+2*a*((a-b)/(2*a)) ∧ b+2*a*((a-b)/(2*a)) ≤ a := by
  let r := (a-b)%(2*a)
  have hr0:0≤r:=Int.emod_nonneg _ (by omega)
  have hr1:r<2*a:=Int.emod_lt_of_pos _ (by omega)
  have hd:(2*a)*((a-b)/(2*a))+r=a-b:=Int.mul_ediv_add_emod _ _
  constructor <;> nlinarith only [hr0,hr1,hd]

-- FR1: Euclidean descent on the leading coefficient. Swaps in the recursive
-- branch strictly decrease a; the equal-leading-coefficient sign fix ends.
private theorem reduce_aux (N:ℕ) :
    ∀ a b c:ℤ, a.toNat=N → 0<a → 0<D a b c →
      ∃ A B C:ℤ, Canonical A B C ∧ D A B C=D a b c ∧ Pullback a b c A B C := by
  induction N using Nat.strong_induction_on with
  | h N ih =>
    intro a b c haN ha hd
    let t := (a-b)/(2*a)
    let b' := b+2*a*t
    let c' := a*t^2+b*t+c
    have hb : -a<b' ∧ b'≤a := centered a b ha
    have hD : D a b' c'=D a b c := by unfold D; dsimp [b',c']; ring
    have hc:0<c' := by
      by_contra! h
      have hm:=mul_nonpos_of_nonneg_of_nonpos ha.le h
      unfold D at hD hd
      nlinarith [hm,sq_nonneg b']
    have hp : Pullback a b c a b' c' := shear a b c t
    have hswap : D c' (-b') a = D a b c := by
      rw [← hD]; unfold D; ring
    by_cases hlt:c'<a
    · have hN:c'.toNat<N := by omega
      obtain ⟨A,B,C,hcan,hD',hpb⟩:=ih c'.toNat hN c' (-b') a rfl hc (by rw [hswap]; exact hd)
      exact ⟨A,B,C,hcan,hD'.trans hswap,pullback_trans (pullback_trans hp (swap a b' c')) hpb⟩
    · have hle:a≤c':=le_of_not_gt hlt
      by_cases hflip:a=c' ∧ b'<0
      · have hcan:Canonical c' (-b') a := by
          unfold Canonical; refine ⟨hc,?_,?_,?_,?_⟩ <;> omega
        exact ⟨c',-b',a,hcan,hswap,pullback_trans hp (swap a b' c')⟩
      · have hcan:Canonical a b' c' := ⟨ha,hb.1,hb.2,hle,by omega⟩
        exact ⟨a,b',c',hcan,hD,hp⟩

theorem reduce_form (a b c:ℤ) (ha:0<a) (hd:0<D a b c) :
    ∃ A B C:ℤ, Canonical A B C ∧ D A B C=D a b c ∧ Pullback a b c A B C :=
  reduce_aux a.toNat a b c rfl ha hd

-- FR2: membership of the concrete finite set, including primitive guard.
theorem canonical_bounds {a b c d:ℤ} (hcan:Canonical a b c) (hD:D a b c=d) :
    1≤a ∧ a≤d ∧ -d≤b ∧ b≤d ∧ 1≤c ∧ c≤d := by
  obtain ⟨ha,hb0,hb1,hac,_⟩:=hcan
  have hA:1≤a:=by omega
  have hC:1≤c:=by omega
  have hb2:b^2≤a^2:=by
    nlinarith [mul_nonneg (by omega : 0≤a-b) (by omega : 0≤a+b)]
  have ha2:a^2≤a*c:=by nlinarith [mul_nonneg ha.le (sub_nonneg.mpr hac)]
  have h3:3*a*c≤d:=by unfold D at hD; nlinarith [hb2,ha2]
  have hpa:a≤a*c:=by nlinarith [mul_nonneg ha.le (show 0≤c-1 by omega)]
  have hpc:c≤a*c:=by nlinarith [mul_nonneg (show 0≤a-1 by omega) (show 0≤c by omega)]
  refine ⟨hA,?_,?_,?_,hC,?_⟩ <;> linarith

theorem primitive_of_squarefree {d:ℕ} (hsf:Squarefree d) {a b c:ℤ}
    (hD:D a b c=(d:ℤ)) : Nat.gcd a.natAbs (Nat.gcd b.natAbs c.natAbs)=1 := by
  by_contra h
  obtain ⟨p,hp,hpG⟩:=Nat.exists_prime_and_dvd h
  have hpa:p∣a.natAbs:=dvd_trans hpG (Nat.gcd_dvd_left _ _)
  have hpbc:p∣Nat.gcd b.natAbs c.natAbs:=dvd_trans hpG (Nat.gcd_dvd_right _ _)
  have hpb:p∣b.natAbs:=dvd_trans hpbc (Nat.gcd_dvd_left _ _)
  have hpc:p∣c.natAbs:=dvd_trans hpbc (Nat.gcd_dvd_right _ _)
  have hpaZ:(p:ℤ)∣a:=Int.dvd_natAbs.mp (Int.natCast_dvd_natCast.mpr hpa)
  have hpbZ:(p:ℤ)∣b:=Int.dvd_natAbs.mp (Int.natCast_dvd_natCast.mpr hpb)
  have hpcZ:(p:ℤ)∣c:=Int.dvd_natAbs.mp (Int.natCast_dvd_natCast.mpr hpc)
  obtain ⟨x,hx⟩:=hpaZ
  obtain ⟨y,hy⟩:=hpbZ
  obtain ⟨z,hz⟩:=hpcZ
  have hh:((p:ℤ)*(p:ℤ))∣(d:ℤ):=⟨4*x*z-y^2,by rw [← hD,hx,hy,hz]; unfold D; ring⟩
  have hhN:p*p∣d:=by exact_mod_cast hh
  exact hp.ne_one (Nat.isUnit_iff.mp (hsf p hhN))

theorem canonical_mem {d:ℕ} (hsf:Squarefree d) {a b c:ℤ}
    (hcan:Canonical a b c) (hD:D a b c=(d:ℤ)) : (a,b,c)∈reducedForms d := by
  obtain ⟨ha0,ha1,hb0,hb1,hc0,hc1⟩:=canonical_bounds hcan hD
  obtain ⟨_,hba,hbb,hac,hsign⟩:=hcan
  unfold reducedForms
  refine Finset.mem_filter.mpr ⟨?_,?_⟩
  · exact Finset.mem_product.mpr ⟨Finset.mem_Icc.mpr ⟨ha0,ha1⟩,
      Finset.mem_product.mpr ⟨Finset.mem_Icc.mpr ⟨hb0,hb1⟩,Finset.mem_Icc.mpr ⟨hc0,hc1⟩⟩⟩
  · exact ⟨hba,hbb,hac,hsign,hD,primitive_of_squarefree hsf hD⟩

-- FR3: from a primitive polynomial-root form to the actual finite set and
-- oriented basis; no uniqueness claim is made or needed.
theorem root_form_lift (d:ℕ) (hd:0<d) (hsf:Squarefree d) (m b c:ℤ)
    (hm:0<m) (hD:D m b c=(d:ℤ)) :
    ∃ A B C x y z w:ℤ, (A,B,C)∈reducedForms d ∧ x*w-y*z=1 ∧
      Q A B C x y=m ∧ polar A B C x y z w=b ∧ Q A B C z w=c := by
  have hdz:(0:ℤ)<d:=by exact_mod_cast hd
  obtain ⟨A,B,C,hcan,hD',hpb⟩:=reduce_form m b c hm (by rw [hD]; exact hdz)
  obtain ⟨x,y,z,w,hdet,hfun⟩:=hpb
  have hv:Q A B C x y=m:=by simpa [Q] using (hfun 1 0).symm
  have hw:Q A B C z w=c:=by simpa [Q] using (hfun 0 1).symm
  have hsum:=hfun 1 1
  have hp:polar A B C x y z w=b:=by
    simp only [Q,mul_one,one_pow] at hsum hv hw
    unfold polar
    linear_combination -hv-hw-hsum
  exact ⟨A,B,C,x,y,z,w,canonical_mem hsf hcan (hD'.trans hD),hdet,hv,hp,hw⟩

-- FR4: all oriented completions of a fixed primitive vector differ by
-- adding a multiple of that vector. The resulting root is independent of
-- the reduction choices, even if the form has extra automorphisms.
theorem completion_shift {a b c x y z w z' w':ℤ}
    (hdet:x*w-y*z=1) (hdet':x*w'-y*z'=1) :
    ∃ k:ℤ, z'=z+k*x ∧ w'=w+k*y ∧
      polar a b c x y z' w' = polar a b c x y z w+2*Q a b c x y*k := by
  let k:=w*z'-z*w'
  have hz:z'=z+k*x := by
    calc
      z'=(x*w-y*z)*z' := by rw [hdet,one_mul]
      _=z*(x*w'-y*z')+k*x := by dsimp [k]; ring
      _=z+k*x := by rw [hdet',mul_one]
  have hw:w'=w+k*y := by
    calc
      w'=(x*w-y*z)*w' := by rw [hdet,one_mul]
      _=w*(x*w'-y*z')+k*y := by dsimp [k]; ring
      _=w+k*y := by rw [hdet',mul_one]
  refine ⟨k,hz,hw,?_⟩
  rw [hz,hw]; unfold polar Q; ring

theorem root_unique {m r s k:ℤ} (hm:0<m) (hr:0≤r) (hr':r<m)
    (hs:0≤s) (hs':s<m) (he:2*s+1=2*r+1+2*m*k) : s=r := by
  have hmk:s-r=m*k:=by linarith only [he]
  by_cases hk:k=0
  · rw [hk,mul_zero] at hmk; omega
  · rcases lt_or_gt_of_ne hk with hneg|hpos
    · have hle:k≤ -1:=by omega
      have hbound:=mul_le_mul_of_nonneg_left hle hm.le
      nlinarith [hbound,hmk]
    · have hge:1≤k:=by omega
      have hbound:=mul_le_mul_of_nonneg_left hge hm.le
      nlinarith [hbound,hmk]

end A343099FormReduction

namespace A343099FormReduction

-- H1-SF local algebra: the modular-root pair injection only needs the
-- following integral collision lemma (the coprime-ratio step is separate).
theorem repeated_collision {n a b c e:ℤ} (hn:0<n)
    (ha:0<a) (hb:0<b) (hc:0<c) (he:0<e)
    (h1:2*a^2+b^2=n) (h2:2*c^2+e^2=n)
    (hmod:n∣b*c-a*e ∨ n∣b*c+a*e) : b*c=a*e := by
  have hnorm:(b*e-2*a*c)^2+2*(b*c+a*e)^2=n^2:=by
    calc
      _=(2*a^2+b^2)*(2*c^2+e^2):=by ring
      _=_:=by rw [h1,h2]; ring
  have hsum:0<b*c+a*e:=by positivity
  have hlt:b*c+a*e<n:=by
    by_contra! h
    have hp:=mul_nonneg (sub_nonneg.mpr h) (show 0≤b*c+a*e+n by positivity)
    nlinarith [hp,sq_nonneg (b*e-2*a*c),sq_pos_of_ne_zero hn.ne']
  have hdlo: -n<b*c-a*e:=by nlinarith [mul_pos hb hc,mul_pos ha he]
  have hdhi: b*c-a*e<n:=by nlinarith [mul_pos hb hc,mul_pos ha he]
  have div_small (x:ℤ) (hx0: -n<x) (hx1:x<n) (hx:n∣x) : x=0:=by
    obtain ⟨k,hk⟩:=hx
    by_cases h:k=0
    · simp [hk,h]
    · rcases lt_or_gt_of_ne h with hneg|hpos
      · have hk1:k≤ -1:=by omega
        have hbad:=mul_le_mul_of_nonneg_left hk1 hn.le
        nlinarith [hk,hbad]
      · have hk1:1≤k:=by omega
        have hbad:=mul_le_mul_of_nonneg_left hk1 hn.le
        nlinarith [hk,hbad]
  rcases hmod with h|h
  · have :=div_small _ hdlo hdhi h
    omega
  · have h0:=div_small (b*c+a*e) (by linarith) hlt h
    linarith

-- Boundary form construction, given the exact integral quotient witnesses.
-- Derive the two divisibilities from uv ≡3 (mod 4) at the factor-pair caller.
def boundary (u v:ℤ) : Form :=
  if 3*u≤v then (u,u,(u+v)/4) else ((u+v)/4,(v-u)/2,(u+v)/4)

theorem boundary_properties {d:ℕ} (hsf:Squarefree d) {u v:ℤ}
    (hu:0<u) (huv:u<v) (hprod:u*v=(d:ℤ))
    (h4:4*((u+v)/4)=u+v) (h2:2*((v-u)/2)=v-u) :
    let f:=boundary u v
    f∈reducedForms d ∧ (f.1=f.2.1 ∨ f.1=f.2.2) ∧
      ((f.1=f.2.1 ∧ u=f.1 ∧ v=4*f.2.2-f.1) ∨
        (f.2.1<f.1 ∧ u=2*f.1-f.2.1 ∧ v=2*f.1+f.2.1)) := by
  let t:ℤ:=(u+v)/4
  let k:ℤ:=(v-u)/2
  change 4*t=u+v at h4
  change 2*k=v-u at h2
  dsimp only
  unfold boundary
  split
  · rename_i hlarge
    have hcan:Canonical u u t:=⟨hu,by omega,le_rfl,by omega,by omega⟩
    have hD:D u u t=(d:ℤ):=by
      calc
        _=u*(4*t-u):=by unfold D; ring
        _=u*v:=by rw [h4]; ring
        _=_:=hprod
    exact ⟨canonical_mem hsf hcan hD,Or.inl rfl,Or.inl ⟨rfl,rfl,by change v = 4*t-u; omega⟩⟩
  · rename_i hsmall
    have ht:0<t:=by omega
    have hk:0<k:=by omega
    have hkt:k<t:=by omega
    have hcan:Canonical t k t:=⟨ht,by omega,hkt.le,le_rfl,by omega⟩
    have hD:D t k t=(d:ℤ):=by
      have hx:2*t-k=u:=by omega
      have hy:2*t+k=v:=by omega
      calc
        _=(2*t-k)*(2*t+k):=by unfold D; ring
        _=u*v:=by rw [hx,hy]
        _=_:=hprod
    exact ⟨canonical_mem hsf hcan hD,Or.inr rfl,Or.inr ⟨hkt,by change u = 2*t-k; omega,by change v = 2*t+k; omega⟩⟩

-- A strict interior form contributes one additional reduced form outside
-- the boundary injection. Divisibility is supplied by the actual split root.
theorem interior_form {d:ℕ} (hsf:Squarefree d) {q b c:ℤ}
    (hq:0<q) (hb0:-q<b) (hb1:b<q)
    (hdisc:4*q*c-b^2=(d:ℤ)) (hlarge:4*q^2<(d:ℤ)) :
    (q,b,c)∈reducedForms d ∧ b<q ∧ q<c := by
  have hqc:q<c:=by
    by_contra! h
    have hm:=mul_le_mul_of_nonneg_left h hq.le
    nlinarith [hm,sq_nonneg b]
  have hcan:Canonical q b c:=⟨hq,hb0,hb1.le,hqc.le,by omega⟩
  exact ⟨canonical_mem hsf hcan hdisc,hb1,hqc⟩

end A343099FormReduction
