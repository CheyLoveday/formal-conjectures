import A343099.Target
import Mathlib

/-!
# The finite complement for the single-circle cutoff

A possible bad core in the interval determines one residue of the 19-wheel
and one quotient below 443. Prime support and the absence of a small split
prime preserve that quotient's bit at every step. The kernel checks all
wheel branches and every residue mask used by the checker.

The wheel refinement follows the quotient and remainder decomposition in
A343099.CrtSieveSmallWheel. The periodic mask proof uses shifts and unions.
-/

namespace A343099.PrimeMass

namespace Finite

private abbrev lowerBound : ℕ := 10^8
private abbrev upperBound : ℕ := 2^34
private abbrev wheelModulus : ℕ := 38_798_760
private abbrev quotientWidth : ℕ := 443

private def GoodResidue (p a : ℕ) : Prop :=
  (a = 0 → p % 8 = 1 ∨ p % 8 = 3) ∧
    ∀ r : Fin p, 0 < r.val → (r.val ^ 2 + a) % p ≠ 0

private instance (p a : ℕ) : Decidable (GoodResidue p a) := by
  unfold GoodResidue
  infer_instance

private def CheckedPrime (p : ℕ) : Prop :=
  p.Prime ∧ p % 2 = 1 ∧ 4 * p^2 < lowerBound

private instance (p : ℕ) : Decidable (CheckedPrime p) := by
  unfold CheckedPrime
  infer_instance

private theorem goodResidue_of_obstructions {d p : ℕ} (lo : lowerBound ≤ d)
    (hs : PrimeSupport d) (hn : NoSmallSplit d) (hp : CheckedPrime p) :
    GoodResidue p (d % p) := by
  obtain ⟨hprime, hodd, hsize⟩ := hp
  constructor
  · intro hzero
    exact hs p hprime (Nat.dvd_of_mod_eq_zero hzero)
  · intro r hr hroot
    apply hn p hprime hodd (hsize.trans_le lo)
    refine ⟨r.val, fun hdiv ↦ (Nat.not_le_of_gt r.isLt) (Nat.le_of_dvd hr hdiv), ?_⟩
    exact Nat.dvd_of_mod_eq_zero (by simpa only [Nat.add_mod_mod] using hroot)

private structure WheelRow where
  prime : ℕ
  mask : ℕ

private def wheelPrefix : List WheelRow := [⟨3, 3⟩, ⟨5, 12⟩, ⟨7, 22⟩]

private def wheelSuffix : List WheelRow :=
  [⟨11, 571⟩, ⟨13, 2532⟩, ⟨17, 23785⟩, ⟨19, 199411⟩]

private def WheelValid (row : WheelRow) : Prop :=
  CheckedPrime row.prime ∧
    ∀ a : Fin row.prime, GoodResidue row.prime a.val → row.mask.testBit a.val = true

private instance (row : WheelRow) : Decidable (WheelValid row) := by
  unfold WheelValid
  infer_instance

set_option maxRecDepth 100000 in
private theorem wheelPrefix_valid : wheelPrefix.all (fun r ↦ decide (WheelValid r)) = true := by
  decide +kernel

set_option maxRecDepth 100000 in
private theorem wheelSuffix_valid : wheelSuffix.all (fun r ↦ decide (WheelValid r)) = true := by
  decide +kernel

private def wheelStep (row : WheelRow) (modulus : ℕ) (residues : List ℕ) : List ℕ :=
  residues.flatMap fun a ↦ (List.range row.prime).filterMap fun j ↦
    let b := a + j * modulus
    if row.mask.testBit (b % row.prime) then some b else none

