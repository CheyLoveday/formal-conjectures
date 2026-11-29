# A343099 root-density identity: provenance, machine-checked half, and complete proof

Member `m3`, swarm `smx1yknqk`.  Direction: chi-side / coefficient algebra and the
`roots` reindexing (registered as d8).

## 1. Summary

1. **The archived file cannot be replayed.**
   `https://api.github.com/repos/CheyLoveday/odskills` returns `404 Not Found`
   (the repository does not exist publicly), and the raw URL
   `.../f8a27d8581.../var/intake/2026-11-29-a343099-formal-conjectures-discovery/proof/A343099/ConcreteDensity.lean`
   returns `404: Not Found` with cache header `x-cache: HIT`.  Nothing can be
   recovered from that commit; any "recovered text" is not a fetch.

2. **The theorem is nevertheless true on the *native* definitions, and `Squarefree d`
   is exactly the hypothesis needed.**  Natively, with `RootDensity.roots`, `JacobiCharacter.chi`,
   `FiniteConvolution.partialCoeff` (odproof-handoff/candidate), the identity
   `((roots d X).card : ℤ) = partialCoeff (chi d) X` holds for every `X` when
   `d % 8 = 3` and `d` is squarefree, and *fails* for `d = 27, 75, 99, 147, 171`
   (all `≡ 3 mod 8`, not squarefree).  See §6.

3. **Machine-checked here** (`Reindex.lean`, `Rb.lean`, clean axioms):
   the exact **reindexing** of the native root set into a square-divisor sum,
   `(roots d X).card = ∑ n ∈ Icc 1 X, ∑ g ∈ n.divisors, if g^2 ∣ n then ρ(n/g^2) else 0`,
   with `ρ d m = #{r < m : m ∣ r^2 + r + (d+1)/4}`, plus the elementary values of `ρ`
   (even moduli have no roots when `d ≡ 3 mod 8`; `ρ p = ρ` at primes).

4. **The remaining step is completely proved mathematically below (§5)** and reduced to
   three formalization tasks (§7).  No axiom, no `sorry`, no `native_decide` is used or
   needed anywhere in the argument; in particular no nonnegativity/nonvanishing axiom is
   invoked or replaced (the character layer uses Mathlib's proved
   `DirichletCharacter.LFunction_ne_zero_of_one_le_re`, not an axiom).

## 2. Native definitions (verbatim, and where they live)

`erdos-code/docs/research/2026-11-29-a343099-completion/odproof-handoff/candidate/`:

* `RootDensity.lean`
  - `abbrev RootData := ℕ × ℕ × ℕ`
  - `private def polynomial (d r : ℕ) : ℕ := r^2 + r + (d+1)/4`
  - `def roots (d X : ℕ) : Finset RootData :=
       ((Finset.Icc 1 X) ×ˢ (Finset.Icc 1 X ×ˢ Finset.range X)).filter
         (fun t => t.1^2 * t.2.1 ≤ X ∧ t.2.2 < t.2.1 ∧ t.2.1 ∣ polynomial d t.2.2)`
* `JacobiCharacter.lean`: `def chi (d n : ℕ) : ℤ := jacobiSym (n : ℤ) d`
* `FiniteConvolution.lean`:
  - `def coeff (f : ℕ → ℤ) (n : ℕ) : ℤ := ∑ m ∈ n.divisors, f m`
  - `def partialCoeff (f : ℕ → ℤ) (N : ℕ) : ℤ := ∑ n ∈ Finset.Icc 1 N, coeff f n`
* `PintzJoin.lean`: `def RootLower : Prop := ∀ d, LargeBad d →
     FiniteConvolution.partialCoeff (chi d) (d ^ 4) ≤ ((RootDensity.roots d (d ^ 4)).card : ℤ)`

`Reindex.lean` copies `polynomial` and `roots` **character for character** (same
`Finset` nesting, same filter), so the identity to be proved there is the native one;
`RootDensity.roots` is private-free and its definition is literally the one above.

## 3. What is machine-checked (all with clean axioms)

`chi/Reindex.lean`:

