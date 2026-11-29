# A343099 `roots_card_eq_partialCoeff` — recovery report (member m1, direction d1)

## 1. What the archive actually contains (checked, not assumed)

* The stated primary source
  `https://raw.githubusercontent.com/CheyLoveday/odskills/f8a27d8581ee198b36387e6c7e9b4904fd234611/var/intake/2026-11-29-a343099-formal-conjectures-discovery/proof/A343099/ConcreteDensity.lean`
  returns **HTTP 404**. There is no archived file to replay at that commit/path.
* `grep -rn "roots_card_eq_partialCoeff"` over the whole merged repository finds it **only in swarm
  transcripts**, never in a `.lean` file. `LocalRootCounts` and `RootCRT` do **not** occur anywhere in
  the repository (`grep -rn "LocalRootCounts\|RootCRT" --include=*.lean` is empty). The names in the
  work package are therefore aspirational: the *objects* exist, the named files/theorem do not.
* What does exist natively, under
  `erdos-code/docs/research/2026-11-29-a343099-completion/odproof-handoff/candidate/`:
  * `RootDensity.lean`: `A343099.RootDensity.roots`, `.residues`, and the theorem `roots_card_eq`
    (a *reindexing* identity, not the χ-identity), plus `ramified_residues`, `no_root_at_two`,
    `no_root_at_ramified_square`;
  * `JacobiCharacter.lean`: `chi d n = jacobiSym (n : ℤ) d`;
  * `FiniteConvolution.lean`: `coeff`, `partialCoeff f N = ∑ n ∈ Icc 1 N, ∑ m ∈ n.divisors, f m`.
  These three definitions agree literally with what the work package quotes; `roots`/`residues`
  live in `A343099.RootDensity`, `chi` in `A343099.JacobiCharacter`, `partialCoeff` in
  `A343099.FiniteConvolution` — the namespace mismatch the work package anticipated.

## 2. Native-file incompatibilities found

1. `RootDensity.lean` declares the shift polynomial as `private def polynomial`. A `private` def is
   still transparent to the kernel, so `poly` (public copy) + `residues_eq_poly` / `roots_eq_poly`
   are proved by `rfl`; nothing about the native `roots` changes.
2. `RootDensity.lean` imports `CutoffJoin`, whose closure is
   `Closure → {NonsplitLift, SplitLift, SquarefreeAssembly} → SignedRepresentation → StatementAudit
   → Assembly → A343099.Arithmetic`, and the build of that chain fails in this VM (process killed at
   `Coverage`, exit 137, after 145 s; `A343099.Arithmetic`/`IssueReduction`/`Target` themselves do
   compile). None of `CutoffJoin`'s content (`A343099.Consolidated.Cutoff.h`, `reducedForms`) is used
   by `roots_card_eq`, `residues`, `ramified_residues`, `no_root_at_two`,
   `no_root_at_ramified_square` — so the equality's dependency closure is *independent* of the broken
   chain, and that is exactly what `RootDensityCore.lean` isolates.
3. `A343099.RootDensity` is used by two different native files with different meanings
   (`QuadraticRootLift`/`PrimePowerRoots` put ℤ-lifting lemmas there); that is compatible.

## 3. Compiling artifacts (all checked, no `sorry`, no custom axiom, no `native_decide`)

Build (from this directory; `LEAN_PATH` already contains Mathlib):

```
export LEAN_PATH=$PWD/native:$LEAN_PATH
python3 build.py . LocalRoots4        # or, file by file:
lean -o RootDensityCore.olean RootDensityCore.lean
lean -o LocalRoots.olean     LocalRoots.lean      # needs RootDensityCore.olean
lean -o LocalRoots2.olean    LocalRoots2.lean     # needs LocalRoots.olean, native/PrimePowerRoots.olean
lean -o LocalRoots3.olean    LocalRoots3.lean
lean -o LocalRoots4.olean    LocalRoots4.lean
```
`build.py ROOT TARGET` compiles the import closure in topological order with `lean -o`.

### `RootDensityCore.lean` — the native definitions and `roots_card_eq`, verbatim
Extracted line-for-line from the native `RootDensity.lean` (only the import header narrowed to
`import Mathlib`): `Vector`, `RootData`, `SignedRoot`, `private polynomial`, `roots`, `root_mem`,
`residues`, `roots_card_eq`, `ramified_residues`, `no_root_at_two`, `no_root_at_ramified_square`.
Added: `poly` (+`residues_eq_poly`, `roots_eq_poly`, `poly_eq_polynomial` by `rfl`), `four_mul_div`,
`four_mul_poly` (`4·poly d r = (2r+1)² + d` when `d % 8 = 3`), `div_four_odd`, `poly_odd`.
```
#print axioms roots_card_eq                   -- [propext, Classical.choice, Quot.sound]
#print axioms ramified_residues               -- [propext, Classical.choice, Quot.sound]
#print axioms no_root_at_two                  -- [propext, Quot.sound]
#print axioms no_root_at_ramified_square      -- [propext, Classical.choice, Quot.sound]
```

