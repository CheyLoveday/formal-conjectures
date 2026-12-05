import A22373x.Representations
import Mathlib.Data.Nat.Squarefree
import Mathlib.Data.Nat.Totient

open scoped BigOperators

namespace A22373x

def DiscriminantAbs (n : ℕ) : ℕ := if n % 8 = 3 then n else 4 * n

def IsOrderDiscriminantAbs (q : ℕ) : Prop := 3 ≤ q ∧ (q % 4 = 0 ∨ q % 4 = 3)

def IsFundamentalAbs (q : ℕ) : Prop :=
  (q % 4 = 3 ∧ Squarefree q) ∨
    (q % 4 = 0 ∧ ((q / 4) % 4 = 1 ∨ (q / 4) % 4 = 2) ∧ Squarefree (q / 4))

instance (q : ℕ) : Decidable (IsFundamentalAbs q) := by
  unfold IsFundamentalAbs
  infer_instance

def reducedFormWeight (q a b : ℕ) : ℕ :=
  let c := (q + b * b) / (4 * a)
  if 0 < a ∧ (q + b * b) % (4 * a) = 0 ∧ a ≤ c ∧ Nat.gcd (Nat.gcd a b) c = 1
  then if b = 0 ∨ b = a ∨ a = c then 1 else 2
  else 0

/-- Count primitive SL2-reduced forms of negative discriminant -q.
The nonnegative middle coefficient has weight two exactly when its
negative is also reduced. Any reduced form satisfies 3*a*a ≤ q. -/
def classNumber (q : ℕ) : ℕ :=
  ((List.range' 1 (Nat.sqrt (q / 3))).map fun a =>
    ((List.range (a + 1)).map (reducedFormWeight q a)).sum).sum

def maxUnitIndex (d : ℕ) : ℕ := if d = 3 then 3 else if d = 4 then 2 else 1

def unitIndex (d f : ℕ) : ℕ := if f = 1 then 1 else maxUnitIndex d

def primeProduct (f : ℕ) : ℕ := ∏ p ∈ f.primeFactors, p

/-- The factor p - (-d/p) at a prime p, with the Kronecker rule at 2. -/
def eulerFactor (d p : ℕ) : ℕ :=
  if d % p = 0 then p
  else if p = 2 then if d % 8 = 1 ∨ d % 8 = 7 then p - 1 else p + 1
  else if (List.range p).any (fun x => (x * x + d) % p == 0) then p - 1 else p + 1

def orderNumerator (d h f : ℕ) : ℕ :=
  h * f * ∏ p ∈ f.primeFactors, eulerFactor d p

def orderDenominator (d f : ℕ) : ℕ := unitIndex d f * primeProduct f

/-- Gauss's formula (Voight, Theorem 30.1.3) in sorted-orbit normalization. -/
structure GaussOrbitIdentities : Prop where
  residueThree : ∀ n, 3 < n → n % 8 = 3 →
    classNumber n + repeatedCount n = 2 * count n
  otherResidues : ∀ n, 3 < n → OtherResidue n →
    classNumber (4 * n) + 2 * repeatedCount n = 4 * count n + 2 * zeroCount n

/-- Gaussian prime orientations and Voight's genus field formula (Cor. 2.10). -/
structure ZeroOrbitIdentities : Prop where
  power : ∀ n, 3 < n → 0 < zeroCount n → ∃ e : ℕ, zeroCount n = 2 ^ e
  genus : ∀ n, 3 < n → OtherResidue n → 0 < zeroCount n →
    (2 * zeroCount n) ∣ classNumber (4 * n)

/-- Discriminant decomposition, ring class exact sequence, and ring class
number formula (Voight, Lemma 2.13), all using absolute discriminants. -/
structure RingClassIdentities : Prop where
  decompose : ∀ q, IsOrderDiscriminantAbs q →
    ∃ d f, IsFundamentalAbs d ∧ 0 < f ∧ q = d * f ^ 2
  base_le : ∀ d f, IsFundamentalAbs d → 0 < f →
    classNumber d ≤ classNumber (d * f ^ 2)
  formula : ∀ d f, IsFundamentalAbs d → 0 < f →
    classNumber (d * f ^ 2) * orderDenominator d f = orderNumerator d (classNumber d) f

def smallFundamentalFields : Finset ℕ :=
  (Finset.range 34484).filter (fun d => IsFundamentalAbs d ∧ classNumber d ≤ 16)

/-- The first sixteen rows of Watkins's published complete field table.
The count is a separate arithmetic input from the largest discriminant. -/
structure WatkinsFieldBounds : Prop where
  bound : ∀ d, IsFundamentalAbs d → classNumber d ≤ 16 → d ≤ 34483
  total : smallFundamentalFields.card = 1225

structure PublishedInputs : Prop where
  gauss : GaussOrbitIdentities
  zeroOrbits : ZeroOrbitIdentities
  ringClass : RingClassIdentities
  watkins : WatkinsFieldBounds

end A22373x
