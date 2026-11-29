import CatalogueTail
import Closure

/-! A343099: exact conditional closure through either the core or catalogue
membership obligation. No analytic premise is silently discharged. -/
namespace A343099.CatalogueClosure
open OMA.S_oeis_a343099

def CoreMembership : Prop :=
  ∀ d : ℕ, Squarefree d → Bad d → d ∈ squarefreeCores

def CatalogueMembership : Prop :=
  ∀ d : ℕ, Squarefree d → Bad d → d ∈ CatalogueTail.appendix

theorem cores_from_catalogue (h : CatalogueMembership) : CoreMembership := by
  intro d hs hb
  exact CatalogueTail.core_of_bad_in_catalogue d hs hb.1 (h d hs hb) hb.2

theorem registered_from_cores (h : CoreMembership) : RegisteredSpec.MainType := by
  intro n hn
  constructor
  · intro hrep hex
    exact StatementAudit.listed_exception_has_no_representation hex hrep
  · intro hex
    by_contra hnBad
    obtain ⟨d, f, he, hsf, hodd, hdBad⟩ := bad_squarefree_core ⟨hn, hnBad⟩
    have hc := h d hsf hdBad
    rw [he] at hex hnBad
    exact hex (Consolidated.bad_odd_multipliers Consolidated.direct_prime_lift hc hodd hnBad)

theorem registered_from_catalogue (h : CatalogueMembership) : RegisteredSpec.MainType :=
  registered_from_cores (cores_from_catalogue h)

end A343099.CatalogueClosure