```
lemma card_roots_eq (d X : ℕ) (hX : 0 < X) :
    (roots d X).card = ∑ n ∈ Finset.Icc 1 X, sqDivSum (rho d) n
```

where `sqDivSum ρ n = ∑ g ∈ n.divisors, if g^2 ∣ n then ρ (n / g^2) else 0` and
`rho d m = ((Finset.range m).filter (fun r => m ∣ polynomial d r)).card`.

`chi/Rb.lean`: `rho_zero`, `rho_one`, `even_sq_add_self`, `polynomial_odd`
(`d % 8 = 3 → polynomial d r % 2 = 1`), `rho_eq_zero_of_even`
(`2 ∣ m → rho d m = 0`), `sqDivSum_one`, `sqDivSum_prime`, monotonicity of `sqDivSum`.

`chi/RhoMul.lean` (**the CRT step**):

```
theorem rho_mul (d : ℕ) {m n : ℕ} (h : m.Coprime n) :
    rho d (m * n) = rho d m * rho d n
```
via the bijection `r ↦ (r % m, r % n)` between roots mod `m*n` and pairs of roots,
with inverse given by `Nat.chineseRemainder`; `polynomial_modEq`,
`dvd_polynomial_mod`, `dvd_polynomial_of_modEq` are the congruence tools.

`chi/Mult.lean` (**`e` is multiplicative**): `sqFun` is the indicator of the nonzero
squares, `sqFun_mul` proves it multiplicative for coprime arguments (using
`isSquare_of_coprime_mul`, from `Nat.isSquare_iff_even_factorization` and
`Nat.factorization_mul_apply_of_coprime`), `rhoFun d` is `rho d` cast to `ℤ`
(`rhoFun_isMultiplicative` from `rho_mul`), and

```
theorem sqMulRho_isMultiplicative (d : ℕ) :
    IsMultiplicative (sqFun * rhoFun d)
```

`#print axioms` (verbatim, on `card_roots_eq`, `rho_eq_zero_of_even`, `polynomial_odd`,
`rho_mul`, `sqFun_mul`, `sqMulRho_isMultiplicative`, and on the native
`partialAlt_real_eq`, `nonzero_of_one_le`, `period_sum`, `coeff_nonneg`,
`coeff_square_ge_one`):  all `[propext, Classical.choice, Quot.sound]`.

The native chi-layer also **compiles unchanged** against Lean 4.35.0 / Mathlib
`56a005855ea17e0b0958f73ec801ae140b0a1679` inside this VM, in dependency order
`PeriodicSum → FiniteConvolution → JacobiCharacter → JacobiDivisorCoefficients`;
`#print axioms` on `half_period_bound`, `partialAlt_real_eq`, `nonzero_of_one_le`,
`period_sum`, `partialChi_real_bound`, `complexCharacter_ne_one`, `continuous_real_line`
all give `[propext, Classical.choice, Quot.sound]`.  (These provide
`chi_mul`, `chi_one`, `chi_periodic`, `coeff_nonneg`, `coeff_square_ge_one` — the chi-side
algebra the identity and the consumer both rest on.)

## 4. Compile commands (exact)

```sh
cd .ultramath/smx1yknqk/m3/chi
export LEAN_PATH=$PWD:$LEAN_PATH
lean -o PeriodicSum.olean PeriodicSum.lean
lean -o FiniteConvolution.olean FiniteConvolution.lean
lean -o JacobiCharacter.olean JacobiCharacter.lean
lean -o JacobiDivisorCoefficients.olean JacobiDivisorCoefficients.lean
lean -o Reindex.olean Reindex.lean
lean -o Rb.olean Rb.lean
lean -o RhoMul.olean RhoMul.lean
lean -o Mult.olean Mult.lean
lean Final.lean                    # imports Mult + JacobiDivisorCoefficients; prints axioms
```

## 5. Complete proof of the identity on the native definitions

Write `ρ(m) = #{r < m : m ∣ r² + r + (d+1)/4}`, `e(n) = ∑_{g²∣n} ρ(n/g²)`,
`c(n) = ∑_{m∣n} χ_d(m)`, and fix `d ≡ 3 (mod 8)` squarefree.

