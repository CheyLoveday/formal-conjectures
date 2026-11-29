# d6 — Seed feasibility for `d = 2a² + b²` (PT1), checked

Swarm `smx1yknwj`, member m2. Direction: *seed feasibility for the disc-−8 form* — when does
the problem's seed `α = a(i+j) + bk` (from `d = 2a² + b²`) exist at all, and what does its
existence force on `d`?

**Headline.** PT1 of `source/prime-transport/PROOF.md` is now kernel-checked against the native
definitions, with *no* `OneSidedGauss`, no `sorry`, no `native_decide`, no custom axiom: from the
compiled Legendre three-square theorem plus badness one gets the primitive seed
`d = 2a² + b²` (`a`, `b` odd, coprime) and the prime support `p | d ⇒ p ≡ 1,3 (mod 8)`.
Files: `src/Seed.lean` (14 theorems), `seed_audit.py` (numerical audit).

## 1. What is checked (`src/Seed.lean`)

Compiled on Lean 4.35.0 / Mathlib `56a005855ea1`, `#print axioms` = `propext`,
`Classical.choice`, `Quot.sound` only, for every theorem:

```lean
seed_of_bad : Squarefree d → A343099.Bad d →
  ∃ a b, a % 2 = 1 ∧ b % 2 = 1 ∧ a.Coprime b ∧ d = 2 * a ^ 2 + b ^ 2
seed_of_bad' : A343099.Bad d → ∃ a b, a % 2 = 1 ∧ b % 2 = 1 ∧ n = 2 * a ^ 2 + b ^ 2
prime_support_of_seed : Nat.Prime q → q ≠ 2 → q ∣ 2*a^2 + b^2 → ¬ q^2 ∣ 2*a^2 + b^2 →
  q % 8 = 1 ∨ q % 8 = 3
support_of_bad : Squarefree d → A343099.Bad d → ∀ p, Nat.Prime p → p ∣ d → p % 8 = 1 ∨ p % 8 = 3
route_inputs : Squarefree d → A343099.Bad d → ∃ a b, (a,b odd) ∧ a.Coprime b ∧ d = 2a²+b² ∧
  ∀ p, Nat.Prime p → p ∣ d → (p % 8 = 1 ∨ p % 8 = 3) ∧ ¬ p ∣ a
not_isSquare_neg_of_dvd : Nat.Prime p → p ∣ d → ¬ ∃ r : ZMod p, r ≠ 0 ∧ r * r = -d
not_dvd_of_nonzero_root : Nat.Prime p → r ≠ 0 → r * r = -d → ¬ p ∣ d
seed_unit_of_dvd : a.Coprime b → d = 2a²+b² → Nat.Prime p → p ∣ d → ¬ p ∣ a
no_prime_factor_five_seven, no_seed_35, not_bad_35, coprime_of_seed,
odd_of_three_squares, representable_of_three_distinct_odd
```

Method (PT1 exactly): `Bad d` gives `d % 8 = 3`, so Legendre
(`ThreeSquares.sum_three_squares_nat_iff`) gives `x²+y²+z² = d`; a mod-8 table
(`decide +kernel`) makes `x,y,z` odd; badness forbids three pairwise distinct squares, so two are
equal and `d = 2a²+b²`; squarefreeness gives `gcd(a,b) = 1`; then
`(b/a)² ≡ -2 (mod p)` in `ZMod p` and `ZMod.exists_sq_eq_neg_two_iff` closes the support step.
The obstruction lemma is stated gcd-free: for odd prime `q`, either `q ≡ 1,3 (mod 8)` or `q²`
divides the seed value. The guards are what a norm-p lift needs: a *nonzero* root of `-d` forces
`p ∤ d`, and at a seed `p ∤ a` (so `a` is a unit mod `p`, as PT2/PT4 use).

Relation to the native tree: `A343099.primeSupport_of_interface` proves the same conclusion from
`OneSidedGauss`; `A343099Track.primeSupport_of_three_squares` from a *primitive* three-square
supplier `hL`. `support_of_bad` replaces both by `Squarefree d` — the boundary theorem's own
setting.

## 2. Seed feasibility, sharpened

* Proved (Lean): seed ⟹ every prime divisor of `d` is `1` or `3` mod 8.
* Verified numerically: the converse holds too. For all **1,013,215** squarefree `d ≡ 3 (mod 8)`
  with `d ≤ 10⁷`: `∃ a b, d = 2a²+b²` ⟺ every prime factor of `d` is `1` or `3` mod 8 —
  **0 mismatches**. (Reason: `p = x²+2y²` for `p ≡ 1,3 (mod 8)` and
  `(x²+2y²)(u²+2v²) = (xu-2yv)² + 2(xv+yu)²`; the prime step is class number 1 of disc −8 and is
  *not* formalized here.)
