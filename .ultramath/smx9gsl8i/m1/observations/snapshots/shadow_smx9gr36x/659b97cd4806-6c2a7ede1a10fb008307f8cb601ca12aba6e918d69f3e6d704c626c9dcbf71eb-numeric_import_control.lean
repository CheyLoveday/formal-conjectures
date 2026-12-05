import FormalConjectures.ErdosProblems.«939»

open Nat
open Erdos939

#check Erdos939Sums
#check Nat.Full
#check Finset.Coprime
#check Erdos939.variants.examples

def ShadowExactTarget : Prop := ∀ r ≥ 6, (Erdos939Sums r).Nonempty

-- The canonical r=5 example is itself proved, unlike the universal variants.
example : (∃ r ≥ 4, (Erdos939Sums r).Nonempty) := Erdos939.variants.examples

#print Erdos939Sums
#print axioms Erdos939.variants.examples
#print axioms ShadowExactTarget