**Step 1 (machine-checked, §3).** `(roots d X).card = ∑_{n ≤ X} e(n)`.
Reason: a triple `(g,m,r)` of `roots d X` has `g²m = n ≤ X` and conversely
`g² ≤ g²m = n ≤ X`, `m ≤ n ≤ X`, `r < m ≤ X` are automatic, so the fibre of
`(g,m,r) ↦ g²m` over `n` is exactly the set of pairs `(g,r)` with `g² ∣ n` and
`r < n/g²` a root mod `n/g²`, whose cardinality is `e(n)`.

**Step 2 (multiplicativity).** `ρ` is multiplicative for coprime arguments: the
Chinese remainder theorem is a bijection between roots of `X²+X+(d+1)/4` mod `mn`
and pairs of roots mod `m`, mod `n`.  Hence `e = sq ∗ ρ` is multiplicative
(`sq(n) = 1` if `n` is a square, else `0`; `sq` is multiplicative because for coprime
`m,n`, `mn` is a square iff both are — by `Nat.isSquare_iff_even_factorization`).
`c = ζ ∗ χ` is multiplicative because `χ` is completely multiplicative
(`JacobiCharacter.chi_mul`, `chi_one`).  So it suffices to compare prime powers.

**Step 3 (prime powers).** For an odd prime `p` and `k ≥ 1`:

* `p ∤ d`: `ρ(p^k) = 1 + χ_d(p)`.
  The substitution `y = 2r+1` (valid: `4(r²+r+(d+1)/4) = (2r+1)² + d`, and `2` is
  invertible mod `p^k`) gives `ρ(p^k) = #{y ∈ Z/p^k : y² = −d}`.  Since `p ∤ 2d`,
  each root mod `p^k` reduces to a root mod `p` and each root mod `p` lifts uniquely
  (Newton: `y ↦ y − (y²+d)/(2y)`), so the count is independent of `k`.  Mod `p` it is
  `1 + (−d | p)` (`1` if `−d ≡ 0`, `2` if `−d` is a nonzero square, `0` otherwise).
  Finally `(−d|p) = (−1|p)(d|p) = (−1)^{(p−1)/2}(d|p)` and, by quadratic reciprocity,
  `(d|p) = (p|d)(−1)^{((p−1)/2)((d−1)/2)} = (p|d)(−1)^{(p−1)/2}` because `d ≡ 3 (mod 4)`
  makes `(d−1)/2` odd.  Hence `(−d|p) = (p|d) = jacobiSym p d = χ_d(p)`.
* `p ∣ d` (so `p² ∤ d`): `ρ(p) = 1` (the root is `r ≡ (p−1)/2`), and `ρ(p^k) = 0` for
  `k ≥ 2`: `y² ≡ −d (mod p^k)` forces `p ∣ y`, hence `p² ∣ y²` and `p² ∣ d`.
* `p = 2`: `ρ(2^k) = 0` for `k ≥ 1` because `r² + r + (d+1)/4` is odd (machine-checked:
  `polynomial_odd`), and `χ_d(2) = (2|d) = −1` for `d ≡ 3 (mod 8)`.

Summing `e(p^k) = ∑_{j : 2j ≤ k} ρ(p^{k−2j})`:

| case | `ρ(p^a)`, `a ≥ 1` | `e(p^k)` | `c(p^k) = ∑_{i≤k} χ(p)^i` |
|---|---|---|---|
| `p ∤ d`, `χ(p)=1` | `2` | `2⌊k/2⌋ + [k even] = k+1` | `k+1` |
| `p ∤ d`, `χ(p)=−1` | `0` | `[k even]` | `[k even]` |
| `p ∣ d` | `1` (`a=1`), `0` (`a≥2`) | `1` | `1` (`χ(p)=0`) |
| `p = 2` | `0` | `[k even]` | `[k even]` (`χ(2)=−1`) |

(using `ρ(1) = 1`); also `e(1) = c(1) = 1`.  So `e` and `c` agree at every prime power.

