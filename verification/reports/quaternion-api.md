# M6: verified quaternion API, adverse controls, PT3 transport, PT2.3 normalisation

Everything here is compiled Lean 4.35.0 / Mathlib 56a0058 with no `sorry`, no
`native_decide`, no custom axioms.  Axioms of every listed theorem:
`propext`, `Classical.choice`, `Quot.sound` only (checked by `#print axioms` at the end
of `QuatAPI.lean`).

    lean QuatAPI.lean      # 3 s, needs only LEAN_PATH

Imports are deliberately narrow (`Mathlib.Algebra.Quaternion`, `Mathlib.Data.ZMod.Basic`,
`Mathlib.Algebra.Field.ZMod`, `Mathlib.Tactic.{Ring,LinearCombination,NoncommRing}`), so
the file elaborates in ~2 GB rather than pulling all of Mathlib.

## §0 Adverse controls (what may NOT be reused)

* `Quaternion.normSq_eq_zero` requires `[LinearOrder R] [IsStrictOrderedRing R]`;
  `Quaternion.star_eq_neg` requires `[NoZeroDivisors R] [CharZero R]`.  Both are
  **unavailable** over `ZMod p`.
* `mod3_zero_norm`: in `ℍ[ZMod 3]`, `i+j+k ≠ 0` and `normSq = 0`.
  `mod5_zero_norm`: in `ℍ[ZMod 5]`, `i+2j ≠ 0` and `normSq = 0`.
* `mod3_zero_divisor`: `x * star x = 0` with `x ≠ 0` and `star x ≠ 0`; so in `ℍ[ZMod 3]`
  the zero-norm element has no inverse and nothing may be cancelled.
* `not_forall_normSq_eq_zero`: the blanket finite-field implication is *false*.
  The currently invalid implication is therefore refuted, not merely unusable.

## §1 Replacement purity test

`star_eq_neg_iff_re_eq_zero : star x = -x ↔ x.re = 0` for any `CommRing R` in which
`2*y = 0 → y = 0`; `two_cancel_zmod` shows every odd prime field satisfies that (using
the `Mathlib.Algebra.Field.ZMod` instance).

## §2 Seed algebra (`section Seed`, any `CommRing R`)

`α = sAlpha a b = ⟨0,a,a,b⟩`, `u = sU = ⟨0,1,-1,0⟩`:

* `sAlpha_star : star α = -α` (pure), `sAlpha_mul_self : α*α = -(2a²+b²)`,
  `sAlpha_normSq : N(α) = 2a²+b²`.
* `sU_star`, `sU_mul_self : u² = -2`, `sU_normSq : N(u) = 2`.
* `sAlpha_anticomm : α*u = -(u*α)`, and `sAlpha_mul_star_sU : α * star u = u * α`
  (the exact form PT4 consumes, since `star u = -u`).

## §3 PT3, integrally over ℤ (no division, no ℚ, no `normSq ≠ 0`)

`IsDiv k x : ∃ y, x = ↑k * y` ("`k` divides every coordinate"), with
`isDiv_{zero,add,neg,mul_left,mul_right,coe,re,imI,imJ,imK}` and
`coe_mul_injective` (multiplication by nonzero `↑N` is injective).

* `transport_isDiv`: from `IsDiv p (αβ − r·β)` and `N(β) = p` get `IsDiv p (conj β · α · β)`.
  This is the integrality PT3 asserts and that a ℚ-level argument cannot give.
* `transport_pure`: purity preserved.  `transport_norm`: `N(α') = N(α)`.
  `transport_eq`: `α β = β α'`.
* `transport`: all four at once, plus `p ∣` each coordinate of `conj β · α · β`.
* `transport_seed`: instantiated at the PT1 seed, giving integral pure `α'` with
  `N(α') = 2a²+b²` from `N(β) = p ≠ 0` and the eigenline congruence.

## §4–§5 PT2.3 normalisation (norm-2p and norm-3p representatives)

