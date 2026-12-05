import Std.Tactic

/-! Complementary slots for a positive target above a finite histogram's maximum.
Each unequal slot has two multiplicities. The optional middle multiplicity occurs
for an even target. All equalities use balanced natural-number arithmetic. -/
namespace A399995.ComplementSlots

def occupied : Nat → Nat
  | 0 => 0
  | _ + 1 => 1

def empty (a b : Nat) : Nat := if a = 0 ∧ b = 0 then 1 else 0

theorem one_slot (a b : Nat) :
    a * b + 1 = occupied a + occupied b + empty a b + (a * b - 1) := by
  cases a <;> cases b <;> simp [occupied, empty, Nat.succ_mul, Nat.mul_succ] <;> omega

abbrev Slots := List (Nat × Nat)

def total (f : Nat → Nat → Nat) (xs : Slots) : Nat :=
  (xs.map fun p => f p.1 p.2).sum

theorem unequal_slots (xs : Slots) :
    total (· * ·) xs + xs.length =
      total (fun a b => occupied a + occupied b) xs +
      total empty xs + total (fun a b => a * b - 1) xs := by
  induction xs with
  | nil => simp [total]
  | cons p tail ih =>
    obtain ⟨a, b⟩ := p
    have localEq := one_slot a b
    simp only [total, List.map_cons, List.sum_cons, List.length_cons] at ih ⊢
    omega

def midpointPairs (n : Nat) : Nat := n * (n - 1) / 2

theorem complement_balance (xs : Slots) (mid : Option Nat) :
    (total (· * ·) xs + midpointPairs (mid.getD 0)) +
      (xs.length + (if mid.isSome then 1 else 0)) =
    (total (fun a b => occupied a + occupied b) xs + occupied (mid.getD 0)) +
      total empty xs + (if mid = some 0 then 1 else 0) +
      total (fun a b => a * b - 1) xs + midpointPairs (mid.getD 0) := by
  have h := unequal_slots xs
  cases mid with
  | none => simp [occupied, midpointPairs] at h ⊢ <;> omega
  | some m =>
    cases m <;> simp [occupied] at h ⊢ <;> omega

end A399995.ComplementSlots
