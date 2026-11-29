import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Int.Interval
import Mathlib.Data.Nat.Squarefree
import Mathlib.Data.Finset.Prod
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.FinCases

/-! A343099.DENSITY.v2: elementary upper count, no pi or ellipse-area limit.
The finite root-count injection and prime-power divisor-sum identity remain
explicit application obligations; the new bound only needs their inequality.
Source-only candidate, UNCOMPILED.
-/
namespace A343099FiniteDensity
open scoped BigOperators

-- FD1: finite integer interval count. The endpoints need not be integers.
theorem card_int_interval (s:Finset ℤ) (L U:ℝ) (hLU:L≤U)
    (h:∀ z∈s,L≤(z:ℝ) ∧ (z:ℝ)≤U) : (s.card:ℝ)≤U-L+1 := by
  by_cases hn:s.Nonempty
  · let lo:=s.min' hn
    let hi:=s.max' hn
    have hl:lo∈s:=Finset.min'_mem _ _
    have hh:hi∈s:=Finset.max'_mem _ _
    have hsub:s⊆Finset.Icc lo hi := by
      intro z hz
      exact Finset.mem_Icc.mpr ⟨Finset.min'_le _ _ hz, Finset.le_max' _ _ hz⟩
    have he:lo≤hi+1:=by
      have := Finset.min'_le s hi hh
      omega
    have hc:((Finset.Icc lo hi).card:ℤ)=hi+1-lo:=Int.card_Icc_of_le lo hi he
    have hcR:((Finset.Icc lo hi).card:ℝ)=(hi:ℝ)+1-(lo:ℝ):=by exact_mod_cast hc
    have hcard:(s.card:ℝ)≤((Finset.Icc lo hi).card:ℝ):=by exact_mod_cast Finset.card_le_card hsub
    linarith [(h lo hl).1,(h hi hh).2]
  · have he:s=∅:=Finset.not_nonempty_iff_eq_empty.mp hn
    simp [he]
    linarith

-- FD2: per-horizontal-fibre interval bound, with centre depending on y.
-- A finite cover suffices; no disjointness or area/limit theorem is used.
theorem strip_count (s:Finset (ℤ×ℤ)) (L U R:ℝ) (centre:ℤ→ℝ)
    (hLU:L≤U) (hR:0≤R)
    (h:∀ v∈s,L≤(v.2:ℝ) ∧ (v.2:ℝ)≤U ∧ |(v.1:ℝ)-centre v.2|≤R) :
    (s.card:ℝ)≤(U-L+1)*(2*R+1) := by
  classical
  let ys:=s.image Prod.snd
  have hy:(ys.card:ℝ)≤U-L+1 := by
    apply card_int_interval ys L U hLU
    intro j hj
    obtain ⟨v,hv,rfl⟩:=Finset.mem_image.mp hj
    exact ⟨(h v hv).1,(h v hv).2.1⟩
  have hf (j:ℤ) : ((s.filter (fun v=>v.2=j)).card:ℝ)≤2*R+1 := by
    let fibre:=s.filter (fun v=>v.2=j)
    let xs:=fibre.image Prod.fst
    have hinj:Set.InjOn Prod.fst (fibre:Set (ℤ×ℤ)):=by
      intro v hv w hw he
      have hvj: v.2=j := (Finset.mem_filter.mp (show v∈fibre from hv)).2
      have hwj: w.2=j := (Finset.mem_filter.mp (show w∈fibre from hw)).2
      exact Prod.ext he (hvj.trans hwj.symm)
    have hcard:xs.card=fibre.card:=Finset.card_image_of_injOn hinj
    have hb:(xs.card:ℝ)≤(centre j+R)-(centre j-R)+1 := by
      apply card_int_interval xs _ _ (by linarith)
      intro x hx
      obtain ⟨v,hv,rfl⟩:=Finset.mem_image.mp hx
      obtain ⟨hvs,hvj⟩:=Finset.mem_filter.mp (show v∈fibre from hv)
      have ha: |(v.1:ℝ)-centre j|≤R:=by simpa only [hvj] using (h v hvs).2.2
      obtain ⟨h1,h2⟩:=abs_le.mp ha
      constructor <;> linarith
    rw [hcard] at hb
    convert hb using 1
    ring
  have he:s.card=∑ j∈ys,(s.filter (fun v=>v.2=j)).card :=
    Finset.card_eq_sum_card_fiberwise (by
      intro v hv; exact Finset.mem_image.mpr ⟨v,hv,rfl⟩)
  calc
    (s.card:ℝ) = ∑ j∈ys, ((s.filter (fun v=>v.2=j)).card:ℝ) := by exact_mod_cast he
    _ ≤ ∑ j∈ys, (2*R+1) := Finset.sum_le_sum (fun j _=>hf j)
    _ = (ys.card:ℝ)*(2*R+1) := by rw [Finset.sum_const, nsmul_eq_mul]
    _ ≤ (U-L+1)*(2*R+1) := mul_le_mul_of_nonneg_right hy (by linarith)

