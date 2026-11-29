# Independent assessment of `SquarefreeGauss`

Member m8 (swarm `smx1yknwj`), direction d4. Nothing here is quoted from another
member; the Lean file was compiled in this VM and every declaration's axiom set
was printed.

## 1. The statement, exactly

`erdos-code/docs/research/2026-11-29-a343099-completion/odproof-handoff/candidate/GaussCount.lean`
lines 184-190:

```lean
/-- The exact one-sided Gauss supplier needed for the squarefree branch. -/
def SquarefreeGauss : Prop :=
  ∀ d, Squarefree d → d % 8 = 3 → 3 < d →
    24 * A343099.Consolidated.Cutoff.h d ≤ r3 d
```

with

* `r3 d` = `#{ v ∈ [-d,d]³ ∩ ℤ³ : v.1² + v.2.1² + v.2.2² = d }` (all **signed ordered**
  representations, no primitivity condition);
* `A343099.Consolidated.Cutoff.h d` = `(reducedForms d).card`, the boxed count of
  `aX² + bXY + cY²` with `1 ≤ a`, `-a < b ≤ a`, `a ≤ c`, `(a = c → 0 ≤ b)`,
  `4ac - b² = d`, `gcd(a,b,c) = 1`.

The consumer in the same file is `forms_le_repeatedPairs`, which applies the
hypothesis only at `d` with `A343099.Bad d`. `Bad d` in this project means
`d % 8 = 3 ∧ ¬ Representable d`, and `¬ Representable d` says *no* representation
of `d` by three squares has three pairwise distinct absolute values (for
`d ≡ 3 (mod 8)` every coordinate of every representation is odd).

## 2. Verdict

**`SquarefreeGauss` is true, and it is an equality, not an inequality.** For every
squarefree `d ≡ 3 (mod 8)` with `d > 3` one has

```
r3(d) = 24 · h(-d) = 24 · hPrim(d) ,
```

which is the classical Gauss three-square primitive-representation formula in the
one case where the Hurwitz class number degenerates to the ordinary class number
(`-d` is a fundamental discriminant when `d ≡ 3 (mod 4)` is squarefree, and
squarefree `d` makes every representation primitive). Verified numerically over
`3 ≤ d ≤ 50000` (`verify_squarefree_gauss.py`, 5063 squarefree `d ≡ 3 mod 8`):
the only value where `r3 ≠ 24·hPrim` is `d = 3` (there `r3 = 8` because
`(1,1,1)` has a stabiliser), which the statement excludes via `3 < d`.
See `squarefree_gauss_numeric.json`.

So there is **no counterexample to look for**. An adversarial search is wasted
effort; the content of `SquarefreeGauss` is exactly the Gauss correspondence.

**`SquarefreeGauss` is not an independent route.** It is exactly `OneSidedGauss`
(`A343099.OneSidedGauss : ∀ n, n % 8 = 3 → 3 < n → 24·hPrim n ≤ r3prim n`)
restricted to squarefree `d`, and this is proved in both directions for the
archive's *literal* definitions:

* `r3All_eq_r3prim` and `archiveH_eq_hPrim`: for squarefree `d`, the archive's
  `r3 d` equals the project's `r3prim d` (every representation of a squarefree
  `d` is primitive, because a common divisor's square divides `d`) and the
  archive's `Cutoff.h d` equals `hPrim d` (the `-a < b` and `|b| ≤ a` boundary
  conventions coincide given `1 ≤ a`).
* `archiveGauss_of_oneSidedGauss`: hence `OneSidedGauss` gives the archive's
  `SquarefreeGauss` verbatim. Route B ⊆ Route A.
* `badUpper_of_squarefreeGauss` / `badUpper_of_archiveGauss`: conversely, on the
  branch where the archive actually uses it, `SquarefreeGauss` **implies the
  native bad upper bound** `hPrim d ≤ 2^(ω(d)-1)`.

So Route B is weaker than Route A and at least as strong as Route C's structural
target: there is one structural gap here, not three.

## 3. The arithmetic that makes the two routes meet

The missing link is an *exact* count, not an inequality. Define
`nCount n = #{ (a,b) : a,b ≥ 1, a·Coprime b, 2a² + b² = n }`, the
"repeated-coordinate" / root-pair count (the project's `S(n)`, archive
`repeatedPairs`). The project proved `nCount n ≤ 2^(ω(n)-1)` (the doc's
`S(n) ≤ G(n)`). The reverse inequality holds under prime support:

```
nCount n = 2 ^ (ω(n) - 1)     (n squarefree, n ≡ 3 mod 8, 1 < n,
                               every p | n satisfies p ≡ 1 or 3 mod 8)
```

`lean/RootPairLower.lean`, `nCount_eq_two_pow` (and `nCountM_eq_two_pow`). The proof
is three lines of mathematics:

1. `ZMod.exists_sq_eq_neg_two_iff` (Mathlib, quadratic reciprocity): `-2` is a
   square mod an odd prime `p` iff `p % 8 ∈ {1,3}`. Under prime support every
   `p | n` therefore has a root of `X² = -2`.
2. It has exactly two, `y` and `-y` (`card_rootSet_prime`, uses `y ≠ -y`, i.e.
   `2 ≠ 0` in `ZMod p`).
3. `ZMod.equivPi` (CRT) and `Fintype.card_pi` multiply the counts; squarefree
   `n` has all prime exponents `1`. Then `two_mul_nCount_eq_card_rootSet`.

Numerically this is exact too: for all 9995 squarefree `d ≡ 3 mod 8` up to
`2·10^5` whose prime factors are all `≡ 1,3 (mod 8)`, `nCount d = 2^(ω(d)-1)`
(no exceptions).

Consequences proved in Lean:

* `two_pow_le_nCount` — the doc's `S(n) ≤ G(n)` is an equality under prime support.
* `hPrim_le_nCount_iff_pow` and, with prime support discharged from Legendre's
  three-square theorem (`primeSupport_of_bad`, via `A343099Track.primeSupport_of_badHasSolution`
  and `badHasSolution_of_three_squares`), `hPrim_le_nCount_iff_pow_of_bad`:

  ```
  LegendreThreeSquares → Squarefree d → Bad d → 3 < d →
    (hPrim d ≤ nCount d  ↔  hPrim d ≤ 2 ^ (ω d - 1))
  ```

  So "the class number is at most the number of `2a²+b² = d` pairs" *is* the
  native target, with no side condition.
* `hPrim_eq_two_pow_of_bad` — under the native target, and using the project's
  proved lower bound `A343099.Boundary.boundaryFormLowerBound` (`2^(ω-1) ≤ hPrim`),
  the bad branch gives an **identity**: `hPrim d = 2^(ω d - 1) = nCount d`.
* `badUpper_of_squarefreeGauss`, `badUpper_of_archiveGauss` — Route B implies the
  native target on the bad branch.

## 4. What this does and does not settle

Settled (kernel-checked, no `sorry`, no `native_decide`, no new axioms; every
declaration prints `[propext, Classical.choice, Quot.sound]`):

* the exact repeated-pair count `nCount n = 2^(ω(n)-1)` under prime support;
* the equivalence of the archive's squarefree-Gauss hypothesis on the bad branch
  with the native bad upper bound;
* the identifications `hPrim d = 2^(ω d - 1) = nCount d` that the bad branch forces;
* the archive/root definitional bridges (`r3` vs `r3prim`, `Cutoff.h` vs `hPrim`).

**Not** settled, and not claimed: `SquarefreeGauss` itself. It is Gauss's theorem,
i.e. exactly the open items G03–G05 of
`attachments/please-use-odskills-and-7dnv/A343099 — remaining proof requirements.txt`
("associate each reduced proper class with a primitive representation orbit",
"disjointness", "optimal-embedding classes = reduced primitive forms"). Nothing
elementary in the repository substitutes for it. The `H(d) = 2^(ω(d)-1)` target of
the native route is *equivalent* to the bad branch of `SquarefreeGauss`, so a
proof of one closes the other, and no analytic estimate can supply it.

Also not claimed: `OneSidedGauss` for non-squarefree `n`. That remains a separate
optional requirement, as the task states.

## 5. The bad list is not assumed

Numerically the squarefree `d ≡ 3 (mod 8)` with no representation by three
pairwise distinct positive squares are exactly
`{3, 11, 19, 43, 51, 67, 123, 163, 187, 267, 627}` for `d ≤ 50000`
(`squarefree_bad_d == claimed_cores` in `squarefree_gauss_numeric.json`), and at
each of them `hPrim = nCount = 2^(ω-1)` (`1,1,1,1,2,1,2,1,2,2,4`). Note that
`27` and `99` in the 13-element `A343099.exceptions` list are not squarefree, so
the squarefree bad list is the 11-element `A343099.cores`.

## 6. Files

* `lean/RootPairLower.lean` — 546 lines, compiles with
  `LEAN_PATH=<repo root>:$LEAN_PATH lean lean/RootPairLower.lean` in ~4 s.
  29 declarations, all axiom-clean; `#print axioms` output summarised below.
* `verify_squarefree_gauss.py` — the independent numerical audit.
* `squarefree_gauss_numeric.json` — its output at `LIMIT = 50000`.

Axiom report (verbatim, one line per declaration):

```
'gcd_eq_one_of_squarefree' depends on axioms: [propext, Quot.sound]
all other 28 declarations depend on axioms: [propext, Classical.choice, Quot.sound]
```

Nothing depends on `sorryAx`, `native_decide`, `ofReduceBool`, or any custom
axiom. Full result list, in dependency order:

```
card_rootSet_prime              -- two roots of X²=-2 mod p ≡ 1,3 (mod 8)
card_rootSet_eq_two_pow         -- rootSet n has 2^ω(n) elements
nCount_eq_two_pow               -- nCount n = 2^(ω(n)-1) under prime support
nCountM_eq_two_pow              -- the structural-interface vocabulary
hPrim_le_nCount_iff_pow         -- Route B's bad branch ↔ native inequality
hPrim_le_nCount_of_bad
two_pow_le_nCount               -- S(n) = G(n) under prime support
primeSupport_of_bad             -- prime support from Legendre, on the bad branch
nCount_eq_two_pow_of_bad        -- exact count, no prime-support hypothesis
hPrim_le_nCount_iff_pow_of_bad
hPrim_le_nCount_of_bad_unconditional
hPrim_eq_two_pow_of_bad         -- H(d) = 2^(ω-1) = nCount d on the bad branch
SquarefreeGauss                 -- (def) the archive's hypothesis, transcribed
squarefreeGauss_of_oneSidedGauss
Dset_card_eq_zero_of_bad        -- no distinct-coordinate primitive rep
r3prim_le_twentyfour_pow_of_bad
badUpper_of_squarefreeGauss     -- Route B ⟹ native bad upper bound
r3AllForms / r3All / archiveForms / archiveH   -- (defs) the archive's counts
r3AllForms_subset, primRepTriples_subset_r3AllForms, r3All_eq_r3prim
reducedPrimFormTriples_subset_archiveForms,
archiveForms_subset_reducedPrimFormTriples, archiveH_eq_hPrim
archiveGauss_of_oneSidedGauss   -- OneSidedGauss ⟹ archive SquarefreeGauss
badUpper_of_archiveGauss        -- archive statement ⟹ native bad upper bound
check_eleven, check_627         -- kernel-checked end-to-end instantiations
```
