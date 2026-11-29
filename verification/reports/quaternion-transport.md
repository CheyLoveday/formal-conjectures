# m3 / direction d5 — the PT3 transport layer, checked in Lean

File: `Transport.lean` (self-contained, `import Mathlib` only).
Compile: `lean Transport.lean` with the pinned toolchain (Lean 4.35.0, Mathlib
`56a005855ea17e0b0958f73ec801ae140b0a1679`). Exit 0, no warnings except one
`push_neg` deprecation notice.

Every declaration is axiom-clean: the `#print axioms` block at the end of the
file reports only `propext`, `Classical.choice`, `Quot.sound`. No `sorry`, no
`native_decide`, no new axioms, no assumptions.

## What is proved (all over the integral Hamilton quaternions `ℍ[ℤ]`)

Notation: `lift r β δ = (r : ℍ[ℤ]) + star β * δ`.

| theorem | statement |
| --- | --- |
| `star_mul_mul_eq` | `normSq β = p → α * β = r • β + p • δ → star β * α * β = p • lift r β δ` |
| `transport_eq` | same identity in multiplication form `= (p : ℍ[ℤ]) * (r + star β * δ)` |
| `re_star_mul_mul_mul` | `α.re = 0 → (star β * α * β).re = 0`, for **any** `β` |
| `lift_re` | `α.re = 0 → … → p ≠ 0 → (lift r β δ).re = 0` |
| `lift_normSq` | `normSq β = p → … → p ≠ 0 → normSq (lift r β δ) = normSq α` |
| `lift_ne_zero` | `α ≠ 0 → lift r β δ ≠ 0` |
| `mul_lift` | `β * lift r β δ = α * β` |
| `lift_mul_star` | `lift r β δ * star β = star β * α` |
| `odd_of_sum_sq_eq_eight_mul_add_three` | `x²+y²+z² = 8m+3 → Odd x ∧ Odd y ∧ Odd z` |
| `lift_odd_coords` | `normSq α = 8m+3` (and `α` pure) ⇒ the three imaginary coordinates of `lift r β δ` are odd |
| `anticommute_of_pure_of_dot` | pure `v, σ` with `v·σ = 0` ⇒ `v * σ + σ * v = 0` |
| `exists_norm_two_anticommuting` | a repeated square among the three imaginary coordinates ⇒ explicit pure `v` with `normSq v = 2` and `v * σ + σ * v = 0` |
| `NotThreeDistinctOddSquares`, `repeated_square_of_not_three_distinct` | badness (no three pairwise distinct positive odd squares) ⇒ repeated square |
| `transport_capstone` | PT3 end to end: `∃ α', star β * α * β = p • α' ∧ α'.re = 0 ∧ normSq α' = 8m+3 ∧ all coords odd ∧ β * α' = α * β ∧ α' * star β = star β * α` |
| `transport_bad`, `transport_bad'` | the bad-`d` case: the same, plus a pure integral `v` with `normSq v = 2` anticommuting with `α'` |
| `pt4_element_normSq` | `normSq u = 2 → normSq v = 2 → normSq β = p → normSq (star u * β * v * star β) = 4p²` |
| `pt4_element_commutes` | `u` pure anticommuting with `α`, `v` pure anticommuting with `α' = lift r β δ` ⇒ `α * (star u * β * v * star β) = (star u * β * v * star β) * α` |

Two facts worth carrying to PT4/PT5:

* **Integrality uses only** `normSq β = p` and the eigenline congruence
  `α * β = r • β + p • δ`. **Purity of `β` is not needed** for any of the
  transport identities, and purity of `α'` needs only purity of `α`.
* The transport returns the eigenline element, so it may return `-α`: in the
  worked instance below `α' = -α`. No sign claim is made or needed.

## Non-vacuity and adverse controls

* `lift_instance_congruence`, `lift_instance_value`: `α = i`, `β = 2j + k`
  (`normSq β = 5`), `r = 2`, `δ = -j`, `p = 5`; the lift is `-i`.