-- FD3: a normalized strip-width certificate, exact rational constants.
-- The ellipse identity supplies u²+v²≤1 and the height coordinate v≥j/4.
noncomputable def width (j:Fin 4) : ℝ := if j.val≤1 then 1 else if j.val=2 then 7/8 else 2/3

theorem width_nonneg (j:Fin 4):0≤width j:=by
  unfold width
  split_ifs <;> norm_num

theorem width_sq (j:Fin 4) (u v:ℝ) (_hv:0≤v)
    (hj:(j.val:ℝ)/4≤v) (hell:u^2+v^2≤1) : |u|≤width j := by
  have hh : (j.val:ℝ)/4 ≥ 0 := by positivity
  have hv2 : ((j.val:ℝ)/4)^2≤v^2:=pow_le_pow_left₀ hh hj 2
  have habs : |u|^2=u^2 := sq_abs u
  have hc : u^2≤(width j)^2 := calc
    _ ≤ 1 - ((j.val : ℝ) / 4)^2 := by linarith only [hell, hv2]
    _ ≤ _ := by fin_cases j <;> norm_num [width]
  apply le_of_pow_le_pow_left₀ (by decide : (2:ℕ)≠0) (width_nonneg j)
  rwa [habs]

-- FD4: the upper count on a normalized ellipse with integer coordinates.
-- Y is the vertical semiaxis, X the horizontal semiaxis after a shear.
-- There are 8 closed strips; overlap on boundaries is harmless for an upper bound.
private noncomputable def piece (s:Finset (ℤ×ℤ)) (Y:ℝ) (j:Fin 4) (neg:Bool) : Finset (ℤ×ℤ) := by
  classical
  exact s.filter (fun v=>
    if neg then -(j.val+1:ℝ)*Y/4≤(v.2:ℝ) ∧ (v.2:ℝ)≤-(j.val:ℝ)*Y/4
    else (j.val:ℝ)*Y/4≤(v.2:ℝ) ∧ (v.2:ℝ)≤(j.val+1:ℝ)*Y/4)