### `LocalRoots.lean` — start of the `LocalRootCounts` substrate
* `two_mul_inv_two`, `isUnit_two_zmod`, `isUnit_four_zmod`, `four_mul_eq_zero`: 2 and 4 are units in
  `ZMod m` for odd `m`; `4·x = 0 ↔ x = 0`.
* `poly_cast_eq`: `4·(poly d r : ZMod m) = (2·r + 1)² + d`.
* `card_residues_eq_sq_roots` (**odd-modulus bijection**): for odd `m`,
  `(residues d m).card = #{y : ZMod m // y² = -(d : ZMod m)}`  (`r ↦ 2r+1`, inverse `y ↦ (m+1)/2·(y-1)`).
* `card_sq_roots_field`: for odd prime `p` and `a ≠ 0`,
  `#{y : ZMod p // y² = a} = if IsSquare a then 2 else 0`.
* `jacobiSym_eq_legendreSym_neg`: for `d % 8 = 3` and odd prime `p`,
  `jacobiSym (p:ℤ) d = legendreSym p (-(d:ℤ))` (quadratic reciprocity + `ZMod.χ₄`).

### `LocalRoots2.lean` — prime/prime-power counts
* `poly_modEq`, `dvd_of_modEq`.
* `residues_card_eq_zero_of_even`: even modulus ⟹ no roots (`poly` is odd).
* `residues_card_two_pow`: `(residues d (2^k)).card = 0` for `k > 0` (needs `d % 8 = 3`).
* `residues_card_ramified_pow`: `(residues d (p^k)).card = 0` for odd prime `p ∣ d`, `k ≥ 2`.
* `isSquare_cast_iff`, `if_isSquare_cast`.
* **`residues_card_prime`**: for odd prime `p`,
  `((residues d p).card : ℤ) = 1 + jacobiSym (p : ℤ) d` — the p-level local count `ρ(p) = 1 + χ(p)`.

### `LocalRoots3.lean` — the Hensel step
* `two_mul_add_one_not_dvd`, `poly_cast_int`.
* `poly_root_inj`: two roots of `poly d` mod `p^k` (odd `p ∤ d`) that agree mod `p` are equal
  (`(4·(r-r')(r+r'+1) = 0` in `ZMod (p^k)`, `4` and `r+r'+1` are units).
* `exists_root_lift`: every root mod `p` lifts to a root mod `p^k` (uses the native
  `PrimePowerRoots.lift_root_to_prime_power`, digit-by-digit simple-root lifting).
* **`residues_card_prime_pow_of_not_dvd`**: `(residues d (p^k)).card = (residues d p).card` for odd
  prime `p ∤ d`, `k > 0` (Hensel bijection `r ↦ r % p`).

### `LocalRoots4.lean` — the CRT step
* `card_filter_sq_mul`: `#{y : ZMod (mn) // y² = -d}` is multiplicative in coprime `m, n`
  (`ZMod.chineseRemainder` ring isomorphism, `Finset.card_bij` onto the product of the two solution
  sets).
* **`residues_card_mul`**: `(residues d (m*n)).card = (residues d m).card * (residues d n).card`
  for `m, n ≠ 0` coprime (even case: both sides vanish; odd case: the odd bijection + CRT).

Axiom report (verbatim, `LocalRoots3.lean`/`LocalRoots4.lean` tails):
```
'A343099.RootDensity.residues_card_prime' depends on axioms: [propext, Classical.choice, Quot.sound]
'A343099.RootDensity.residues_card_prime_pow_of_not_dvd' depends on axioms: [propext, Classical.choice, Quot.sound]
'A343099.RootDensity.residues_card_two_pow' depends on axioms: [propext, Classical.choice, Quot.sound]
'A343099.RootDensity.residues_card_ramified_pow' depends on axioms: [propext, Classical.choice, Quot.sound]
'A343099.RootDensity.card_residues_eq_sq_roots' depends on axioms: [propext, Classical.choice, Quot.sound]
'A343099.RootDensity.card_sq_roots_field' depends on axioms: [propext, Classical.choice, Quot.sound]
'A343099.RootDensity.jacobiSym_eq_legendreSym_neg' depends on axioms: [propext, Classical.choice, Quot.sound]
'A343099.RootDensity.residues_card_mul' depends on axioms: [propext, Classical.choice, Quot.sound]
'A343099.RootDensity.card_filter_sq_mul' depends on axioms: [propext, Classical.choice, Quot.sound]
```