**Step 4.** Two multiplicative functions agreeing at `1` and at all prime powers agree
everywhere (`ArithmeticFunction.IsMultiplicative.multiplicative_factorization`), so
`e(n) = c(n) = coeff (chi d) n` for all `n ≥ 1`.

**Step 5.** Summing over `n ∈ Icc 1 X` and using Step 1 gives the target
`((roots d X).card : ℤ) = partialCoeff (chi d) X`, hence
`RootLower` for every `d` (the native consumer only asks for `X = d^4`, and
`le_of_eq` discharges it).

## 6. Numerical verification (independent of Lean)

`work/check2.py`: equality of `(roots d X).card` and `∑_{m ≤ X} χ_d(m)⌊X/m⌋` for every
`X ≤ 40` and every `d ≤ 99` with `d ≡ 3 (mod 8)`; holds for all squarefree `d`
(3, 11, 19, 35, 43, 51, 59, 67, 83, 91) and fails for the non-squarefree `27, 75, 99`
(e.g. `d = 27, X = 9`: `9` versus `6`).

`work/check3.py`: the *pointwise* reduction of Step 4, `e(n) = c(n)`, for all `n ≤ 120`
and all `d < 200` with `d ≡ 3 (mod 8)`: true for every squarefree `d`, false for every
non-squarefree one (`27, 75, 99, 147, 171`).  This isolates `Squarefree d` as exactly
the needed hypothesis and confirms the local-factor table of Step 3.

## 7. Remaining formalization gap (precise)

The mathematics is complete; two Lean tasks remain.

1. ~~`ρ(mn) = ρ(m)ρ(n)` for coprime `m,n`~~ **DONE**: `RhoMul.rho_mul`.

2. ~~`e = sq ∗ ρ` is multiplicative~~ **DONE**: `Mult.sqMulRho_isMultiplicative`.
   What is still missing for this route is only the bookkeeping identity
   `sqDivSum (rho d) n = (sqFun * rhoFun d) n` (a reindexing of a finite sum by
   `g ↦ g^2`, no number theory).

3. The local root count `ρ(p^k) = 1 + χ_d(p)` for odd `p ∤ d`, `k ≥ 1`
   (the only genuinely number-theoretic piece left):
   * the substitution `y = 2r+1` (valid since `4 ∣ d+1` and `2` is invertible mod `p^k`)
     turning `ρ` into `#{y ∈ Z/p^k : y^2 = −d}`;
   * the lift bijection mod `p^k`: for `y` with `p^k ∣ y^2+d` exactly one `t < p` has
     `p^{k+1} ∣ (y + t p^k)^2 + d`, namely `t ≡ −((y^2+d)/p^k)·(2y)^{-1} (mod p)`,
     plus injectivity `x ≡ y, x^2 = y^2 ⇒ x = y` (one of `x−y`, `x+y` is a unit);
   * the field count `#{y : Z/p : y^2 = a} = 1 + (a|p)` from
     `legendreSym.eq_one_iff` / `eq_neg_one_iff` (exactly `0, 1, 2` roots);
   * `(−d|p) = (p|d)`: `jacobiSym.at_neg_one` plus `jacobiSym.quadratic_reciprocity`
     with `(d−1)/2` odd.
   Machine-checked already: the `p = 2` case (`rho_eq_zero_of_even`), `ρ(1) = 1`, and
   `ρ` multiplicative. The `p ∣ d` case (`ρ(p) = 1`, `ρ(p^k) = 0` for `k ≥ 2`, from
   `y^2 ≡ −d ⇒ p ∣ y ⇒ p^2 ∣ d`) still needs the same `y = 2r+1` substitution.

Once (2) and (3) are in place, `ArithmeticFunction.IsMultiplicative.multiplicative_factorization`
+ `Reindex.card_roots_eq` give the target identity, and `RootLower` follows by `le_of_eq`
(no nonnegativity or nonvanishing axiom is used anywhere: the character layer's
nonvanishing is Mathlib's proved `DirichletCharacter.LFunction_ne_zero_of_one_le_re`).