* Consequence for scope: a seed exists exactly for the squarefree `d ≡ 3 (mod 8)` with no prime
  factor `≡ 5,7 (mod 8)`. `d = 35 = 5·7` has no seed (`no_seed_35`), and indeed `35 = 1²+3²+5²`
  is not bad (`not_bad_35`) — badness and seed existence agree.
* The seed is much weaker than badness: 437,042 of the 1,013,215 tested `d` have a seed but are
  not bad (first: 59, 83, 107, 131, 139, 179, ...). Badness is used only to *produce* the seed.

## 3. Audit of the exception lists (`seed_audit.py`, `d ≤ 10⁷`)

| claim | result |
|---|---|
| squarefree `Bad d`, `d ≤ 10⁷` | **exactly** `A343099.cores` = [3,11,19,43,51,67,123,163,187,267,627] |
| all `Bad d`, `d ≤ 10⁷` | **exactly** `A343099.exceptions` = [3,11,19,27,43,51,67,99,123,163,187,267,627] |
| some `Bad d` has a prime factor `≡ 5,7 (mod 8)` | none found (matches `support_of_bad`) |
| some squarefree `Bad d` has no seed | none found (matches `seed_of_bad`) |

So beyond the eleven squarefree cores the only bad values below `10⁷` are the non-squarefree
27 = 3³ and 99 = 3²·11, both with prime support in {1,3} mod 8. This independently reproduces the
repo's kernel-checked finite tail (which covers `10⁸`) on a smaller range.

## 4. Gap ledger (what this does *not* do)

1. The **gcd-free** `A343099.PrimeSupportObstruction` of `A343099/Defs.lean` (all `Bad n`, no
   squarefree hypothesis) is not proved here. The only missing link is: a bad `n` whose prime
   `q ≡ 5,7 (mod 8)` divides it satisfies `q² | n`, and passing to `n/q²` preserves badness, so
   the question reduces to producing a *primitive* seed — exactly the supplier `hL` of
   `A343099Track.primeSupport_of_three_squares`, or the Gauss input. `support_of_bad` needs
   `Squarefree`, which is what PT1's coprimality step consumes and what the boundary theorem
   works with.
2. The converse of §2 (prime `≡ 1,3 (mod 8)` ⇒ `= x²+2y²`) is classical, checked numerically,
   not formalized.
3. PT2 (norm-p lift), PT3–PT4 (transport, centralizer), PT5–PT6 (reduced forms, count) are not
   touched here; no claim about the boundary theorem itself is made.

## 5. Reproduce

```sh
cd <repo>/.ultramath/smx1yknwj/m2
export LEAN_PATH=$PWD/src:<repo>:$LEAN_PATH     # <repo> supplies A343099/*.olean
lean src/Seed.lean                              # 14 theorems + #print axioms
python3 seed_audit.py                           # SEED_AUDIT_N=10000000 for the 10^7 run
```

`src/LegendreThreeSquares.lean` is the supplier from
`erdos-code/docs/research/2026-11-29-a343099-completion/odproof-handoff/candidate/`
(Apache-2.0, adapted from open-math-agents); it re-elaborates from source on this toolchain in
about 6 s (verified in `src/.chk`).

## 6. Split-prime obstruction table for the eleven cores (`split_table.py`)

For a reduced primitive form `[A,B,C]` of discriminant `-d`, `A ≤ √(d/3)`, so only split primes
`p | A` with `p ≤ √(d/3)` are in play; PT4 then forces `4p² ≥ d` and PT5 (when `3p² ≤ d`) forces
`t² + d = 4p²`.  Checking the eleven squarefree cores:

| core `d` | split primes `p ≤ √(d)` | in the sharp range `3p² ≤ d` | outcome |
|---|---|---|---|
| 3, 43, 67, 163, 267 | none | – | no split prime at all |
| 11, 19, 51, 123 | 3, 5, 5, 11 | none (`3p² > d`) | outside the sharp interval |
| **187** | 7 | `p = 7` | `4·7² − 187 = 9 = 3²`, so `d = 4p² − t²` with `|t| = 3 < p` |
| **627** | 13, 17 | `p = 13` | `4·13² − 627 = 49 = 7²`, so `d = 4p² − t²` with `|t| = 7 < p` |

Consequence for the boundary argument: nine of the eleven cores have **no** split prime in the
sharp range, so for them PT5's first case (`A`'s prime factors all divide `d`, hence `A | d`,
`A | B`, and reducedness forces `B = A`) carries the whole proof; only `d = 187` and `d = 627`
actually reach the finer `t² + d = 4p²` step and then `C = (B²+d)/(4p) = p`.  This reproduces
the two "sharp interval" controls named in `PROOF.md` and shows where the prime/split obstruction
is load-bearing rather than decorative.