* §12 (`d11_*`): the working example `d = 11` (bad: 11 is not a sum of three
  distinct positive odd squares since `1 + 9 + 25 > 11`), `p = 3`, `r = 1`,
  seed `α = i + j + 3k` (`normSq α = 11`), norm-`p` eigenline element
  `β = -i + j - k` (`normSq β = 3`), `δ = i - j - k`. Then
  `star β * α * β = 3 • (i - 3j - k)`: the transported element is `i - 3j - k`,
  pure, of norm `11`, odd coordinates, and `v = i + k` (pure, norm `2`)
  anticommutes with it. The PT4 element `G = conj u * β * v * conj β` with
  `u = i - j` has norm `36 = 4p²` and commutes with `α` (`d11_pt4_*`).
* `transport_not_integral_without_congruence` (+ `control_value`): the
  congruence hypothesis cannot be dropped. For `α = i`, `β = i + j + k`
  (`normSq β = 3`) one has `star β * α * β = -i + 2j + 2k`, which is not
  divisible by `3` in `ℍ[ℤ]`; so PT2 is genuinely needed, not merely
  convenient.

## Mathlib API pinned in this snapshot

* `Quaternion.normSq : ℍ[R] →*₀ R` for `[CommRing R]`, so multiplicativity is
  `map_mul`; `Quaternion.normSq_def' : normSq a = a.1^2 + a.2^2 + a.3^2 + a.4^2`.
* `Quaternion.self_mul_star`, `Quaternion.star_mul_self : a * star a = ↑(normSq a)`.
* `Quaternion.normSq_star`, `Quaternion.normSq_smul : normSq (r • q) = r^2 * normSq q`.
* `Quaternion.normSq_eq_zero : normSq a = 0 ↔ a = 0` needs
  `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (so it applies to `ℤ`).
* `Quaternion.star_eq_neg : star a = -a ↔ a.re = 0` needs
  `[NoZeroDivisors R] [CharZero R]`.
* Coordinate formulas `Quaternion.re_mul / imI_mul / imJ_mul / imK_mul`,
  `Quaternion.re_star / imI_star / imJ_star / imK_star`, and the simp lemma
  `Quaternion.imI_smul : (s • a).imI = s • a.imI`.
* Scalar plumbing: `zsmul_eq_mul : n • a = ↑n * a`, `mul_smul_comm`,
  `smul_mul_assoc`, `Int.cast_comm`.
* `Quaternion.equivTuple` exists; the basis is **`QuaternionAlgebra.basisOneIJK`**
  (`Mathlib/Algebra/Quaternion.lean:517`), not `Quaternion.basisOneIJK`.
* Proof-engineering note: `normSq β` written as a coercion and `(p : ℍ[ℤ])`
  as an `Int.cast` are definitionally but not syntactically equal, so rewrites
  that should close a goal can leave `↑p = ↑p` behind; `rfl`/`norm_cast`
  finishes those. `decide` does **not** work on quaternion equalities
  (no `Decidable` instance for the product), so concrete quaternion
  computations must be done with `ext <;> simp [re_mul, …]`.

## Remaining gaps (nothing here is claimed beyond the table above)

1. **PT2 (not touched).** Existence of `β` with `normSq β = p` in the
   `r`-eigenline: the box/pigeonhole argument, `normSq B = k p` with
   `k ∈ {1,2,3}`, and the norm-2/norm-3 normalizations
   (`B * conj δ / 2`, `B * conj δ / 3`) are **not** in this file. This is the
   single largest missing link of the transport chain; the normalization step
   needs its own exact-division lemma of the shape
   `2 ∣ B * star δ` when `B ≡ δ` mod `2` and `normSq δ = 2`.
2. **PT4 completion (not touched).** From `G` integral, commuting with `α`,
   `normSq G = 4p²`, the classification `G = t + k α` with `t, k ∈ ℤ` and
   `t² + k² d = 4p²`, and `k ≠ 0` (needs the mod-`p` nonvanishing of `β`).
   `pt4_element_commutes` supplies the commuting element only.
3. **PT5.** `3p² ≤ d ⇒ k² = 1`, `t² + d = 4p²`, `|t| < p`, and the reduced-form
   boundary conclusion `B = A ∨ A = C`.
4. **PT6 and the final theorem.** The injective factor-pair count and the
   assembly are not addressed here; this file does **not** prove the squarefree
   boundary theorem, and it makes no statement about `SquarefreeGauss`
   (a separate direction).
