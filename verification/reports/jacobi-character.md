# m5 / direction d8 — the Jacobi character, built at the pin

Artifact: `JacobiCharacter.lean` (this directory). Compiles with

```
cd .ultramath/smx1yko1h/m5 && lean JacobiCharacter.lean
```

(Lean 4.35.0, Mathlib pin 56a0058 / the checkout at `/opt/mathlib`, `LEAN_PATH` as configured.)
`#print axioms` for every named theorem: `[propext, Classical.choice, Quot.sound]` — the standard
Mathlib basis. No `sorry`, no custom axiom, no `native_decide`, no archive or donor code.

## 1. What is now a defined object

Before any sign can be stated, `L_d` has to be an object with the archive's Jacobi coefficients.
The pin had no such character (`rg jacobiSym` over `Mathlib/NumberTheory/LSeries/` and
`Mathlib/NumberTheory/DirichletCharacter/` returns nothing), so it was built:

* `JacobiCoeff.jacobiChar (d : ℕ) [NeZero d] : DirichletCharacter ℂ d`,
  `toFun a = ((jacobiSym (a.val : ℤ) d : ℤ) : ℂ)`, i.e. `a ↦ (a | d)`.

Here `DirichletCharacter ℂ d` is `MulChar (ZMod d) ℂ`, so `Value` means the character axioms hold:
`χ 1 = 1`, `χ (a*b) = χ a * χ b`, `χ a = 0` for non-units `a` (this last one is exactly
`jacobiSym.eq_zero_iff_not_coprime`, and is where `ZMod.isUnit_iff_coprime` is consumed).

At the pin `DirichletCharacter.LFunction χ s = d ^ (-s) • Σ_{a : ZMod d} χ a · ζ(s, a/d)`
(`ZMod.LFunction`, a Hurwitz-zeta combination, meromorphic with residue `(Σ χ a)/d`). So
`L_d(s) := DirichletCharacter.LFunction (jacobiChar d) s` is a definite complex number for every
`s ≠ 1`, in particular at `s = 31/32`. `0 ≤ L_d(31/32)` therefore has a referent, once reality at
`31/32` is settled (O1).

## 2. Theorem inventory (exact statements)

| theorem | statement |
|---|---|
| `jacobiChar_apply_natCast` | `jacobiChar d (n : ZMod d) = ((jacobiSym (n : ℤ) d : ℤ) : ℂ)` |
| `jacobiChar_apply_im` | `(jacobiChar d a).im = 0` |
| `jacobiChar_star_apply` | `star (jacobiChar d a) = jacobiChar d a` |
| `jacobiChar_eq_one_or_neg_one` | unit `a` ⟹ `χ a = 1 ∨ χ a = -1` |
| `jacobiChar_sq_one` | `jacobiChar d ^ 2 = 1` |
| `jacobiChar_isQuadratic` | `(jacobiChar d).IsQuadratic` |
| `jacobiSym_reciprocal` | odd `n`, odd `d` ⟹ `J(n|d) = (-1)^(n/2 * d/2) * J(d|n)` |
| `jacobiChar_apply_pred` | `1 ≤ d`, `Odd d` ⟹ `χ ((d-1 : ℕ)) = ((ZMod.χ₄ (d : ZMod 4) : ℤ) : ℂ)` |
| `jacobiChar_apply_neg_one` | `d % 4 = 3` ⟹ `χ (-1) = -1` |
| `jacobiChar_ne_one` | `d % 4 = 3` ⟹ `χ ≠ 1` |
| `jacobiChar_ne_one_of_prime` | `d.Prime`, `d ≠ 2` ⟹ `χ ≠ 1` (a nonsquare mod `d` forces it) |
| `jacobiChar_LFunction_apply_one_ne_zero` | `d % 4 = 3` ⟹ `L_d(1) ≠ 0` |
| `jacobiChar_LFunction_apply_one_ne_zero_of_prime` | `d.Prime`, `d ≠ 2` ⟹ `L_d(1) ≠ 0` |
| `jacobiChar_differentiable_LFunction` | `d % 4 = 3` ⟹ `Differentiable ℂ L_d` |
| `jacobiChar_continuous_LFunction` | `d % 4 = 3` ⟹ `Continuous L_d` |
| `jacobiChar_LFunction_eq_LSeries` | `1 < re s` ⟹ `L_d(s) = Σ_n (jacobiSym n d) n^{-s}` |

The coefficient identity is the "preserve the actual Jacobi coefficient definitions" requirement:
no stand-in coefficient sequence and no abstract `L_d` is introduced; `jacobiSym` is the same
function the required API list names (`mod_left`, `mul_left`, `eq_zero_iff_not_coprime`,
`at_neg_one` all exist at the pin and are all consumed above).

## 3. What this settles, and what it does not

Settled (unconditionally, for the actual object):

* `L_d` is well-typed, its coefficients are the Jacobi symbols, its values on units are `±1`,
  it is quadratic (`χ^2 = 1`), so Mathlib's Landau machinery
  (`DirichletCharacter.zetaMul_nonneg (hχ : χ^2 = 1)`) applies to *this* `χ`, not to a stand-in.
* Parity is `d mod 4`: `χ(-1) = χ₄(d)`. Hence for `d ≡ 3 (4)` the character is odd and nontrivial,
  and `L_d(1) ≠ 0`, `L_d` is differentiable on `ℂ`, and therefore continuous on `[31/32, 1)`.
  Continuity on the interval is thus *discharged*, not hypothesised, in that class of `d`.
* On `re s > 1`, `L_d` is literally the Dirichlet series of `(n | d)`.

