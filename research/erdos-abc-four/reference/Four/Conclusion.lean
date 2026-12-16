-- Frozen reference. Public target signatures restated from the catalogue checks.
/-
Copyright 2026 The Formal Conjectures Authors.

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

    https://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing, software
distributed under the License is distributed on an "AS IS" BASIS,
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
See the License for the specific language governing permissions and
limitations under the License.
-/
import Four.Factorial
import Four.Pell
import JSP324.Direct.Span
import MarkPort.Erdos935All
import MarkPort.OpenAIAbcBridge

/-! Catalogue forms. The upper bound for 393 is adapted from Formal Conjectures.
The last limit uses the all-width estimate directly with ε = 1/2. -/

open Filter
open scoped Nat

namespace Erdos393

theorem f_le_sub_two (n : ℕ) (hn : 3 ≤ n) : Erdos393.f n ≤ n - 2 := by
  have hprod : ∏ i ∈ Finset.Ico 2 (n + 1), i = n ! := by
    have h := Finset.prod_eq_prod_Ico_succ_bot (show 1 < n + 1 by omega) (fun i ↦ i)
    rw [Finset.prod_Ico_id_eq_factorial, one_mul] at h
    exact h.symm
  refine Nat.sInf_le ⟨by omega, 2, Finset.Ico 2 (n + 1), ?_, ?_, ?_, hprod⟩
  · intro i hi
    obtain ⟨h1, h2⟩ := Finset.mem_Ico.1 hi
    exact Finset.mem_Icc.2 ⟨h1, by omega⟩
  · exact Finset.mem_Ico.2 ⟨le_rfl, by omega⟩
  · exact Finset.mem_Ico.2 ⟨by omega, by omega⟩

theorem not_infinitely_often_one : ¬ {n : ℕ | Erdos393.f n = 1}.Infinite :=
  fun h => h finite_one

end Erdos393

namespace Erdos935

theorem erdos_935.parts.i :
    ∀ ε : ℝ, 0 < ε → ∀ ℓ : ℕ, 1 ≤ ℓ → ∀ᶠ n : ℕ in atTop,
      (Erdos367.B 2 (∏ m ∈ Finset.Icc n (n + ℓ), m) : ℝ) < (n : ℝ) ^ (2 + ε) :=
  Erdos935All.erdos_935_parts_i_of_abc
    (OpenAIAbcBridge.abcWeak_of_oai OAI.NumberTheory.ABC.abc.variants.lt_constant_mul)

theorem erdos_935.parts.iii :
    ∀ ℓ : ℕ, 2 ≤ ℓ → Tendsto
      (fun n : ℕ ↦ (Erdos367.B 2 (∏ m ∈ Finset.Icc n (n + ℓ), m) : ℝ) / (n : ℝ) ^ (ℓ + 1))
      atTop (nhds 0) := by
  intro ℓ hℓ
  have hev := erdos_935.parts.i (1 / 2) (by norm_num) ℓ (by omega)
  have hlim : Tendsto (fun n : ℕ ↦ (n : ℝ) ^ (-(1 / 2 : ℝ))) atTop (nhds 0) :=
    (tendsto_rpow_neg_atTop (by norm_num)).comp tendsto_natCast_atTop_atTop
  apply tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds hlim
  · filter_upwards with n
    positivity
  · filter_upwards [hev, eventually_ge_atTop 1] with n hn h1
    have hnpos : (0 : ℝ) < n := by exact_mod_cast h1
    rw [div_le_iff₀ (by positivity)]
    refine hn.le.trans ?_
    rw [← Real.rpow_natCast, ← Real.rpow_add hnpos]
    apply Real.rpow_le_rpow_of_exponent_le (by exact_mod_cast h1)
    push_cast
    have hl : (2 : ℝ) ≤ ℓ := by exact_mod_cast hℓ
    linarith

end Erdos935
