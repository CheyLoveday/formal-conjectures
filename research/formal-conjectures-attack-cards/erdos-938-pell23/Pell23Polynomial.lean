import Mathlib

/-!
# Exact controls for the Pell-23 polynomial candidate

This file records the coefficient identity over the integers, the finite
coefficient obstruction modulo 73, and the exact denominator obstruction on
the norm-two parameter orbit. The asymptotic reduction to the coefficient
equations and the rational lifting argument are separate mathematical inputs.

Research draft for Lean 4.33.1 and Mathlib
`0df444a360eaa60ab8c11dca51a86af692955474`. Native verification has not run.
-/

namespace Erdos938.Pell23

/-- Real part of the normalized twenty-third power on the norm-two conic. -/
def x23 (t : ℤ) : ℤ :=
  2048*t^23 - 23552*t^21 + 117760*t^19 - 335616*t^17 + 600576*t^15 -
    700672*t^13 + 535808*t^11 - 263120*t^9 + 78936*t^7 - 13156*t^5 + 1012*t^3 - 23*t

/-- The numerator of the positive-leading polynomial multiplier, with denominator 128. -/
def a128 (t : ℤ) : ℤ :=
  262144*t^20 - 2621440*t^18 + 11042816*t^16 - 25427968*t^14 + 34748416*t^12 -
    28659712*t^10 + 13922560*t^8 - 3736576*t^6 + 488024*t^4 - 23728*t^2 + 151

/-- Cleared gap below the upper square. Its degree is 22 and its leading coefficient is 15826944. -/
def gap16384 (t : ℤ) : ℤ :=
  15826944*t^22 - 174096384*t^20 + 824885248*t^18 - 2201075712*t^16 + 3630035904*t^14 -
    3822299712*t^12 + 2564565872*t^10 - 1062482608*t^8 + 253941919*t^6 -
    30740765*t^4 + 1432877*t^2 + 22801

theorem candidate_gap (t : ℤ) :
    16384*x23 t^2 - a128 t^2 * (t^2 - 1)^3 = gap16384 t := by
  unfold x23 a128 gap16384
  ring

def oddTrace (t : ℤ) : ℕ → ℤ × ℤ
  | 0 => (t, t)
  | j + 1 =>
    let p := oddTrace t j
    (2 * (t^2 - 1) * p.1 - p.2, p.1)

theorem oddTrace_eleven (t : ℤ) : (oddTrace t 11).1 = x23 t := by
  norm_num [oddTrace, x23] <;> ring

/-- The two coordinates of `(5+√23)(24+5√23)^j`. -/
def parameterOrbit : ℕ → ℤ × ℤ
  | 0 => (5, 1)
  | j + 1 =>
    let p := parameterOrbit j
    (24*p.1 + 115*p.2, 5*p.1 + 24*p.2)

theorem parameter_norm (j : ℕ) :
    (parameterOrbit j).1^2 - 23*(parameterOrbit j).2^2 = 2 := by
  induction j with
  | zero => norm_num [parameterOrbit]
  | succ j ih =>
    change (24*(parameterOrbit j).1 + 115*(parameterOrbit j).2)^2 -
      23*(5*(parameterOrbit j).1 + 24*(parameterOrbit j).2)^2 = 2
    nlinarith only [ih]

def parameterResidues (t s : ℤ) : Prop :=
  (t % 8 = 5 ∧ s % 8 = 1) ∨ (t % 8 = 3 ∧ s % 8 = 1) ∨
  (t % 8 = 3 ∧ s % 8 = 7) ∨ (t % 8 = 5 ∧ s % 8 = 7)

theorem orbit_residues (j : ℕ) :
    parameterResidues (parameterOrbit j).1 (parameterOrbit j).2 := by
  induction j with
  | zero => norm_num [parameterOrbit, parameterResidues]
  | succ j ih =>
    change parameterResidues (24*(parameterOrbit j).1 + 115*(parameterOrbit j).2)
      (5*(parameterOrbit j).1 + 24*(parameterOrbit j).2)
    unfold parameterResidues at ih ⊢
    rcases ih with ⟨ht, hs⟩ | ⟨ht, hs⟩ | ⟨ht, hs⟩ | ⟨ht, hs⟩ <;> omega

theorem kernel_factorization {t : ℤ} (ht : t % 8 = 3 ∨ t % 8 = 5) :
    ∃ c : ℤ, t^2 - 1 = 8*c ∧ c % 2 = 1 := by
  let k := t / 8
  rcases ht with ht | ht
  · have he : t = 8*k + 3 := by dsimp [k]; omega
    refine ⟨8*k^2 + 6*k + 1, ?_, by omega⟩
    rw [he]
    ring
  · have he : t = 8*k + 5 := by dsimp [k]; omega
    refine ⟨8*k^2 + 10*k + 3, ?_, by omega⟩
    rw [he]
    ring