**Not** settled — do not read anything above as a sign:

1. `L_d(1) ≠ 0` is nonvanishing of a *value at s = 1*. It is not a sign, not a lower bound, and
   it says nothing about `[31/32, 1)`.
2. Differentiability/continuity of `L_d` is a prerequisite for a sign argument, not a sign.
3. Nontriviality is proved for `d ≡ 3 (4)` and for prime `d ≠ 2` only. See (O3).

## 4. Exact remaining obligations

**(O1) Reality on the interval.** Need `∀ σ ∈ [31/32,1), (L_d(σ : ℂ)).im = 0`.
At the pin reality is available only for `re s > 1` (table row 14). For `σ < 1` it needs either
(a) conjugation-invariance of `hurwitzZeta` on the real axis — the pin has **no** such lemma
(`rg 'conj|starRingEnd'` over `Mathlib/NumberTheory/LSeries/HurwitzZeta.lean` and `LSeries/ZMod.lean`
returns nothing), or (b) the functional equation `completedLFunction_one_sub`, which requires
`IsPrimitive` (O2). This is a real gap, not a formality: without reality, "sign" on the interval is
not even stated.

**(O2) Primitivity / conductor — the squarefree structural step in miniature.**
Need `IsPrimitive (jacobiChar d)` for odd squarefree `d ≥ 3`, i.e. `conductor χ = d`.
Mathematically: for every prime `p ∣ d` there must be a unit `a ≡ 1 (d/p)` with `(a | d) = -1`;
this is CRT plus the existence of a quadratic nonresidue mod `p` (a counting fact for `p` odd).
Available at the pin: `jacobiSym.mul_right`, `jacobiSym.nonsquare_iff_jacobiSym_eq_neg_one`,
`jacobiSym.isSquare_of_jacobiSym_eq_one`, `ZMod.isUnit_iff_coprime`, ZMod CRT.
Missing: the assembly. Nothing here substitutes for it.

**(O3) Nontriviality for the remaining `d`.** Proved so far: `d ≡ 3 (4)` (via `χ(-1) = -1`) and
`d` prime `≠ 2` (via a nonsquare mod the prime, obtained from non-injectivity of squaring on the
field `ZMod d`). Remaining: composite squarefree odd `d ≡ 1 (4)`. The uniform argument is the same
key step as (O2): pick `p ∣ d`, take `c` a nonsquare mod `p`, and use CRT to get `a ≡ c (p)`,
`a ≡ 1 (d/p)` and squarefreeness to get `(a | d) = (a | p)(a | d/p) = -1 · 1`. Ingredients exist
(`jacobiSym.mul_right`, `ZMod.nonsquare_iff_jacobiSym_eq_neg_one`, `ZMod.isUnit_iff_coprime`, ZMod
CRT); the assembly is not done. Without it, `LFunction_apply_one_ne_zero` and the `≠ 1` hypothesis
of `differentiable_LFunction` stay restricted to the two classes above.

**(O4) The sign itself.** `0 ≤ (L_d(31/32 : ℂ)).re`. Nothing at the pin gives it, and it is not a
formal consequence of (O1)–(O3). Its logical content, for real `σ` and real nonprincipal `χ`
with `L(1) > 0` (class number formula — Mathlib has only `≠ 0`) and real zeros of `L` in
`(31/32,1)` simple, is:
* `L_d(31/32) ≥ 0` ⟺ the number of real zeros of `L_d` in `(31/32,1)` of odd multiplicity is even;
* `CandidateNonvanishing` on `[31/32,1)` ⟺ there are no real zeros there at all.
So the interval premise is strictly stronger than the endpoint sign, the endpoint sign is *not*
implied by "at most one exceptional zero", and neither is implied by nonvanishing on `re s ≥ 1`.

**(O5) Why the classical zero-free region cannot close either form.** The de la Vallée Poussin /
Landau region for a character mod `d` is `re s > 1 - c/log(d(1+|t|))`; at `t = 0` this is
`(1 - c/log d, 1]`, and `31/32 = 1 - 1/32 < 1 - c/log d` for every fixed `c` once `d` is large
(`log d ≥ 18.4` for `d ≥ 10^8`). The region covers only a shrunk interval at the top; the whole of
`[31/32, 1 - c/log d]` is left, and zeros there are not excluded by any theorem at the pin. So a
`[31/32,1)`-statement has to be carried as an explicit hypothesis (or proved from a genuine
zero-free input, e.g. the donor's `7/8` region, which *does* contain `[31/32,1)` as a set — that
containment is the one thing the donor route would give for free, provided its character
hypotheses match).

**(O6) Donor / 7/8 bookkeeping.** Mathlib's own nonvanishing stops at `re s ≥ 1`
(`LFunction_ne_zero_of_one_le_re`), so it cannot replace a `7/8`, `19/20` or `31/32` premise.
Conversely, a region statement at `7/8` implies the `[31/32,1)` interval statement by containment
(`31/32 > 7/8`) *and* reality on that interval — but only if the donor's statement is about
`re s` in a region containing `[31/32,1)` **and** about the same character (level `d`, same
Jacobi convention, see below). That is an admission question, not a citation.

**(O7) Convention.** `jacobiSym_reciprocal` shows the two readings `n ↦ (n | d)` (the level-`d`
character built here, and the only reading under which `jacobiSym.mul_left` makes the coefficients
a character) and `n ↦ (d | n)` (Kronecker-style, periodic mod `4d`, cf. `jacobiSym.mod_right`)
differ by `(-1)^{(n/2)(d/2)}`. They are different functions with different levels, so `L_d` must be
pinned to one convention before any sign statement is compared across files.