private theorem wheelStep_keeps {d modulus : ℕ} {row : WheelRow} {residues : List ℕ}
    (hv : WheelValid row) (ha : d % modulus ∈ residues)
    (hg : GoodResidue row.prime (d % row.prime)) :
    d % (modulus * row.prime) ∈ wheelStep row modulus residues := by
  have hp : row.prime.Prime := hv.1.1
  let j := d / modulus % row.prime
  let b := d % (modulus * row.prime)
  have hdecompose : b = d % modulus + j * modulus := by
    have hdiv := Nat.mod_add_div (d % (modulus * row.prime)) modulus
    rw [Nat.mod_mod_of_dvd d ⟨row.prime, rfl⟩, Nat.mod_mul_right_div_self] at hdiv
    simpa [b, j, Nat.mul_comm] using hdiv.symm
  have hmod : b % row.prime = d % row.prime := by
    exact Nat.mod_mod_of_dvd d ⟨modulus, Nat.mul_comm modulus row.prime⟩
  have hbGood : GoodResidue row.prime (b % row.prime) := by
    rwa [hmod]
  have hbit : row.mask.testBit (b % row.prime) = true :=
    hv.2 ⟨b % row.prime, Nat.mod_lt _ hp.pos⟩ hbGood
  rw [wheelStep, List.mem_flatMap]
  refine ⟨d % modulus, ha, ?_⟩
  rw [List.mem_filterMap]
  refine ⟨j, List.mem_range.mpr (Nat.mod_lt _ hp.pos), ?_⟩
  rw [← hdecompose]
  change (if row.mask.testBit (b % row.prime) then some b else none) = some b
  rw [ite_eq_left hbit]

private def wheelRun : List WheelRow → ℕ → List ℕ → List ℕ
  | [], _, residues => residues
  | row :: rest, modulus, residues =>
      wheelRun rest (modulus * row.prime) (wheelStep row modulus residues)

private theorem wheelRun_keeps {d modulus : ℕ} {rows : List WheelRow} {residues : List ℕ}
    (lo : lowerBound ≤ d) (hs : PrimeSupport d) (hn : NoSmallSplit d)
    (hv : ∀ row ∈ rows, WheelValid row) (ha : d % modulus ∈ residues) :
    d % (modulus * (rows.map WheelRow.prime).prod) ∈ wheelRun rows modulus residues := by
  induction rows generalizing modulus residues with
  | nil => simpa [wheelRun] using ha
  | cons row rest ih =>
    have hrow := hv row (by simp)
    have hnext := wheelStep_keeps hrow ha (goodResidue_of_obstructions lo hs hn hrow.1)
    have htail := ih (modulus := modulus * row.prime)
      (residues := wheelStep row modulus residues)
      (fun r hr ↦ hv r (List.mem_cons_of_mem row hr)) hnext
    simpa only [wheelRun, List.map_cons, List.prod_cons, Nat.mul_assoc] using htail

private def prefixResidues : List ℕ := wheelRun wheelPrefix 8 [3]

private theorem prefix_length : prefixResidues.length = 12 := by decide +kernel

private def prefixResidue (i : Fin 12) : ℕ :=
  prefixResidues[i.val]'(by rw [prefix_length]; exact i.isLt)

private def residuesInBranch (i : Fin 12) : List ℕ :=
  wheelRun wheelSuffix 840 [prefixResidue i]

private theorem wheel_covers {d : ℕ} (lo : lowerBound ≤ d) (hm : d % 8 = 3)
    (hs : PrimeSupport d) (hn : NoSmallSplit d) :
    ∃ i : Fin 12, d % wheelModulus ∈ residuesInBranch i := by
  have hprefix : d % 840 ∈ prefixResidues := by
    exact wheelRun_keeps lo hs hn
      (fun r hr ↦ of_decide_eq_true (List.all_eq_true.mp wheelPrefix_valid r hr))
      (by simp [hm])
  obtain ⟨j, hj, hrep⟩ := List.mem_iff_getElem.mp hprefix
  let i : Fin 12 := ⟨j, by simpa only [prefix_length] using hj⟩
  have hi : prefixResidue i = d % 840 := hrep
  refine ⟨i, ?_⟩
  exact wheelRun_keeps (rows := wheelSuffix) (modulus := 840) lo hs hn
    (fun r hr ↦ of_decide_eq_true (List.all_eq_true.mp wheelSuffix_valid r hr))
    (by simp [hi])