## 4. The target statement: status

`roots_card_eq_partialCoeff (d X : ℕ) (hsf : Squarefree d) (hd : d % 8 = 3) :
  ((roots d X).card : ℤ) = partialCoeff (chi d) X` is **not** compiled here; what is compiled is
(i) the native reindexing identity `roots_card_eq` and (ii) the complete local-root-count /
multiplicativity substrate it needs on top. The two missing steps are exactly:

1. **Pointwise arithmetic identity.** With `ρ_d(m) := (residues d m).card`, prove for `n ≠ 0`
   ```
   ∑ g ∈ n.divisors.filter (fun g => g ^ 2 ∣ n), ((residues d (n / g ^ 2)).card : ℤ)
     = ∑ c ∈ n.divisors, jacobiSym (c : ℤ) d
   ```
   Recipe: put `ρ`, `sq` (indicator of nonzero squares), `χ`, `ζ` as `ArithmeticFunction ℤ`; `ρ` is
   multiplicative by `residues_card_mul`; use
   `ArithmeticFunction.eq_iff_eq_on_prime_powers` and the local values proved above:
   `ρ(1)=1`; `ρ(2^k)=0`; `ρ(p^k)=0` for `p ∣ d, k ≥ 2` with `ρ(p)=1`; `ρ(p^k)=1+χ(p)` for `p ∤ d`.
   The prime-power comparison is the finite computation
   `∑_{j ≤ k/2} ρ(p^{k-2j}) = ∑_{i ≤ k} χ(p)^i` (case analysis; true because
   `ρ(p^k) = χ(p)^k + χ(p)^{k-1}` for `k ≥ 2`).
2. **Reindexing of the finite double sum.** From `roots_card_eq`,
   `∑_{g ≤ X} ∑_{m ≤ X/g²} ρ(m) = ∑_{n ≤ X} (∑_{g²∣n} ρ(n/g²))` (map `m ↦ g²m`, then
   `Finset.sum_comm`), and `partialCoeff (chi d) X = ∑_{n ≤ X} ∑_{c ∣ n} χ(c)` by definition, so
   step 1 finishes the theorem.

## 5. Independent numerical evidence (not a proof)

A separate Python check (`python3`, exact integer arithmetic, divisor and Jacobi-symbol
implementations written from scratch) evaluated both sides directly for every `d < 300` with
`d ≡ 3 (mod 8)` squarefree and every `X < 80`: **0 mismatches**.
The hypotheses are not decoration: `d = 27` (≡ 3 mod 8, not squarefree) fails at `X = 9`
(9 vs 6) and `d = 2` (squarefree, ≢ 3 mod 8) fails at `X = 2` (3 vs 2). This is evidence that the
statement to be recovered is the true one, not a mis-transcription; it is not a proof.

## 6. `ArithBridge.lean` — the hook for a finisher

```
lean -o ArithBridge.olean ArithBridge.lean     # needs LocalRoots4.olean
```
* `rhoF d : ArithmeticFunction ℤ` with `toFun n = ((residues d n).card : ℤ)` (and `rhoF d 0 = 0`).
* `residues_zero`, `residues_one`.
* **`isMultiplicative_rhoF`**: `(rhoF d).IsMultiplicative` for `d % 8 = 3`, i.e.
  `ρ_d(1) = 1` and `ρ_d(mn) = ρ_d(m)·ρ_d(n)` for coprime `m, n` — exactly the hypothesis needed by
  `ArithmeticFunction.eq_iff_eq_on_prime_powers`.
```
'A343099.RootDensity.isMultiplicative_rhoF' depends on axioms: [propext, Classical.choice, Quot.sound]
```

So after `RootDensityCore` → `LocalRoots` → `LocalRoots2` → `LocalRoots3` → `LocalRoots4` →
`ArithBridge`, the only statement left between the native `roots_card_eq` and
`roots_card_eq_partialCoeff` is the prime-power comparison of §4.1 (a finite computation whose
inputs — `ρ(p) = 1 + χ(p)`, `ρ(p^k) = ρ(p)` for odd `p ∤ d`, `ρ(p^k) = 0` for `2 ∣ p` or `p ∣ d, k ≥ 2` —
are all proved and compiled above), plus the mechanical reindexing of §4.2.