* `normalize`: if `k ∣ (B − δ)` coordinatewise, `N(δ) = k ≠ 0`, `N(B) = k·p`, then
  `B · conj δ = k · β` with `N(β) = p`.  No division by any norm.
* `two_odd_coords`: `N(B) = 2p`, `p` odd ⇒ exactly two coordinates of `B` are odd
  (the count PT2.3 quotes).
* `normalize_two`: `δ` with `N(δ) = 2`, `δ ≡ B (mod 2)`, `β` integral with `N(β) = p`
  and `B · conj δ = 2β`.
* `three_dvd_sq_sub`, `three_nonzero_coords`: `N(B) = 3p` and `B ≢ 0 (mod 3)` ⇒ exactly
  three coordinates of `B` are nonzero mod 3.
* `normalize_three`: `k = 3` branch.  `p ≠ 3` is an explicit hypothesis (needed both for
  `3` invertible mod `p` and for `B ≢ 0 (mod 3)`, which fails exactly when `p = 3`);
  the `p = 3` case needs no normalisation because the box `{0,1}^4` forces `N(B) ≤ 4`,
  hence `k = 1`.

## Numeric controls (`verify/pt_check.py`, exact integer arithmetic)

Quaternion convention identical to Mathlib's `ℍ[R]`.

* Bad squarefree `d ≡ 3 (mod 8)` with `d ≤ 30000` are exactly
  `3, 11, 19, 43, 51, 67, 123, 163, 187, 267, 627` — eleven cores, matching the
  "eleven bad cores" of `source/prime-transport/PROOF.md`.
* `59 ∈` representable set (the reference's negative control); `187` and `627` are
  bad cores (the reference's sharp-interval witnesses).
* For every one of the 44 `(d,p,r)` instances (`p ≤ 23` odd, `p ∤ d`, `r² ≡ -d`):
  the eigenvalue-`r` eigenspace has dimension 2 (Gaussian elimination mod `p`), a `β`
  with `N(β) = p` in it exists, `conj β · α · β` is divisible by `p`, the transported
  `α'` is pure with `N(α') = d` and `α β = β α'`, `G = conj(u)·β·v·conj(β)` commutes
  with `α` and satisfies `t² + k²d = 4p²` with `k ≠ 0`, and `d ≤ 4p²`.
  In all 6 instances with `3p² ≤ d` also `t² + d = 4p²`.
* PT2.3 pipeline: 9822 `k=2` and 9006 `k=3` instances, all with `δ` of norm `k`,
  `δ ≡ B (mod k)`, `B · conj δ` divisible by `k`, `β` of norm `p`, eigenline preserved.

## Remaining gaps (not claimed here)

1. **PT1**: `d = 2a²+b²` from Legendre three-square plus badness, over ℤ (belongs to the
   `ThreeSquares`/`LegendreThreeSquares` supplier, not formalised here).
2. **PT2.1–PT2.2 in Lean**: eigenspace dimension 2 over `ZMod p` and the box pigeonhole
   producing `B` with `N(B) = k·p`, `k ∈ {1,2,3}`.  Only numerically checked here; the
   Lean version needs finite-field rank counting over `ZMod p` (do NOT use `normSq ≠ 0`).
3. **PT3 tail**: `α'` has all coordinates odd and nonzero (from `N(α') = d ≡ 3 mod 8`)
   and hence a repeated absolute coordinate, giving `v` with `v α' + α' v = 0`, `N(v)=2`.
4. **PT4**: centralizer of a pure quaternion over ℤ (`γ α = α γ ⇒ γ = t + kα`, `k ∈ ℤ`
   from `gcd(a,b) = 1`), the sign bookkeeping for `G`, and `k ≠ 0`.
   (The commutation direction was checked numerically; note `star u = -u`, so
   `conj(u)·β·v·conj(β)` and `u·β·v·conj(β)` differ by a sign and *both* commute with
   `α` — the sign is not a source of error.)
5. **PT5–PT6**: reduced forms, `t² + d = 4p²` interval, `B = A ∨ A = C` for interior
   forms, and the injective factor-pair upper count.
6. **SquarefreeGauss**: untouched here (separate direction).