private structure TailRow where
  prime : ℕ
  inverse : ℕ
  period : ℕ

/-- The inverse is for the wheel modulus modulo the prime. The period is in
quotient coordinates and its bits are certified by TailValid. -/
private def tailRows : List TailRow :=
  [⟨23, 5, 8047776⟩,
   ⟨29, 11, 332473074⟩,
   ⟨31, 10, 303908790⟩,
   ⟨37, 15, 96068509338⟩,
   ⟨41, 32, 328519579849⟩,
   ⟨43, 39, 5117392458157⟩,
   ⟨47, 32, 4626135339998⟩,
   ⟨53, 40, 3697175711994156⟩,
   ⟨59, 10, 420134283961986373⟩,
   ⟨61, 57, 642916798280633796⟩,
   ⟨67, 33, 61808106872519771731⟩,
   ⟨71, 49, 20052041432995567486⟩,
   ⟨73, 51, 9059857384996697084767⟩,
   ⟨79, 68, 514530376159922758013128⟩,
   ⟨83, 33, 2911111237809585785085595⟩,
   ⟨89, 81, 92163013807473543562719433⟩,
   ⟨97, 37, 152076272278209298711361952607⟩,
   ⟨101, 65, 984868415575749434490170416524⟩,
   ⟨103, 102, 8380836455856367035149074832488⟩,
   ⟨107, 30, 50079290986288516948354744811035⟩,
   ⟨109, 68, 473022961816146413042658758988474⟩,
   ⟨113, 7, 1797644397492755318821822240789609⟩,
   ⟨127, 106, 139350668167779336761820312993065358568⟩,
   ⟨131, 104, 1985662940215119874157143234197945468229⟩]

private def TailValid (row : TailRow) : Prop :=
  CheckedPrime row.prime ∧
    (wheelModulus * row.inverse) % row.prime = 1 ∧
    quotientWidth + row.prime ≤ row.prime * 2^5 ∧
    ∀ j : Fin row.prime, GoodResidue row.prime ((wheelModulus * j.val) % row.prime) →
      row.period.testBit j.val = true

private instance (row : TailRow) : Decidable (TailValid row) := by
  unfold TailValid
  infer_instance

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem tailRows_valid : tailRows.all (fun r ↦ decide (TailValid r)) = true := by
  decide +kernel

private def repeatMask (p mask : ℕ) : ℕ → ℕ
  | 0 => mask
  | depth + 1 =>
    let earlier := repeatMask p mask depth
    earlier ||| (earlier <<< (p * 2^depth))

private theorem repeatMask_keeps (p mask depth index : ℕ) (hindex : index < p * 2^depth)
    (hbit : mask.testBit (index % p) = true) :
    (repeatMask p mask depth).testBit index = true := by
  induction depth generalizing index with
  | zero =>
    simp only [pow_zero, mul_one] at hindex
    simpa only [repeatMask, Nat.mod_eq_of_lt hindex] using hbit
  | succ depth ih =>
    let half := p * 2^depth
    have hsize : p * 2^(depth+1) = half + half := by dsimp [half]; rw [pow_succ]; ring
    rw [hsize] at hindex
    by_cases h : index < half
    · have hleft := ih index h hbit
      simp [repeatMask, hleft]
    · have hle : half ≤ index := Nat.le_of_not_gt h
      have hmod : (index - half) % p = index % p := by
        calc
          (index - half) % p = ((index-half) + half) % p := by simp [half, Nat.add_mod]
          _ = index % p := by rw [Nat.sub_add_cancel hle]
      have hright := ih (index-half) (by change index-half < half; omega)
        (by simpa only [hmod] using hbit)
      change ((repeatMask p mask depth) ||| (repeatMask p mask depth <<< half)).testBit index =
        true
      simp [Nat.testBit_or, Nat.testBit_shiftLeft, hle, hright]

private def phase (row : TailRow) (a : ℕ) : ℕ :=
  (a * row.inverse) % row.prime