theorem ellipse_count (s:Finset (ℤ×ℤ)) (X Y:ℝ) (centre:ℤ→ℝ)
    (hX:0<X) (hY:0<Y)
    (hell:∀ v∈s, (((v.1:ℝ)-centre v.2)/X)^2+((v.2:ℝ)/Y)^2≤1) :
    (s.card:ℝ)≤(Y/2+2)*(2*X*(85/24)+4) := by
  classical
  have hB (v:ℤ×ℤ) (hv:v∈s): |(v.2:ℝ)|≤Y := by
    have hE:=hell v hv
    have hv2:((v.2:ℝ)/Y)^2≤1:=by nlinarith [sq_nonneg (((v.1:ℝ)-centre v.2)/X)]
    have hh: |(v.2:ℝ)/Y|≤1 := by
      apply le_of_pow_le_pow_left₀ (by decide : (2:ℕ)≠0) (by norm_num : (0:ℝ)≤1)
      simpa only [sq_abs,one_pow] using hv2
    rw [abs_div,abs_of_pos hY] at hh
    simpa only [one_mul] using (div_le_iff₀ hY).mp hh
  have hcov:s⊆(Finset.univ:Finset (Fin 4×Bool)).biUnion (fun j=>piece s Y j.1 j.2) := by
    intro v hv
    have hbound:=hB v hv
    have hn0:0≤|(v.2:ℝ)|:=abs_nonneg _
    have hcases: ∃ j:Fin 4, (j.val:ℝ)*Y/4≤|(v.2:ℝ)| ∧ |(v.2:ℝ)|≤(j.val+1:ℝ)*Y/4 := by
      by_cases h0: |(v.2:ℝ)|≤Y/4
      · exact ⟨0,by simp,by simpa using h0⟩
      by_cases h1: |(v.2:ℝ)|≤Y/2
      · exact ⟨1,by norm_num; linarith,by norm_num; linarith⟩
      by_cases h2: |(v.2:ℝ)|≤3*Y/4
      · exact ⟨2,by norm_num; linarith,by norm_num; linarith⟩
      exact ⟨3,by norm_num; linarith,by norm_num; linarith⟩
    obtain ⟨j,hj,hj'⟩:=hcases
    apply Finset.mem_biUnion.mpr
    by_cases hsign:0≤(v.2:ℝ)
    · refine ⟨(j,false),Finset.mem_univ _,?_⟩
      simpa [piece,hv,abs_of_nonneg hsign] using And.intro hj hj'
    · refine ⟨(j,true),Finset.mem_univ _,?_⟩
      have hh: (v.2:ℝ)<0:=lt_of_not_ge hsign
      have h1:-(j.val+1:ℝ)*Y/4≤(v.2:ℝ):=by rw [abs_of_neg hh] at hj'; linarith
      have h2:(v.2:ℝ)≤-(j.val:ℝ)*Y/4:=by rw [abs_of_neg hh] at hj; linarith
      simpa [piece,hv] using And.intro h1 h2
  have hp (j:Fin 4) (neg:Bool) : ((piece s Y j neg).card:ℝ)≤(Y/4+1)*(2*(X*width j)+1) := by
    let L:ℝ:=if neg then -(j.val+1:ℝ)*Y/4 else (j.val:ℝ)*Y/4
    let U:ℝ:=if neg then -(j.val:ℝ)*Y/4 else (j.val+1:ℝ)*Y/4
    have hlength:U-L=Y/4:=by cases neg <;> simp [U,L] <;> ring
    have hLU:L≤U:=by linarith
    have hR:0≤X*width j:=mul_nonneg hX.le (width_nonneg j)
    have hb:=strip_count (piece s Y j neg) L U (X*width j) centre hLU hR (by
      intro v hv
      have hs:v∈s:=by exact (Finset.mem_filter.mp hv).1
      have hI:L≤(v.2:ℝ) ∧ (v.2:ℝ)≤U:=by
        cases neg <;> simpa [piece,L,U] using (Finset.mem_filter.mp hv).2
      have hlo:(j.val:ℝ)/4≤|(v.2:ℝ)|/Y := by
        apply (le_div_iff₀ hY).mpr
        cases neg
        · have e:=le_abs_self (v.2:ℝ)
          simp [L,U] at hI
          linarith
        · have e:=neg_le_abs (v.2:ℝ)
          simp [L,U] at hI
          linarith
      have hE:(((v.1:ℝ)-centre v.2)/X)^2+(|(v.2:ℝ)|/Y)^2≤1 := by
        have hsq: (|(v.2:ℝ)|/Y)^2=((v.2:ℝ)/Y)^2:=by rw [div_pow,div_pow,sq_abs]
        rw [hsq]
        exact hell v hs
      have hw:=width_sq j (((v.1:ℝ)-centre v.2)/X) (|(v.2:ℝ)|/Y) (by positivity) hlo hE
      rw [abs_div,abs_of_pos hX] at hw
      have hfinal:= (div_le_iff₀ hX).mp hw
      exact ⟨hI.1,hI.2,by simpa [mul_comm] using hfinal⟩)
    simpa [hlength] using hb
  have hc:s.card≤∑ j∈(Finset.univ:Finset (Fin 4×Bool)),(piece s Y j.1 j.2).card :=
    (Finset.card_le_card hcov).trans Finset.card_biUnion_le
  calc
    (s.card:ℝ) ≤ ∑ j∈(Finset.univ:Finset (Fin 4×Bool)),((piece s Y j.1 j.2).card:ℝ) := by exact_mod_cast hc
    _ ≤ ∑ j∈(Finset.univ:Finset (Fin 4×Bool)),(Y/4+1)*(2*(X*width j.1)+1) :=
      Finset.sum_le_sum (fun j _=>hp j.1 j.2)
    _ = (Y/2+2)*(2*X*(85/24)+4) := by
      rw [Fintype.sum_prod_type]
      norm_num [Fin.sum_univ_succ,width]
      ring