theorem a128_parity (t : ℤ) : a128 t % 2 = 1 := by
  unfold a128
  omega

/-- The rational candidate written before reduction to lowest terms. -/
def rationalCandidate (t : ℤ) : ℚ := ((a128 t : ℚ) / 128)^2 * ((t : ℚ)^2 - 1)^3

/-- On every orbit point the candidate is an odd integer divided by 32. -/
theorem candidate_odd_over_32 (j : ℕ) :
    ∃ m : ℤ, m % 2 = 1 ∧ rationalCandidate (parameterOrbit j).1 = (m : ℚ) / 32 := by
  let t := (parameterOrbit j).1
  have hres : parameterResidues t (parameterOrbit j).2 := orbit_residues j
  have ht : t % 8 = 3 ∨ t % 8 = 5 := by
    unfold parameterResidues at hres
    rcases hres with ⟨ht, _⟩ | ⟨ht, _⟩ | ⟨ht, _⟩ | ⟨ht, _⟩ <;> omega
  obtain ⟨c, hfact, hc⟩ := kernel_factorization ht
  change ∃ m : ℤ, m % 2 = 1 ∧ rationalCandidate t = (m : ℚ) / 32
  refine ⟨a128 t^2 * c^3, ?_, ?_⟩
  · let r := a128 t / 2
    let s := c / 2
    have hr : a128 t = 2*r + 1 := by
      dsimp [r]
      have := a128_parity t
      omega
    have hs : c = 2*s + 1 := by dsimp [s]; omega
    have hodd : a128 t^2*c^3 =
        2 * (2*r^2 + 2*r + (2*r+1)^2 * (4*s^3 + 6*s^2 + 3*s)) + 1 := by
      rw [hr, hs]
      ring
    omega
  · have hfactQ : (t : ℚ)^2 - 1 = 8*(c : ℚ) := by exact_mod_cast hfact
    unfold rationalCandidate
    rw [hfactQ]
    push_cast
    ring

theorem candidate_ne_integer (j : ℕ) (z : ℤ) :
    rationalCandidate (parameterOrbit j).1 ≠ (z : ℚ) := by
  obtain ⟨m, hodd, hm⟩ := candidate_odd_over_32 j
  intro h
  have hq : (m : ℚ) = 32 * (z : ℚ) := by linarith only [h, hm]
  have hz : m = 32 * z := by exact_mod_cast hq
  omega

/-! Finite coefficient checks. Here (e=3) means exponent (-3/2), and
    (e=5) gives the differentiated coefficient rows. -/

def invTwice73 : List ℕ :=
  [0,37,55,61,64,22,67,47,32,69,11,10,70,59,60,56,16,58,71,25,42,40,5]

theorem invTwice73_check :
    ((List.range 22).all fun k =>
      let j := k + 1
      2*j*(invTwice73[j]?.getD 0) % 73 == 1) = true := by decide +kernel

def reverseX73 : List ℕ :=
  [4,0,27,0,11,0,38,0,5,0,55,0,61,0,45,0,23,0,57,0,63,0,50,0]

/-- Coefficients of `(1 + Bz + Cz²)^(-e/2)`, in reverse order through the given degree. -/
def reverseCoefficients73 (e b c n : ℕ) : List ℕ :=
  (List.range n).foldl (fun acc k =>
    let j := k + 1
    let v := ((2*k+e)*b*acc.headD 0 + (2*k+2*e-2)*c*acc.tail.headD 0) % 73
    (((73-v) * (invTwice73[j]?.getD 0)) % 73) :: acc) [1]

/-- The coefficient of a product with the reversed trace polynomial. -/
def dot73 (hs : List ℕ) : ℕ :=
  ((List.zip reverseX73 hs).foldl (fun acc ab => acc + ab.1 * ab.2) 0) % 73

def equations73 (b c : ℕ) : ℕ × ℕ :=
  let hs := reverseCoefficients73 3 b c 22
  (dot73 hs.tail, dot73 hs)

def survivingPairs73 : List ℕ :=
  (List.range (73*73)).filter fun i => equations73 (i / 73) (i % 73) == (0, 0)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
/-- Encoding a pair as `73*B + C`, the sole residue solution is `(0,72)`. -/
theorem sole_residue_pair : survivingPairs73 = [72] := by decide +kernel

/-- The row-major derivative entries of the two equations at the sole residue solution. -/
def jacobian73 : List ℕ :=
  let hs := reverseCoefficients73 5 0 72 21
  [(35 * dot73 hs.tail) % 73, (35 * dot73 hs.tail.tail) % 73,
   (35 * dot73 hs) % 73, (35 * dot73 hs.tail) % 73]

theorem jacobian73_check : jacobian73 = [50,0,0,50] := by decide +kernel

end Erdos938.Pell23