private def quotientMask (row : TailRow) (a : ℕ) : ℕ :=
  repeatMask row.prime row.period 5 >>> phase row a

private theorem quotientMask_keeps {row : TailRow} {a j : ℕ} (hv : TailValid row)
    (hj : j < quotientWidth) (hg : GoodResidue row.prime ((a + j * wheelModulus) % row.prime)) :
    (quotientMask row a).testBit j = true := by
  obtain ⟨hprime, hinv, hwidth, hvalid⟩ := hv
  let p := row.prime
  let k := phase row a + j
  have hp : p.Prime := hprime.1
  have hinvMod : wheelModulus * row.inverse ≡ 1 [MOD p] := by
    change (wheelModulus * row.inverse) % p = 1 % p
    rw [Nat.mod_eq_of_lt hp.one_lt]
    exact hinv
  have hphase : wheelModulus * phase row a ≡ a [MOD p] := calc
    wheelModulus * phase row a ≡ wheelModulus * (a * row.inverse) [MOD p] :=
      (Nat.mod_modEq (a * row.inverse) p).mul_left wheelModulus
    _ = a * (wheelModulus * row.inverse) := by ac_rfl
    _ ≡ a * 1 [MOD p] := hinvMod.mul_left a
    _ = a := Nat.mul_one a
  have hkmod : wheelModulus * (k % p) ≡ a + j * wheelModulus [MOD p] := calc
    wheelModulus * (k % p) ≡ wheelModulus * k [MOD p] :=
      (Nat.mod_modEq k p).mul_left wheelModulus
    _ = wheelModulus * phase row a + wheelModulus * j := Nat.mul_add _ _ _
    _ ≡ a + wheelModulus * j [MOD p] := hphase.add_right (wheelModulus * j)
    _ = a + j * wheelModulus := by rw [Nat.mul_comm wheelModulus j]
  have hperiod : row.period.testBit (k % p) = true :=
    hvalid ⟨k % p, Nat.mod_lt _ hp.pos⟩ (by
      change GoodResidue p ((wheelModulus * (k % p)) % p)
      rw [show (wheelModulus * (k % p)) % p = (a + j * wheelModulus) % p from hkmod]
      exact hg)
  have hphaseBound : phase row a < p := Nat.mod_lt _ hp.pos
  have hk : k < p * 2^5 := by
    change quotientWidth + p ≤ p * 2^5 at hwidth
    dsimp [k]
    omega
  simpa only [quotientMask, Nat.testBit_shiftRight, k] using
    repeatMask_keeps p row.period 5 k hk hperiod

private def lowerIndex (a : ℕ) : ℕ :=
  (lowerBound + wheelModulus - 1 - a) / wheelModulus

private def upperIndex (a : ℕ) : ℕ :=
  (upperBound - 1 - a) / wheelModulus + 1

private def intervalMask (a : ℕ) : ℕ :=
  (2^(upperIndex a - lowerIndex a) - 1) <<< lowerIndex a

private theorem intervalMask_keeps {a j : ℕ} (lo : lowerBound ≤ a + j * wheelModulus)
    (hi : a + j * wheelModulus < upperBound) : (intervalMask a).testBit j = true := by
  have hlo : lowerIndex a ≤ j := by
    apply Nat.le_of_lt_succ
    apply (Nat.div_lt_iff_lt_mul (by decide : 0 < wheelModulus)).mpr
    change 138798759 - a < (j + 1) * 38798760
    change 100000000 ≤ a + j * 38798760 at lo
    omega
  have hhi : j < upperIndex a := by
    apply Nat.lt_succ_of_le
    apply (Nat.le_div_iff_mul_le (by decide : 0 < wheelModulus)).mpr
    change j * 38798760 ≤ 17179869183 - a
    change a + j * 38798760 < 17179869184 at hi
    omega
  have hd : j - lowerIndex a < upperIndex a - lowerIndex a := by omega
  simp [intervalMask, hlo, hd]