-- FD5: the finite analytic bound can use a fixed X=d^4. The only counted
-- input is an upper bound for 2A(X) and the existing hyperbola error at X.
-- No ideal class number, pi, ellipse area or asymptotic equality is used.
theorem finite_density_bound (D H A ell r:ℝ) (hd:100000000≤D) (hh:1≤H)
    (hr:0<r) (hrs:r^2=D)
    (hcount:2*A≤H*((85/12)*D^4/r+19*D^2+8))
    (herr:D^4*ell≤A+2*D^2*r+D/2) : ell*r≤(18/5)*H := by
  have hD:0<D:=by linarith
  have hD1:1≤D:=by linarith
  have hrD:r≤D:=by
    by_cases hr1:r≤1
    · linarith
    · have hp:=mul_nonneg hr.le (show 0≤r-1 by linarith)
      nlinarith [hrs]
  have hc:=mul_le_mul_of_nonneg_right hcount hr.le
  have hcR:2*A*r≤H*((85/12)*D^4+(19*D^2+8)*r):=by
    calc
      _ ≤ H*((85/12)*D^4/r+19*D^2+8)*r := hc
      _ = _ := by
        field_simp [hr.ne']
        ring
  have he:=mul_le_mul_of_nonneg_right herr hr.le
  have h0:2*D^4*(ell*r)≤H*((85/12)*D^4+(19*D^2+8)*r)+4*D^2*D+D*r := by
    nlinarith only [hcR,he,congrArg (fun t:ℝ=>4*D^2*t) hrs]
  have hD2:D≤D^2:=by nlinarith [mul_nonneg hD.le (show 0≤D-1 by linarith)]
  have hD23:D^2≤D^3:=by nlinarith [mul_nonneg (sq_nonneg D) (show 0≤D-1 by linarith)]
  have hD3:D≤D^3:=hD2.trans hD23
  have hs1:(19*D^2+8)*r≤27*D^3 := by
    calc
      _≤(19*D^2+8)*D:=mul_le_mul_of_nonneg_left hrD (by positivity)
      _=19*D^3+8*D:=by ring
      _≤27*D^3:=by linarith
  have hs2:4*D^2*D≤4*H*D^3:=by
    calc
      _=4*D^3:=by ring
      _≤H*(4*D^3):=by simpa only [one_mul] using mul_le_mul_of_nonneg_right hh (show 0≤4*D^3 by positivity)
      _=_:=by ring
  have hs3:D*r≤H*D^3:=by
    calc
      _≤D*D:=mul_le_mul_of_nonneg_left hrD hD.le
      _≤D^3:=by
        have e:=mul_le_mul_of_nonneg_left hD1 (show 0≤D^2 by positivity)
        nlinarith [e]
      _≤H*D^3:=by simpa only [one_mul] using mul_le_mul_of_nonneg_right hh (show 0≤D^3 by positivity)
  have hs1' := mul_le_mul_of_nonneg_left hs1 (show 0≤H by linarith)
  have htotal:2*D^4*(ell*r)≤H*((85/12)*D^4+32*D^3):=by nlinarith only [h0,hs1',hs2,hs3]
  have hsmall:32≤(7/60:ℝ)*D:=by linarith
  have hpay:=mul_le_mul_of_nonneg_right hsmall (show 0≤D^3 by positivity)
  have hpay':(85/12:ℝ)*D^4+32*D^3≤(36/5:ℝ)*D^4:=by nlinarith only [hpay]
  have hpay'' := mul_le_mul_of_nonneg_left hpay' (show 0≤H by linarith)
  have hf:2*D^4*(ell*r)≤2*D^4*((18/5)*H):=by nlinarith only [htotal,hpay'']
  exact le_of_mul_le_mul_left hf (by positivity)

-- FD4.2: actual binary-form sublevel set -> normalized strip cover.
-- Any finite set of points of Q<=T is bounded; no lattice enumeration or
-- geometric area theorem is imported.
theorem form_count (s:Finset (ℤ×ℤ)) (a b c D T:ℝ)
    (ha:1≤a) (haD:a≤D) (hT:0<T) (hD:4*a*c-b^2=D)
    (hs:∀ v∈s,a*(v.1:ℝ)^2+b*(v.1:ℝ)*(v.2:ℝ)+c*(v.2:ℝ)^2≤T) :
    (s.card:ℝ)≤(85/12)*T/Real.sqrt D+19*Real.sqrt T+8 := by
  have ha0:0<a:=by linarith
  have hD0:0<D:=by linarith
  let X:=Real.sqrt (T/a)
  let Y:=2*Real.sqrt (a*T/D)
  let r:=Real.sqrt D
  let S:=Real.sqrt T
  have hX:0<X:=Real.sqrt_pos.2 (by positivity)
  have hY:0<Y:=by dsimp [Y]; positivity
  have hr:0<r:=Real.sqrt_pos.2 hD0
  have hS:0<S:=Real.sqrt_pos.2 hT
  have hX2:X^2=T/a:=Real.sq_sqrt (by positivity)
  have hY2:Y^2=4*a*T/D:=by
    dsimp [Y]
    rw [mul_pow,Real.sq_sqrt (by positivity)]
    ring
  have hr2:r^2=D:=Real.sq_sqrt hD0.le
  have hS2:S^2=T:=Real.sq_sqrt hT.le
  have hprod2:(X*Y)^2=(2*T/r)^2:=by
    rw [mul_pow,hX2,hY2,div_pow,hr2]
    field_simp [ha0.ne',hD0.ne']
    ring
  have hprod:X*Y=2*T/r:=by
    have he:(X*Y-2*T/r)*(X*Y+2*T/r)=0:=by
      calc
        _=(X*Y)^2-(2*T/r)^2:=by ring
        _=0:=by rw [hprod2,sub_self]
    have hp:0<X*Y+2*T/r:=by positivity
    rcases mul_eq_zero.mp he with h|h
    · linarith
    · exact False.elim (hp.ne' h)
  have hXle:X≤S:=by
    apply le_of_pow_le_pow_left₀ (by decide : (2:ℕ)≠0) hS.le
    rw [hX2,hS2]
    apply (div_le_iff₀ ha0).2
    nlinarith [mul_nonneg hT.le (show 0≤a-1 by linarith)]
  have hYle:Y≤2*S:=by
    apply le_of_pow_le_pow_left₀ (by decide : (2:ℕ)≠0) (by positivity)
    rw [hY2,mul_pow,hS2]
    apply (div_le_iff₀ hD0).2
    nlinarith [mul_nonneg hT.le (sub_nonneg.mpr haD)]
  have hc:c=(D+b^2)/(4*a):=by
    apply (eq_div_iff (by positivity : 4*a≠0)).2
    nlinarith [hD]
  let centre:ℤ→ℝ:=fun y => -(b/(2*a))*(y:ℝ)
  have he:∀ v∈s, (((v.1:ℝ)-centre v.2)/X)^2+((v.2:ℝ)/Y)^2≤1:=by
    intro v hv
    have hQ:=hs v hv
    have hEq:(((v.1:ℝ)-centre v.2)/X)^2+((v.2:ℝ)/Y)^2 =
        (a*(v.1:ℝ)^2+b*(v.1:ℝ)*(v.2:ℝ)+c*(v.2:ℝ)^2)/T:=by
      rw [div_pow,div_pow,hX2,hY2,hc]
      dsimp [centre]
      field_simp [ha0.ne',hT.ne',hD0.ne']
      ring
    rw [hEq]
    exact (div_le_iff₀ hT).2 (by simpa using hQ)
  calc
    (s.card:ℝ)≤(Y/2+2)*(2*X*(85/24)+4):=ellipse_count s X Y centre hX hY he
    _=(85/24)*(X*Y)+2*Y+(85/6)*X+8:=by ring
    _=(85/12)*T/r+2*Y+(85/6)*X+8:=by rw [hprod]; ring
    _≤(85/12)*T/r+19*S+8:=by linarith [hXle,hYle,hS.le]
    _=_:=rfl

end A343099FiniteDensity