private def filterQuotients (a : ℕ) : List TailRow → ℕ → ℕ
  | [], bits => bits
  | row :: rest, bits =>
    if bits = 0 then 0 else filterQuotients a rest (bits &&& quotientMask row a)

private theorem filterQuotients_keeps {a j : ℕ} (hj : j < quotientWidth)
    (lo : lowerBound ≤ a + j * wheelModulus) (hs : PrimeSupport (a + j * wheelModulus))
    (hn : NoSmallSplit (a + j * wheelModulus)) {rows : List TailRow}
    (hv : ∀ row ∈ rows, TailValid row) {bits : ℕ} (hbit : bits.testBit j = true) :
    (filterQuotients a rows bits).testBit j = true := by
  induction rows generalizing bits with
  | nil => exact hbit
  | cons row rest ih =>
    have hrow := hv row (by simp)
    have hmask := quotientMask_keeps hrow hj (goodResidue_of_obstructions lo hs hn hrow.1)
    have hnonzero : bits ≠ 0 := by
      intro hz
      simp [hz] at hbit
    rw [filterQuotients, ite_eq_right hnonzero]
    apply ih (fun r hr ↦ hv r (List.mem_cons_of_mem row hr))
    simp [Nat.testBit_and, hbit, hmask]

private def clearsRow (a : ℕ) : Bool :=
  filterQuotients a tailRows (intervalMask a) == 0

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem allBranchesCleared (i : Fin 12) :
    (residuesInBranch i).all clearsRow = true := by
  fin_cases i <;> decide +kernel

set_option maxRecDepth 100000 in
/-- Both controls pass through 127 and have explicit nonzero roots at 131. -/
private theorem last_round_controls :
    [1_867_051_803, 16_803_466_227].all (fun d ↦
      (wheelPrefix ++ wheelSuffix).all (fun r ↦ decide (GoodResidue r.prime (d % r.prime))) &&
      (tailRows.take 23).all (fun r ↦ decide (GoodResidue r.prime (d % r.prime)))) = true ∧
    (26^2 + 1_867_051_803) % 131 = 0 ∧ (53^2 + 16_803_466_227) % 131 = 0 := by
  decide +kernel

theorem no_core {d : ℕ} (lo : 10^8 ≤ d) (hi : d < 2^34)
    (hm : d % 8 = 3) (hs : PrimeSupport d) (hn : NoSmallSplit d) : False := by
  let a := d % wheelModulus
  let j := d / wheelModulus
  have heq : a + j * wheelModulus = d := Nat.mod_add_div' d wheelModulus
  have hj : j < quotientWidth :=
    (Nat.div_lt_iff_lt_mul (by decide : 0 < wheelModulus)).mpr
      (hi.trans_le (by decide : upperBound ≤ quotientWidth * wheelModulus))
  obtain ⟨i, ha⟩ := wheel_covers lo hm hs hn
  have hcleared : filterQuotients a tailRows (intervalMask a) = 0 := by
    have hclear := List.all_eq_true.mp (allBranchesCleared i) a ha
    simpa [clearsRow] using hclear
  have hlo : lowerBound ≤ a + j * wheelModulus := by rwa [heq]
  have hhi : a + j * wheelModulus < upperBound := by rwa [heq]
  have hsupport : PrimeSupport (a + j * wheelModulus) := by rwa [heq]
  have hsplit : NoSmallSplit (a + j * wheelModulus) := by rwa [heq]
  have hretained := filterQuotients_keeps hj hlo hsupport hsplit
    (fun row hr ↦ of_decide_eq_true (List.all_eq_true.mp tailRows_valid row hr))
    (intervalMask_keeps hlo hhi)
  simp [hcleared] at hretained

end Finite

/-- On the finite complement, the two native obstructions rule out a bad core. -/
theorem finite_no_bad {d : ℕ} (lo : 10^8 ≤ d) (hi : d < 2^34)
    (hbad : Bad d) (hs : PrimeSupport d) (hn : NoSmallSplit d) : False :=
  Finite.no_core lo hi hbad.1 hs hn

#print axioms finite_no_bad

end A343099.PrimeMass
